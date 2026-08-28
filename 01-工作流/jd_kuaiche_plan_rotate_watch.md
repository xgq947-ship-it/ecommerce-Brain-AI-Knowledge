---
type: workflow
status: active
updated: 2026-08-27
source: ai-updated
workflow_id: jd_kuaiche_plan_rotate_watch
cn_name: "京东快车秒级监控"
platform: jd
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --dry-run"
run_cmd: "python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --execute"
triggers: ["jd_kuaiche_plan_rotate_watch", "京东快车秒级监控", "京东快车常驻监控", "京准通快车秒级监控"]
---

# 京东快车秒级监控

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jd

## 业务目标

在本机常驻一个业务进程，以秒级间隔监控飞书请求文件中的多个京东快车 SKU。每轮只读取当前计划订单指标；没有动作时仅原子更新状态文件，不创建子 TaskRun。需要创建、启用或轮换时，复用 `jd_kuaiche_plan_rotate` 单 SKU workflow。

## 触发方式

`京东快车秒级监控`、`京东快车常驻监控`、`京准通快车秒级监控`

```bash
# 单轮安全预览
python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --dry-run

# 本机常驻，默认每 10 秒
python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --execute

# 有限轮次验收
python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --execute --interval-seconds 5 --max-cycles 2
```

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验请求文件、秒级间隔和全局写入授权 |
| `monitor` | 获取单实例锁，循环刷新配置、读取指标并按需触发单 SKU workflow |
| `collect_outputs` | 汇总停止原因、轮次和最近动作 |

## 运行机制

- 默认间隔 10 秒，允许范围 5 至 3600 秒。
- 每轮重新读取请求文件，飞书配置由 Hermes 刷新后无需重启监控。
- 单实例文件锁防止同一台机器重复启动。
- 单 SKU 异常隔离；连续失败采用指数退避，最长 300 秒。
- `SIGINT`、`SIGTERM` 可安全退出；`--max-cycles` 用于验收和健康检查。
- 状态文件默认位于 `runtime/jd_kuaiche_plan_rotate_watch/status.json`，保留最近 100 条动作。

## 写入安全

真实运行同时要求全局 `--execute` 和行级 `execution_mode=execute`。行级 `preview` 在常驻正式进程中仍不读取或写入京东。创建、启用和删除继续由原单 SKU workflow 与 Ops-Cli 完成，保留删除前三重核对和写后回读。

## 依赖能力

- `jd_kuaiche_plan_rotate`：单 SKU 决策、创建、启用、删除和 state 持久化。
- `clients/ops_cli_client.py`：业务层调用 Ops-Cli 的唯一桥接。
- `WorkflowRunner` 与 `Artifact`：父子运行与状态产物。
- Hermes：刷新飞书请求文件、守护进程、通知和执行记录回写。

## 输入

`--request-file` 必填；`--interval-seconds` 默认 10；`--max-cycles` 默认 0 表示常驻；`--state-dir`、`--status-file`、`--lock-file` 和 `--child-runs-root` 可覆盖默认路径。

## 输出

stdout JSON 返回轮次、当前各 SKU 状态、最近动作与停止原因；实时状态同步写入 `status.json`。

## Artifact

- `config_snapshot`：请求文件。
- `watch_status`：本机实时状态 JSON。
- 只有产生动作时，才由单 SKU workflow 创建子运行记录。

## Dry-run

`--dry-run` 强制只运行一轮，复用单 SKU dry-run，不读取真实京东指标，不创建、启用、删除计划，也不写 SKU state。

## Hermes 调用建议

⚠️ 需确认。Hermes 负责从飞书生成请求文件、启动或守护本机常驻进程、读取状态及回写通知。首次必须 dry-run；长期 `--execute` 前确认所有需执行行均明确设置 `execution_mode=execute`。

## Codex

监控层不得复制平台请求、签名或删除逻辑；只允许读取 Ops-Cli 指标并复用单 SKU workflow。修改时保留秒级下限、单实例锁、异常退避、行级预览闸门和无动作不建子 TaskRun 的测试。

## 已知问题

当前是本机前台常驻能力，尚未接入 launchd 守护和安装包；进程退出后需手动重启。

## 下次优化

打包阶段再增加 launchd 开机自启、崩溃拉起、可视化状态和卸载入口，不改变 workflow 写入安全边界。

## 相关文件

- `运营自动化工具/workflows/jd_kuaiche_plan_rotate_watch/`
- `运营自动化工具/workflows/jd_kuaiche_plan_rotate/`
- `运营自动化工具/tasks/jd_kuaiche_plan_rotate_watch.yaml`
- `运营自动化工具/config/jd_kuaiche_rotate_batch.example.json`

<!-- AUTO-GENERATED:END -->
