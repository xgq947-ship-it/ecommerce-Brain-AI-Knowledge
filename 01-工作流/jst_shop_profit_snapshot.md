---
type: workflow
status: active
updated: 2026-06-18
source: ai-updated
workflow_id: jst_shop_profit_snapshot
cn_name: "聚水潭店铺利润快照"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_shop_profit_snapshot --dry-run"
run_cmd: "python3 run.py workflow jst_shop_profit_snapshot"
triggers: ["jst_shop_profit_snapshot", "聚水潭店铺利润快照", "店铺利润快照", "猫超日利润", "猫超月利润", "利润快照", "日利润飞书"]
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

`jst_shop_profit_snapshot`、`聚水潭店铺利润快照`、`店铺利润快照`、`猫超日利润`、`猫超月利润`、`利润快照`、`日利润飞书`

```bash
python3 run.py workflow jst_shop_profit_snapshot --dry-run
python3 run.py workflow jst_shop_profit_snapshot
python3 run.py workflow jst_shop_profit_snapshot --month 2026-06
python3 run.py workflow jst_shop_profit_snapshot --output /tmp/jst_profit_snapshot.json
```

## 业务目标

统一封装聚水潭店铺利润查询。默认输出昨日利润快照，传 `--month YYYY-MM` 输出月度利润快照。上层日利润、月利润通知脚本只调用本 workflow，不再直接调用 `ops jst profit ...`。

workflow 会要求 Ops-Cli 使用 `--detail` 拉取完整结构，并在快照里保留 `metrics`、`summary_data_keys`、`raw_data`、`raw_response`，供后续接口或自动化读取全部字段。

## 执行流程

| Step | 说明 | dry-run 行为 |
|---|---|---|
| `check_inputs` | 解析 `--month / --shop / --output / --dry-run`，确定昨日或月度查询 | 只解析 |
| `fetch_profit_detail` | 调用 `clients.ops_cli_client.run_ops_json` 执行 `ops --json jst profit yesterday/month --detail` | 不调用 Ops-Cli，只返回计划命令 |
| `write_snapshot` | 写出 JSON 快照到 `runtime/artifacts/jst_shop_profit_snapshot/` 或指定 `--output` | 不写文件，只返回计划路径 |
| `collect_outputs` | 返回 period、date/month、store、profit、metric_count、output_path | 返回计划结果 |

## 依赖能力

- `ops --json jst profit yesterday --detail`
- `ops --json jst profit month --month YYYY-MM --detail`
- `clients.ops_cli_client.run_ops_json`
- 聚水潭 9222 SessionHub 登录态

## 相关文件

- `运营自动化工具/workflows/jst_shop_profit_snapshot/`
- `运营自动化工具/tests/test_jst_shop_profit_snapshot_workflow.py`
- `Ops-Cli/src/ops_cli/platforms/jst/profit.py`
- `Ops-Cli/scripts/send_daily_profit_feishu.py`
- `Ops-Cli/scripts/send_monthly_profit_feishu.py`

## 输入

- `--month YYYY-MM`：查询月度利润；不传则查询昨日利润。
- `--shop <key>`：指定店铺；不传走 Ops-Cli 默认店铺。
- `--output <path.json>`：指定快照输出路径。
- `--dry-run`：只返回计划，不访问平台、不写文件。

## 输出

JSON 快照包含：

- `period`
- `date` 或 `month`
- `store`
- `profit`
- `metric_field`
- `scene`
- `source`
- `metrics`
- `summary_data_keys`
- `raw_data`
- `raw_response`
- `ops_context_path`

## Hermes

该 workflow 是只读平台查询加本地快照写出，已加入 `HERMES_AUTO_SAFE`。Hermes 可按默认参数直接执行；涉及通知发送时，通知脚本仍负责发送动作，本 workflow 只负责利润数据快照。

## Codex

新增上层利润自动化时必须调用本 workflow，不要再在自动化脚本里直接拼 `ops jst profit ...`。如需暴露更多字段，优先扩展快照结构或复用 `raw_response`，不要改变默认 Ops-Cli 非 `--detail` 契约。

## 已知问题

依赖聚水潭登录态；无 TTY 或登录态失效时由 Ops-Cli 的交互恢复逻辑处理。

## 下次优化

如后续要对外提供 HTTP/API，可在接口层读取本 workflow 输出快照或直接调用 workflow，不绕回 Ops-Cli。

<!-- AUTO-GENERATED:END -->
