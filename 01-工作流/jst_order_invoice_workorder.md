---
type: workflow
status: active
updated: 2026-09-29
source: ai-updated
workflow_id: jst_order_invoice_workorder
cn_name: "聚水潭发票工单"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_order_invoice_workorder --dry-run --order-id <线上订单号> --title <抬头>"
run_cmd: "python3 run.py workflow jst_order_invoice_workorder --order-id <线上订单号> --title <抬头> [--tax-no <税号>] [--amount <开票金额>] --execute"
triggers: ["jst_order_invoice_workorder", "聚水潭发票工单", "发票工单", "jst发票工单", "个人发票工单", "聚水潭个人发票工单", "jst个人发票工单", "个人发票"]
---

# jst_order_invoice_workorder — 聚水潭发票工单

<!-- AUTO-GENERATED:START -->

## 状态

active（2026-09-24 重写：个人/公司抬头统一入口，替代旧的专票手填版；2026-09-29 起开票金额可用 --amount 覆盖）

## 所属平台

jst

## 中文名称

聚水潭发票工单

## 触发方式（触发词）

`jst_order_invoice_workorder`, `聚水潭发票工单`, `发票工单`, `jst发票工单`, `个人发票工单`, `聚水潭个人发票工单`, `jst个人发票工单`, `个人发票`

```bash
# 预览：解析订单、带出字段、查重，不提交
python3 run.py 发票工单 --order-id <线上订单号> --title <抬头>

# 真实提交（个人抬头 → 普通电子发票）
python3 run.py 发票工单 --order-id <线上订单号> --title <抬头> --execute
# 指定开票金额（客户申请口径；写入工单「实付金额」字段，财务按此开票）
python3 run.py 发票工单 --order-id <线上订单号> --title <抬头> --amount 221.40 --execute

# 公司抬头（有税号）→ 专用发票
python3 run.py 发票工单 --order-id <线上订单号> --title <公司抬头> --tax-no <税号> --execute
```

## 业务目标

按订单号在聚水潭创建「发票.」工单。沿用新建工单页面的真实链路：订单自动带出店铺、商品编码、款式、数量、实付金额、下单时间、商品信息、收件人，调用方只需补发票抬头。开票金额默认按订单实付，可用 `--amount` 指定客户申请口径（写入工单「实付金额」字段，财务按该字段开票）。

## 业务规则

| 情况 | 发票类型 |
|------|---------|
| 无税号（个人抬头） | 普通电子发票 |
| 有税号（公司抬头） | 专用发票 |
| 抬头含「公司/有限/经营部/工作室…」但无税号 | 直接失败，要求补 `--tax-no` |

- 开票主体：Ops-Cli 按店铺映射（猫超启明店、奥克斯索隆店、沃瑞健康按摩器专营店 等）；未映射店铺直接失败，可用 `--invoice-entity` 指定（须在聚水潭选项内）。
- 发票备注留空；执行人、时限取聚水潭「发票.」工单类型自身配置。
- 去重：订单已有「发票.」工单（已作废 DISABLED 除外）时 `already_exists=true`，不提交。

## 参数规则

| 参数 | 规则 |
|------|------|
| `--order-id` / `--outer-order-id` | 二选一；线上订单号或聚水潭内部单号均可 |
| `--title` | 发票抬头，必填 |
| `--tax-no` | 税号；有则按公司开专用发票 |
| `--invoice-entity` | 可选，覆盖店铺映射 |
| `--company-address` / `--company-bank` | 专票可选 |
| `--amount` | 开票金额（客户申请口径）；不传按订单实付，写入工单「实付金额」字段 |
| `--allow-duplicate` | 已有发票工单仍创建（聚水潭唯一校验仍可能拒绝） |
| `--execute` | 真实提交；不传只预览 |
| `--dry-run` | 干跑；强制跳过提交 |
| 旧参数 `--address/--phone/--bank/--bank-account` | 兼容，合并进专票字段 |
| 旧参数 `--quantity/--shop-name/--invoice-type` | 兼容但忽略（取订单/规则），输出 `ignored_legacy_args` |

## 执行流程（Steps）

| Step | 说明 | dry-run 行为 |
|------|------|------------|
| check_inputs | 校验参数，判定个人/公司与发票类型（invoice_rules.py） | 正常运行 |
| preview | 调 `ops jst order invoice`（不含 --execute）解析订单、带出字段、查重 | 只读；平台不可达时 skip |
| submit | 真实提交（需 --execute，且无已有工单） | 直接跳过 |
| collect_outputs | 汇总结果；无本地文件产物，Artifact 记 skipped | 正常运行 |

## 依赖能力

- `Ops-Cli` 的 `ops jst order invoice`（workOrderType/load + selectFieldValue + checkRepeat + batchInsert）
- 聚水潭 `order_list` 场景；不再需要 `ops jst order invoice learn` 与模板文件（已删除）
- 注意：`selectCreatedWoByField` 对「发票.」类型恒返回 null，去重必须用 `checkRepeat`

## 相关文件

- `运营自动化工具/workflows/jst_order_invoice_workorder/`
- `运营自动化工具/tasks/jst_order_invoice_workorder.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/invoice.py`

## Hermes 调用建议

✅ 可自动调用，但真实提交必须显式确认并加 `--execute`。调用方给出订单号和抬头即可（公司再给税号）；**发票通知场景须把通知里的开票金额用 `--amount` 传入**（否则工单按订单实付，开票金额会对不上）；不要追问金额、店铺、开票主体，只有店铺映射缺失时再要求人工补 `--invoice-entity`。

## Codex 开发建议

- 发票类型判定只在 `invoice_rules.py`，workflow 始终显式传 `--invoice-type`
- 店铺主体映射维护在 `Ops-Cli/src/ops_cli/platforms/jst/invoice.py` 的 `INVOICE_ENTITY_BY_SHOP_NAME`
- 新店铺上线时先补映射和测试，再允许自动提交

<!-- AUTO-GENERATED:END -->
