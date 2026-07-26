---
type: workflow
status: active
updated: 2026-06-20
source: ai-updated
workflow_id: jst_shop_profit_snapshot
cn_name: "聚水潭店铺利润快照"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_shop_profit_snapshot --dry-run"
run_cmd: "python3 run.py workflow jst_shop_profit_snapshot"
triggers: ["jst_shop_profit_snapshot", "聚水潭店铺利润快照", "店铺利润快照", "猫超日利润", "猫超月利润", "利润快照", "日利润飞书", "本月利润", "店铺利润", "月利润", "本月营业额", "月营业额", "月度营业额", "本月店铺营业额", "本月营销费用", "本月财务费用", "本月财务", "月度财务"]
---

# 聚水潭店铺利润快照

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭店铺利润快照

## 触发方式（触发词）

`jst_shop_profit_snapshot`、`聚水潭店铺利润快照`、`店铺利润快照`、`猫超日利润`、`猫超月利润`、`利润快照`、`日利润飞书`、`本月利润`、`店铺利润`、`月利润`、`本月营业额`、`月营业额`、`月度营业额`、`本月店铺营业额`、`本月营销费用`、`本月财务费用`、`本月财务`、`月度财务`

> 月度店铺财务（利润 / 营业额 / 营销费用 / 财务费用 等）都走本 workflow；按天营业额走 `revenue_query`。

```bash
python3 run.py workflow jst_shop_profit_snapshot --dry-run
python3 run.py workflow jst_shop_profit_snapshot
python3 run.py workflow jst_shop_profit_snapshot --month 2026-06
python3 run.py workflow jst_shop_profit_snapshot --month 2026-06 --metrics 营销费用,财务费用
python3 run.py workflow jst_shop_profit_snapshot --output /tmp/jst_profit_snapshot.json
```

中文兼容入口（`tasks/jst_shop_profit_snapshot.yaml` 直接映射本 workflow）：`python3 run.py 聚水潭店铺利润快照 --month 2026-06`

## 业务目标

统一封装聚水潭店铺利润查询。默认输出昨日利润快照，传 `--month YYYY-MM` 输出月度利润快照。上层日利润、月利润通知脚本只调用本 workflow，不再直接调用 `ops jst profit ...`。

workflow 会要求 Ops-Cli 使用 `--detail` 拉取完整结构，并在快照里保留 `metrics`、`summary_data_keys`、`raw_data`、`raw_response`，供后续接口或自动化读取全部字段。

数据源是聚水潭「经营利润多维度报表」，因此 outputs 与快照里的 `financial_summary` 已按科目编码精确匹配挑出店铺关键财务科目（销售收入、毛利额、营销费用 `660101`、平台费用 `660102`、管理费用 `6603`、财务费用 `6604`、快递费用 `6605`、经营利润 等，父子科目不串扰）；`--metrics 名称1,名称2` 可按名称包含匹配从全部指标里挑任意科目（含叶子项），结果放在 `selected_metrics`（KPI 命中项带 `kind=kpi`）。outputs 与快照还默认输出 `kpi_summary`（毛利率/退款率/单量/客单价/单均件数/商品件数/倍率/件均成本，不含「退货后/ByReturn」系列）；传 `--full` 时 outputs 额外带完整 37 条 `metrics`。`raw_data`/`raw_response`（约 433KB）只存快照文件、不进 outputs。

## 执行流程

| Step | 说明 | dry-run 行为 |
|---|---|---|
| `check_inputs` | 解析 `--month / --shop / --output / --metrics / --full / --dry-run`，确定昨日或月度查询 | 只解析 |
| `fetch_profit_detail` | 调用 `clients.ops_cli_client.run_ops_json` 执行 `ops --json jst profit yesterday/month --detail`；失败返回 `failure_result` | 不调用 Ops-Cli，只返回计划命令 |
| `write_snapshot` | 写出 JSON 快照（含 `financial_summary` / `kpi_summary`）到 `runtime/artifacts/jst_shop_profit_snapshot/` 或指定 `--output` | 不写文件，只返回计划路径 |
| `collect_outputs` | 返回 period、date/month、store、profit、metric_count、`financial_summary`、`kpi_summary`、（传 `--full` 时）完整 `metrics`、（传 `--metrics` 时）`selected_metrics`、output_path | 返回计划结果 |

## 依赖能力

- `ops --json jst profit yesterday --detail`
- `ops --json jst profit month --month YYYY-MM --detail`
- `clients.ops_cli_client.run_ops_json`
- 聚水潭 9222 SessionHub 登录态

## 相关文件

- `运营自动化工具/workflows/jst_shop_profit_snapshot/`
- `运营自动化工具/tasks/jst_shop_profit_snapshot.yaml`
- `运营自动化工具/tests/test_jst_shop_profit_snapshot_workflow.py`
- `Ops-Cli/src/ops_cli/platforms/jst/profit.py`
- `运营自动化工具/scripts/send_daily_profit_feishu.py`
- `运营自动化工具/scripts/send_monthly_profit_feishu.py`

## 输入

- `--month YYYY-MM`：查询月度利润；不传则查询昨日利润。
- `--shop <key>`：指定店铺；不传走 Ops-Cli 默认店铺。
- `--output <path.json>`：指定快照输出路径。
- `--metrics 名称1,名称2`：按名称包含匹配，从**全部利润科目与 KPI**里挑任意项（含叶子项，如 `万相台`、`毛利率`、`客单价`），结果放在 `selected_metrics`。
- `--full`：outputs 额外带完整 37 条利润科目 `metrics`（默认只给摘要）。
- `--dry-run`：只返回计划，不访问平台、不写文件。

## 输出

JSON 快照与 outputs 包含：

- `period`
- `date` 或 `month`
- `store`
- `profit`
- `metric_field`
- `financial_summary`：店铺关键财务科目摘要（label / value / percent / source_name）
- `kpi_summary`：运营 KPI（毛利率/退款率/单量/客单价/单均件数/商品件数/倍率/件均成本；label / key / value）
- `selected_metrics`：传 `--metrics` 时从利润科目+KPI 挑出的项
- `metrics`：完整 37 条利润科目（outputs 仅在 `--full` 时带；快照文件始终包含）
- `summary_data_keys`
- `raw_data`
- `raw_response`
- `ops_context_path`

## Hermes

该 workflow 是只读平台查询加本地快照写出，已加入 `HERMES_AUTO_SAFE`。Hermes 可按默认参数直接执行；涉及通知发送时，通知脚本仍负责发送动作，本 workflow 只负责利润数据快照。

## Codex

新增上层利润自动化时必须调用本 workflow，不要再在自动化脚本里直接拼 `ops jst profit ...`。如需暴露更多字段，优先扩展快照结构/`financial_summary` 或复用 `raw_response`，不要改变默认 Ops-Cli 非 `--detail` 契约。

## 已知问题

依赖聚水潭登录态；无 TTY 或登录态失效时由 Ops-Cli 的交互恢复逻辑处理。`financial_summary` 按聚水潭科目编码匹配，若报表科目调整，匹配不到的科目会被跳过（容错），不影响原始 `metrics`。

## 下次优化

如后续要对外提供 HTTP/API，可在接口层读取本 workflow 输出快照或直接调用 workflow，不绕回 Ops-Cli。

<!-- AUTO-GENERATED:END -->
