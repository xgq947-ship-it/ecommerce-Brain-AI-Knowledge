---
type: workflow
status: active
updated: 2026-06-18
source: ai-updated
workflow_id: revenue_query
cn_name: "营业额查询"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py workflow revenue_query --dry-run"
run_cmd: "python3 run.py workflow revenue_query"
triggers: ["revenue_query", "营业额查询", "今日营业额查询", "猫超今日营业额", "猫超营业额", "今日营业额", "猫超今日销售额", "天猫超市营业额", "天猫超市今日营业额"]
---

# 营业额查询

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

营业额查询

## 触发方式（触发词）

`revenue_query`、`营业额查询`、`今日营业额查询`、`猫超今日营业额`、`猫超营业额`、`今日营业额`、`猫超今日销售额`、`天猫超市营业额`、`天猫超市今日营业额`

```bash
python3 run.py workflow revenue_query --dry-run
python3 run.py workflow revenue_query
python3 run.py workflow revenue_query --date today --shop qiming
python3 run.py workflow revenue_query --date today --shop subor
python3 run.py 今日营业额查询
```

## 业务目标

提供通用营业额查询入口，不在 workflow 名称里绑定猫超缩写。默认查询今天、默认店铺 `qiming`，可通过 `--shop` 切换到其他聚水潭店铺。

当前营业额口径来自 `ops --json jst order stats` 的 `paid_amount`，即已付款金额，配套返回 `order_count`、`store`、`metric_field` 和 Ops-Cli context 路径。

## 执行流程

| Step | 说明 | dry-run 行为 |
|---|---|---|
| `check_inputs` | 解析 `--date`、`--shop`、`--dry-run`，默认 `today` / `qiming` | 只解析 |
| `fetch_order_stats` | 调用 `ops --json jst order stats --date <date> --shop <shop>` 查询营业额 | 不访问平台，只返回计划命令 |
| `collect_outputs` | 汇总日期、店铺、订单数、付款金额、字段口径 | 返回计划结果 |

## 依赖能力

- `ops --json jst order stats --date <date> --shop <shop>`
- `clients.ops_cli_client.run_ops_json`
- `Ops-Cli/src/ops_cli/platforms/jst/stats.py`
- 聚水潭 9222 SessionHub 登录态

## 相关文件

- `运营自动化工具/workflows/revenue_query/`
- `运营自动化工具/tasks/revenue_query.yaml`
- `运营自动化工具/tasks/revenue_query.yaml`
- `运营自动化工具/tests/test_revenue_query_workflow.py`
- `Ops-Cli/src/ops_cli/platforms/jst/stats.py`

## 输入

- `--date`：查询日期，默认 `today`；支持 Ops-Cli 已实现的日期表达。
- `--shop`：店铺 key，默认 `qiming`，可传 `subor` 等已注册店铺。
- `--dry-run`：只输出计划命令，不访问平台。

## 输出

- `date`
- `shop`
- `store`
- `order_count`
- `paid_amount`
- `metric_field`
- `planned`

## Hermes

本 workflow 是只读查询，已加入 `HERMES_AUTO_SAFE`。小时销售自动化应调用 `python3 run.py workflow revenue_query`，不要在自动化脚本里直接拼 `ops --json jst order stats ...`。

## Codex

新增营业额、今日销售额、按店铺销售额类自动化时，优先复用本 workflow；如需新增店铺，先在聚水潭店铺注册表维护 `--shop` 能识别的 key。

## 已知问题

依赖聚水潭登录态；无 TTY 或登录态失效时由 Ops-Cli 的交互恢复逻辑处理。`paid_amount` 口径以聚水潭订单统计接口当前返回为准。

## 下次优化

可补充多店铺聚合查询和固定时间段对比输出。

<!-- AUTO-GENERATED:END -->
