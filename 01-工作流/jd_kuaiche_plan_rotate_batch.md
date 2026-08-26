---
type: workflow
status: active
updated: 2026-08-27
source: ai-updated
workflow_id: jd_kuaiche_plan_rotate_batch
cn_name: "京东快车批量推广轮换"
platform: jd
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jd_kuaiche_plan_rotate_batch --request-file <request.json> --dry-run"
run_cmd: "python3 run.py workflow jd_kuaiche_plan_rotate_batch --request-file <request.json> --execute"
triggers: ["jd_kuaiche_plan_rotate_batch", "京东快车批量推广轮换", "京东快车批量轮换", "京准通快车批量轮换"]
---

# 京东快车批量推广轮换

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jd

## 业务目标

消费 Hermes 从飞书“快车推广配置”子表生成的 `schema_version: 1.0` 请求文件，串行管理多个 SKU。批量层不读取飞书、不访问京东平台；每个到期配置复用 `jd_kuaiche_plan_rotate` 子 workflow，经 Ops-Cli 完成计划读取、创建、启用、删除和写后复核。

## 触发方式

`京东快车批量推广轮换`、`京东快车批量轮换`、`京准通快车批量轮换`

```bash
# 全部 SKU 强制预览
python3 run.py workflow jd_kuaiche_plan_rotate_batch --request-file <request.json> --dry-run

# 正式批次；item 仍须 execution_mode=execute
python3 run.py workflow jd_kuaiche_plan_rotate_batch --request-file <request.json> --execute
```

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验请求版本、指纹、配置 ID、SKU 唯一性和数值字段 |
| `prepare_items` | 计算启用状态、生效日期、执行频率和独立 state 路径 |
| `execute_items` | 并发数固定为 1，逐项运行单 SKU workflow |
| `write_result` | 原子写入批量 JSON 结果 Artifact |
| `collect_outputs` | 输出飞书执行记录、汇总和通知预览 |

## 请求字段

根字段：`schema_version / source / generated_at / config_fingerprint / items`。

每项必填：`config_id / enabled / execution_mode / sku_id / budget / target_cpa`。可选默认：`order_threshold=1`、`min_observe_minutes=30`、`max_rotations_per_day=3`、`max_daily_spend=500`、`auto_enable=true`、`poll_interval_minutes=60`。生效区间为 `effective_start / effective_end`。

`config_id` 必须唯一且仅含字母、数字、下划线、短横线；同一 SKU 只能有一条启用配置。任一结构错误会在平台调用前拦截整批。

## 双重授权与状态隔离

- 全局命令必须显式包含 `--execute`。
- item 的 `execution_mode` 必须为 `execute`；`preview` 在正式批次中仍强制 dry-run。
- 每个配置使用 `data/jd/kuaiche_rotate/<config_id>.json` 独立 state。
- `last_executed_at` 与 `poll_interval_minutes` 控制下次到期时间。
- 单项平台失败不会阻断剩余 SKU，但批量 TaskRun 最终标记失败并保留全部逐项记录。

## Artifact 与 Hermes

- `config_snapshot`：Hermes 请求文件，`platform=lark`。
- `child_run`：每个单 SKU 子运行的 `run.json`。
- `batch_result`：批量汇总和执行记录，默认位于 `runtime/jd_kuaiche_plan_rotate_batch/results/`。
- 预览记录的 `action` 固定为 `none`，预计动作单独放在 `planned_action`，避免飞书误记为已执行。
- workflow 不直接读写飞书或发送通知；Hermes 根据 `records / should_notify / notify_content` 追加“执行记录”子表并投递消息。

## 输入

- `--request-file <绝对路径>`：必填，Hermes 生成的标准 JSON。
- `--state-dir <路径>`：可选，覆盖逐配置 state 目录。
- `--result-dir <路径>`：可选，覆盖批量结果目录。
- `--dry-run`：全部 item 强制预览。
- `--execute`：授权本批次真实写入；仍受行级 `execution_mode` 限制。

## 依赖能力

- `jd_kuaiche_plan_rotate`：单 SKU 轮换、策略、安全删除与状态持久化。
- `clients/ops_cli_client.py`：业务层调用 Ops-Cli 的唯一桥接。
- `WorkflowRunner` 与 `Artifact`：父子运行记录和批量结果产物。
- Hermes：读取飞书、生成请求、追加执行记录和发送通知。

## Dry-run

`--dry-run` 强制全部 item 预览，不访问真实京东接口，不创建、启用、删除计划，也不写 SKU state；仅写运行记录和批量结果 Artifact。

## Hermes 调用建议

⚠️ 需确认。该 workflow 可批量创建和删除推广计划。首次接入飞书配置必须先执行 dry-run；只有表格配置、调度范围和写入授权均已确认后，长期任务才可使用 `--execute`。

## Codex

批量层只做请求校验、调度和结果汇总，不得复制平台请求或签名逻辑。修改时必须保留重复 SKU 整批拦截、双重写入授权、串行执行、独立 state 和单项失败隔离测试。

## 已知问题

飞书读取与执行记录回写由 Hermes 承担，当前 workflow 只消费请求文件；正式自动化仍需配置飞书链接和 Hermes 定时任务。

## 下次优化

正式运行积累结果后，可增加批次级速率限制和按失败类型的通知降噪，不改变逐 SKU 安全边界。

## 相关文件

- `运营自动化工具/workflows/jd_kuaiche_plan_rotate_batch/`
- `运营自动化工具/workflows/jd_kuaiche_plan_rotate/`
- `运营自动化工具/tasks/jd_kuaiche_plan_rotate_batch.yaml`
- `运营自动化工具/config/jd_kuaiche_rotate_batch.example.json`

<!-- AUTO-GENERATED:END -->
