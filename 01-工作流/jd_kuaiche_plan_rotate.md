---
type: workflow
status: active
updated: 2026-08-27
source: ai-updated
workflow_id: jd_kuaiche_plan_rotate
cn_name: "京东快车推广轮换"
platform: jd
hermes_auto: false
dry_run_cmd: "python3 run.py 京东快车推广轮换 --dry-run"
run_cmd: "python3 run.py workflow jd_kuaiche_plan_rotate --execute"
triggers: ["jd_kuaiche_plan_rotate", "京东快车推广轮换", "京东快车轮换", "京准通快车轮换", "京东推广计划轮换"]
---

# 京东快车推广轮换

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jd

## 中文名称

京东快车推广轮换

## 触发方式（触发词）

`京东快车推广轮换`、`京东快车轮换`、`京准通快车轮换`、`京东推广计划轮换`

```bash
# 零网络、零写入验证
python3 run.py 京东快车推广轮换 --dry-run

# 单次真实轮换；由外层 Hermes 或 launchd 每小时触发
python3 run.py workflow jd_kuaiche_plan_rotate --execute
```

## 业务目标

管理单个工具创建的京东快车计划：创建并启用，按小时读取总订单行；达到配置阈值后先保存最终指标，再安全删除并换名重建。workflow 单次执行不驻留，调度由外层负责；多 SKU 由 `jd_kuaiche_plan_rotate_batch` 逐项复用本流程。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析参数与真实写入授权 |
| `load_config` | 读取 SKU、预算、目标成交成本、轮换与熔断配置 |
| `load_state` | 读取本地轮换状态；dry-run 不写 state |
| `resolve_current_plan` | 优先按 state 定位，缺失时按工具名称前缀从平台恢复 |
| `fetch_metrics` | 经 Ops-Cli 读取订单指标与当前状态 |
| `decide_action` | 按固定优先级计算创建、启用、轮换或继续观察 |
| `delete_plan` | 达到阈值时保存最终指标并删除旧计划 |
| `enable_plan` | 修复被暂停的工具计划 |
| `create_plan` | 查重后创建并按配置自动启用新计划 |
| `persist_state` | 原子写入 state 并登记 JSON Artifact |
| `collect_outputs` | 汇总动作、错误与通知预览 |

## 决策顺序

今日花费熔断 → 今日轮换次数熔断 → 无计划则创建 → 暂停则启用 → 最短观察期 → `total_order_cnt` 达到阈值则轮换 → 否则继续观察。

## 安全边界

- 真实运行必须显式传 `--execute`。
- `--dry-run` 不启动浏览器、不访问京东、不创建、启用、删除计划，也不写 state。
- 删除必须同时满足：ID 存在、平台名称与预期名称完全一致、名称以 `AUTO_` 开头。
- 创建与删除写请求永不自动重试；连续 3 个名称冲突后停止。
- 创建请求提交前由 Ops-Cli 固定清空系统默认关键词、定向商品和定向类目；单 SKU 与批量入口无需新增配置。
- 创建成功但自动启用失败时保留已建计划并返回 warning，不执行补偿删除。
- workflow 不含平台 URL、Cookie、Token、签名、Selector、Playwright 或 CDP；平台交互只经 `clients/ops_cli_client.py`。
- workflow 不直接发通知，只输出 `should_notify` 与 `notify_content`，由外层 watchdog 投递。

## 配置与 Artifact

默认配置为 `运营自动化工具/config/jd_kuaiche_rotate.json`。默认 state 位于被 gitignore 的 `运营自动化工具/data/jd/kuaiche_rotate_state.json`，记录当前计划、轮次、当日花费、最近执行时间和 `history[].final_metrics`。真实写入 state 时登记 `type=json / role=rotation_state / platform=jd` Artifact。

## 依赖能力

- `clients/ops_cli_client.py`：业务层调用 Ops-Cli 的唯一桥接。
- `ops --json jd auth check` 与 `ops --json jd kuaiche plan ...`：登录检查、计划读取、创建、启停与删除。
- `WorkflowRunner` 与 `Artifact`：step 运行记录和轮换 state 产物。
- SessionHub 9222 中有效的京准通登录态；浏览器与签名细节只存在于 Ops-Cli。

## 输入

- `--config <路径>`：可选，覆盖默认轮换配置文件。
- `--state <路径>`：可选，覆盖默认 state 文件。
- `--dry-run`：零网络、零平台写入、零 state 写入。
- `--execute`：授权本轮真实创建、启用或删除。

## 已验证

2026-08-26 已用真实测试参数完成创建、自动启用、列表回读、订单指标读取、三重保护删除和删除后精确查无残留的完整闭环。2026-08-27 已用真实 SKU 完成无写入 HTTP 预览，确认创建请求默认清空关键词和全部商品/类目定向。

## Hermes 调用建议

⚠️ 需确认。该 workflow 会创建和删除推广计划；首次部署或修改配置后先运行 dry-run，只有已确认配置与写入授权的外层调度才可包含 `--execute`。

## Codex

平台接口、浏览器控制、登录恢复和签名逻辑必须继续留在 Ops-Cli；业务层只维护轮换策略、state 和 Artifact。修改创建或删除链后必须保留写请求单次发送、删除三重保护和写后复核测试。

## 已知问题

真实运行依赖 9222 浏览器保持京准通登录态，以及官方新建计划表单结构未发生不兼容变化；结构变化时命令会停止并返回明确错误，不会回退为未经校验的写入。

## 下次优化

积累轮换历史后，可在不改变平台层边界的前提下增加 CPA 基线报告和按商品配置的独立熔断统计。

## 相关文件

- `运营自动化工具/workflows/jd_kuaiche_plan_rotate/`
- `运营自动化工具/tasks/jd_kuaiche_plan_rotate.yaml`
- `运营自动化工具/config/jd_kuaiche_rotate.json`
- `Ops-Cli/src/ops_cli/platforms/jd/`

<!-- AUTO-GENERATED:END -->
