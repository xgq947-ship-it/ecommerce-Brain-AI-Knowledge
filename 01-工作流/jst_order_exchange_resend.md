---
type: workflow
status: active
updated: 2026-06-21
source: ai-updated
workflow_id: jst_order_exchange_resend
cn_name: "聚水潭订单换货补发"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --dry-run"
run_cmd: "python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --execute --confirm-order-no 订单号"
triggers: ["jst_order_exchange_resend", "聚水潭订单换货补发", "聚水潭补发", "聚水潭换货", "订单补发", "订单换货"]
---

# jst_order_exchange_resend — 聚水潭订单换货补发

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭订单换货补发

## 触发方式（触发词）

`jst_order_exchange_resend`, `聚水潭订单换货补发`, `聚水潭补发`, `聚水潭换货`, `订单补发`, `订单换货`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --dry-run

# learn-only（9222 Chrome 学习页面路径，不提交）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --learn-only --dry-run

# execute（真实提交，必须二次确认订单号）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --execute --confirm-order-no 订单号
```

## 业务目标

按订单发起聚水潭换货 / 补发流程。workflow 负责参数校验、资格校验、dry-run 保护和结果汇总；JST 页面探索、9222 Chrome、Selector、Cookie、Token、URL、Playwright、CDP 和提交请求全部留在 Ops-Cli 平台层。

## 执行流程（Steps）

| Step | 说明 | dry-run 行为 |
|------|------|------------|
| check_inputs | 校验 order_no、mode、execute、confirm_order_no、qty | 正常运行（纯校验） |
| inspect_existing_capabilities | 调 Ops-Cli preview 解析订单、状态与商品匹配 | 平台不可达时 skip |
| learn_or_preview_flow | --learn-only 调 Ops-Cli learn；否则调 preview | 探索失败时 skip |
| validate_eligibility | 订单存在、状态允许、商品匹配，否则停止 | 无 preview 数据时 skip |
| submit_if_execute | 仅 --execute 且 confirm_order_no 一致时调 Ops-Cli submit | 直接跳过，绝不调用 --execute |
| collect_outputs | 汇总 submitted、final_payload、result、截图与探索步骤 | 正常运行 |

## 真实提交行为

Ops-Cli 只有在 `data/jst/order_exchange_resend_template.json` 存在且 `confirmed=true` 时才会真实提交。模板包含 `method`、`url`、`post_data_template`、`field_map`、`eligible_status`，由平台层用 `final_payload` 渲染内部订单 ID、线上订单号、SKU、数量、原因和备注后请求 JST。模板缺失时 submit 在输出 `final_payload` 后返回 `submitted=false` 与 `pending_confirmation`，不执行不可逆提交。

## 安全边界

- workflow 层只通过 `clients/ops_cli_client.py` 调 `ops --json`，不保存平台细节。
- `--execute` 必须和 `--confirm-order-no` 同时使用，且确认订单号必须等于订单号。
- 找不到订单、状态不允许、商品不匹配时停止。
- 不修改订单金额、收货地址、账号密码、cookie、token、session，不绕过验证码，不无限重试。

## 依赖能力

- Ops-Cli：`jst order exchange-resend learn`
- Ops-Cli：`jst order exchange-resend preview`
- Ops-Cli：`jst order exchange-resend submit`
- SessionHub：`order_list` / `order_exchange_resend`

## 相关文件

- `运营自动化工具/workflows/jst_order_exchange_resend/`
- `运营自动化工具/tasks/jst_order_exchange_resend.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/exchange_resend.py`
- `Ops-Cli/data/jst/order_exchange_resend_template.json`

## Hermes 调用建议

⚠️ 需确认。该 workflow 可 dry-run 预览；真实 execute 涉及不可逆售后提交，必须人工确认测试订单和 confirmed template。

## Codex 开发建议

- 新增页面学习或请求字段只改 Ops-Cli 平台层。
- workflow / tasks 禁止出现 JST URL、Cookie、Token、Selector、Playwright、CDP。
- 新增真实提交能力必须补 Ops-Cli mock 测试，并保留无模板 pending_confirmation 护栏。

<!-- AUTO-GENERATED:END -->
