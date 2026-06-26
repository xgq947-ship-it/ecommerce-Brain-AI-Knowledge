---
type: workflow
status: active
updated: 2026-06-27
source: ai-updated
workflow_id: jst_order_exchange_resend
cn_name: "聚水潭订单换货补发"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --sku-code 商品编码 --dry-run"
run_cmd: "python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --sku-code 商品编码 --execute --confirm-order-no 订单号"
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
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --sku-code 商品编码 --dry-run

# learn-only（学习页面路径，不提交）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --learn-only --dry-run
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --learn-only --dry-run

# execute（真实提交，必须二次确认订单号）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --execute --confirm-order-no 订单号
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --sku-code 商品编码 --execute --confirm-order-no 订单号
```

## 业务目标

按订单发起聚水潭换货 / 补发流程。workflow 负责参数校验、资格校验、dry-run 保护和结果汇总；平台交互和提交请求全部留在 Ops-Cli 平台层。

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

`resend` 补发只有在 `data/jst/order_exchange_resend_template.json` 存在且 `confirmed=true` 时才会真实提交。当前已确认 `resend` 路径是**整单补发**（按原订单全部明细原样补发，`CreateReissueOrderAllItem` 只用内部订单 ID）。`final_payload.sku_code` 仅作信息展示，不参与提交渲染；resend 模式显式传 `--sku-code` 或 `--qty != 1` 会被 submit 直接拒绝（preview 给出同样 warnings），避免「以为按 SKU 部分补发、实际整单补发」的误操作。模板缺失、订单状态不在 `eligible_status`、模式不受模板支持时，submit 会停止，不执行不可逆提交。

`exchange` 换货已支持真实页面链路执行；`--sku-code` 表示换入目标商品，退回商品默认取原订单商品；未传 `--sku-code` 时默认以原订单商品作为换货商品。真实路径是订单列表商品行的 `换货` 按钮：打开「请选择换货商品」后，先清空默认带入的「款式编码」，再按「商品编码」搜索换入目标并选中。商品选择器底部「确定」会触发聚水潭 `ChangeBatchItem`，属于真实改订单动作；learn-only 只会搜索并选中目标商品，不点击「确定」。`submit --mode exchange --execute` 会在 `--confirm-order-no` 与 `--order-no` 一致后直接走浏览器流，允许 Hermes 自动点击「确定」，并等待订单行商品编码变为目标编码。换货默认允许订单状态：`已发货`、`未发货`、`已付款待审核`、`异常`；旧 confirmed template 即使只写了 `已发货`，Ops-Cli 也会合并这组默认换货状态后再判断资格。若聚水潭返回“已补发过，是否继续”这类二次确认提示，Ops-Cli 不会默认强制重复创建，会按失败返回给 workflow。

## 安全边界

- workflow 层只通过 `clients/ops_cli_client.py` 调 `ops --json`，不保存平台细节。
- `--execute` 必须和 `--confirm-order-no` 同时使用，且确认订单号必须等于订单号。
- 找不到订单、状态不允许、商品不匹配时停止。
- 不修改订单金额、收货地址、账号密码，不绕过验证码，不无限重试。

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

✅ 可自动调用。Hermes 在用户明确给出订单号和换入商品编码时可直接执行换货；执行命令必须同时带 `--execute` 和同订单号的 `--confirm-order-no`，允许自动点击商品选择器「确定」。

## Codex 开发建议

- 新增页面学习或请求字段只改 Ops-Cli 平台层。
- workflow / tasks 禁止保存或感知平台请求细节。
- 新增真实提交能力必须补 Ops-Cli mock 测试；换货走 `ChangeBatchItem` 浏览器流，补发仍保留无模板 pending_confirmation 护栏。

<!-- AUTO-GENERATED:END -->
