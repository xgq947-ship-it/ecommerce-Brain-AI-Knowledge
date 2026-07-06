---
type: workflow
status: active
updated: 2026-07-06
source: ai-updated
workflow_id: jst_order_invoice_workorder
cn_name: "聚水潭发票工单"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_order_invoice_workorder --dry-run --outer-order-id <订单号> --title <抬头> --tax-no <税号> --address <注册地址> --phone <注册电话> --bank <开户行> --bank-account <账号> --amount <金额>"
run_cmd: "python3 run.py workflow jst_order_invoice_workorder --outer-order-id <订单号> --title <抬头> --tax-no <税号> --address <注册地址> --phone <注册电话> --bank <开户行> --bank-account <账号> --amount <金额> --execute"
triggers: ["jst_order_invoice_workorder", "聚水潭发票工单", "发票工单", "jst发票工单"]
---

# jst_order_invoice_workorder — 聚水潭发票工单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭发票工单

## 触发方式（触发词）

`jst_order_invoice_workorder`, `聚水潭发票工单`, `发票工单`, `jst发票工单`

```bash
# 预览：只解析订单与构建工单 payload，不提交
python3 run.py workflow jst_order_invoice_workorder \
  --outer-order-id <订单号> \
  --title <抬头> --tax-no <税号> \
  --address <注册地址> --phone <注册电话> \
  --bank <开户行> --bank-account <账号> \
  --amount <金额>

# 真实提交：同一组参数加 --execute
python3 run.py workflow jst_order_invoice_workorder \
  --outer-order-id <订单号> \
  --title <抬头> --tax-no <税号> \
  --address <注册地址> --phone <注册电话> \
  --bank <开户行> --bank-account <账号> \
  --amount <金额> --execute
```

## 业务目标

根据聚水潭订单号创建发票工单。调用方通常只需提供订单号、开票金额和购方开票信息；workflow 会先查订单，自动识别店铺名，并按店铺映射自动补开票主体公司。

## 参数规则

| 参数 | 规则 |
|------|------|
| `--order-id` / `--outer-order-id` | 二选一；推荐外部订单号用 `--outer-order-id` |
| `--title` | 发票抬头，必填 |
| `--tax-no` | 纳税人识别号，必填 |
| `--address` | 注册地址，必填 |
| `--phone` | 注册电话，必填 |
| `--bank` | 开户银行，必填 |
| `--bank-account` | 开户账号，必填 |
| `--amount` | 开票金额，必填，必须大于 0 |
| `--quantity` | 商品数量，默认 `1` |
| `--invoice-type` | 发票类型，默认 `专用发票` |
| `--shop-name` | 可选；默认从订单识别，可手动覆盖 |
| `--invoice-entity` | 可选；默认按店铺映射，可手动覆盖 |
| `--execute` | 真实提交；不传则只预览 |
| `--dry-run` | 干跑；强制跳过提交 |

## 执行流程（Steps）

| Step | 说明 | dry-run 行为 |
|------|------|------------|
| check_inputs | 解析并校验订单号、购方开票信息、金额等输入 | 正常运行（纯校验，无副作用） |
| resolve_order | 调用 ops（不含 `--execute`）解析订单、自动补店铺和开票主体、构建工单预览 | 尝试只读查询；平台不可达时 skip |
| submit_workorder | 真实提交发票工单（需加 `--execute`） | 直接跳过，绝不调用 `--execute` |
| collect_outputs | 汇总订单、店铺、开票主体、提交结果 | 正常运行 |

## 依赖能力

- `Ops-Cli` 的 `ops jst order invoice`
- 聚水潭 `order_list` 场景，用于按订单号查询订单
- 聚水潭 `order_invoice_workorder` 模板，用于真实提交发票工单
- 店铺到开票主体映射：已支持猫超启明店与奥克斯索隆店；未知店铺缺映射时直接失败，不提交

## 相关文件

- `运营自动化工具/workflows/jst_order_invoice_workorder/`
- `运营自动化工具/tasks/jst_order_invoice_workorder.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/invoice.py`

## Hermes 调用建议

✅ 可自动调用，但真实提交必须显式确认并加 `--execute`。

调用方给出订单号、金额和购方开票信息即可。默认不要追问 `shop-name` / `invoice-entity`；只有自动识别失败或店铺映射缺失时，再要求人工补充。

## Codex 开发建议

- 店铺主体映射维护在 `Ops-Cli/src/ops_cli/platforms/jst/invoice.py`
- 新店铺上线时先补映射和测试，再允许自动提交
- workflow 层只做编排，不直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，真实提交只能由 `--execute` 触发

<!-- AUTO-GENERATED:END -->
