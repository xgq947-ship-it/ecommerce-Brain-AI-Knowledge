---
type: workflow
status: active
updated: 2026-06-07
source: ai-updated
workflow_id: jst_order_logistics
cn_name: "聚水潭订单物流查询"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_order_logistics --dry-run --order-id XXX"
run_cmd: "python3 run.py 物流查询 --order-id XXX --output 结果.json"
triggers: ["jst_order_logistics", "物流查询", "物流轨迹查询", "订单物流查询", "聚水潭物流查询", "查询物流"]
---

# 聚水潭订单物流查询

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭订单物流查询

## 触发方式（触发词）

`jst_order_logistics`、`物流查询`、`物流轨迹查询`、`订单物流查询`、`聚水潭物流查询`、`查询物流`

```bash
python3 run.py workflow jst_order_logistics --dry-run --order-id TEST001
python3 run.py 物流查询 --dry-run --order-id TEST001
python3 run.py workflow jst_order_logistics --order-id 12345 --output 结果.json
```

## 业务目标

把「查询物流轨迹」这一平台读取动作 step 化。业务层不直连聚水潭，平台读取全部委托给 Ops-Cli 的 `ops jst order logistics`；workflow 只负责参数解析、结果透出与产物记录，输出与 ops-cli 契约完全一致。

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析 `--order-id / --outer-order-id / --input / --limit / --output`，参数缺失直接失败 | 只解析 |
| `fetch_logistics` | 经 `clients/ops_cli_client.run_ops_json` 调 `ops jst order logistics` | **跳过，不发起真实查询** |
| `write_output` | 指定 `--output` 时把结果写成 JSON 并记 Artifact | **跳过，不写文件** |
| `collect_outputs` | 透出 ops-cli 同构结果 `{success, platform, command, data}` | 返回 skipped |

## dry-run 安全策略

物流查询虽是平台**读取**动作，但需要有效聚水潭登录态，且可能触发短信验证。因此 dry-run 一律**不发起真实查询**，`fetch_logistics / write_output / collect_outputs` 均返回 `skipped`，不消耗 session、不触发验证、不写文件。

## 依赖能力

- `ops --json jst order logistics`（聚水潭物流轨迹查询，封装在 Ops-Cli）
- `clients/ops_cli_client.run_ops_json`（业务层唯一桥接）

## 相关文件

- `运营自动化工具/workflows/jst_order_logistics/`
- `运营自动化工具/tasks/jst_order_logistics.yaml`
- `运营自动化工具/tasks/jst_order_logistics.yaml`

## 输入

- `--order-id <聚水潭订单号>`：可重复
- `--outer-order-id <外部平台订单号>`：可重复
- `--input <文件>`：订单号输入文件，支持 JSON/TXT/CSV
- `--limit <N>`：只查询前 N 个订单
- `--output <path.json>`：结果写到 JSON 文件，相对路径落 `runtime/logistics/`，省略则只在运行结果返回
- `--dry-run`：不发起真实查询

> `--order-id / --outer-order-id / --input` 至少传一个。

## 输出

与 `ops --json jst order logistics` 完全一致的 `success / platform / command / data`：

- 单订单：`data` 为单条 item（`logistics_no / logistics_company / logistics_status / signed / trace_events` 等）
- 批量：`data` 含 `summary` 与 `items[]`

## Hermes

✅ 可自动调用（已加入 `HERMES_AUTO_SAFE`）：只读查询、dry-run 不发起真实请求。注意需有效聚水潭登录态，且真实查询可能触发短信验证。

## Codex

不出现聚水潭 URL / Cookie / Token / Selector / Playwright / CDP；不直连平台、不管理 session，登录恢复与短信验证由 Ops-Cli 负责，业务层只读 `error_code` 契约字段。

## 已知问题

短信验证、登录态失效等鉴权问题由 Ops-Cli 返回 `error_code`，本 workflow 不自行处理。

## 下次优化

增加批量结果摘要导出与异常物流（超时/退回）筛选标记。

<!-- AUTO-GENERATED:END -->
