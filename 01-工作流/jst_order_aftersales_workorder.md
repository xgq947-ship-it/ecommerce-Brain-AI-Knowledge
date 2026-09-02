---
type: workflow
status: active
updated: 2026-09-02
source: ai-updated
workflow_id: jst_order_aftersales_workorder
cn_name: "聚水潭售后工单"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_order_aftersales_workorder --dry-run --wo-type <小件|大件|足浴盆> --order-id <订单号> --category <问题分类路径> --liability <责任方>"
run_cmd: "python3 run.py workflow jst_order_aftersales_workorder --wo-type <小件|大件|足浴盆> --order-id <订单号> --category <问题分类路径> --result <处理结果> --liability <责任方> --execute"
triggers: ["jst_order_aftersales_workorder", "聚水潭售后工单", "售后工单", "售后工单小件", "售后工单大件", "售后工单足浴盆", "按摩椅售后工单", "足浴盆售后工单"]
---

# jst_order_aftersales_workorder — 聚水潭售后工单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭售后工单

## 触发方式（触发词）

`jst_order_aftersales_workorder`, `聚水潭售后工单`, `售后工单小件`, `售后工单大件`, `售后工单足浴盆`

```bash
# 预览：解析订单 + 取订单自动字段 + 查重，构建工单 payload，不提交
python3 run.py workflow jst_order_aftersales_workorder \
  --wo-type 小件 --order-id <订单号> \
  --category "客户问题/按摩不舒服" --result 维修 --liability 客户

# 真实提交：同一组参数加 --execute
python3 run.py workflow jst_order_aftersales_workorder \
  --wo-type 大件 --order-id <订单号> \
  --category "客户问题/体验不满意/力度大" --result 维修 --liability 客户 --factory 景拓 \
  --execute

# 中文入口（三种，等价于对应 --wo-type）
python3 run.py 聚水潭售后工单小件 --order-id <订单号> --category "客户问题/按摩不舒服" --liability 客户
python3 run.py 聚水潭售后工单大件 --order-id <订单号> --category "客户问题/力度大" --liability 客户 --factory 景拓
python3 run.py 聚水潭售后工单足浴盆 --order-id <订单号> --category "客户问题/按摩不舒服" --liability 厂家
```

## 业务目标

根据聚水潭订单号创建售后工单，支持三种工单类型：小件（小件按摩器）/ 大件（按摩椅）/ 足浴盆。
调用方只需提供订单号与「人决策字段」（问题分类、处理结果、责任方，按摩椅另加厂家）；
其余字段（线上单号、店铺、SKU、款式、商品数量、买家账号、实付金额、物流公司/单号、下单时间、
商品信息 itemInfo）由平台层从订单自动带出。

问题分类的合法级联树与各选项由平台层 `ops jst order aftersales describe --wo-type <类型>` 提供，
AI 据工单内容从中挑选合法值再提交。

## 参数规则

| 参数 | 规则 |
|------|------|
| `--wo-type` | 必填。小件 / 大件 / 足浴盆（也接受 小件按摩器 / 按摩椅 / 足浴盆1 别名） |
| `--order-id` / `--outer-order-id` | 二选一，订单号 |
| `--category` | 必填。问题分类级联路径，如 `客户问题/按摩不舒服`（按摩椅可为三级 `客户问题/体验不满意/力度大`） |
| `--result` | 可选。处理结果，如 维修 / 补偿 / 退货 / 换货 |
| `--liability` | 必填。责任方选择，如 客户 / 厂家 / 快递 / 福安仓库 |
| `--factory` | 仅大件（按摩椅）有效。厂家，如 景拓 |
| `--allow-duplicate` | 该订单已存在同类工单时仍强制创建（默认拒绝，去重） |
| `--execute` | 真实提交；不加则只预览 |

## 执行流程（Steps）

1. check_inputs — 解析并校验参数（wo-type、订单号、问题分类、责任方必填）
2. preview — 调 `ops jst order aftersales`（不含 --execute）：解析订单 → selectFieldValue 取自动字段 → 查重 → 构建 payload
3. submit — 真实提交（需 --execute；dry-run 强制跳过）
4. collect_outputs — 汇总结果

## 依赖能力

- `Ops-Cli` 的 `ops jst order aftersales` 与 `ops jst order aftersales describe`
- 聚水潭 `order_list` 场景，用于按订单号查询内部订单号
- 平台层售后工单模板 `Ops-Cli/.../jst/aftersales_templates/{小件,大件,足浴盆}.json`，定义各类型字段集与选项/级联树
- 平台接口：`workOrderField/selectFieldValue`（订单自动字段）、`workOrder/selectCreatedWoByField`（去重）、`workOrder/batchInsert`（提交）

## 相关文件

- `运营自动化工具/workflows/jst_order_aftersales_workorder/`
- `运营自动化工具/tasks/jst_order_aftersales_workorder_small.yaml`
- `运营自动化工具/tasks/jst_order_aftersales_workorder_chair.yaml`
- `运营自动化工具/tasks/jst_order_aftersales_workorder_foot.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/aftersales.py`
- `Ops-Cli/src/ops_cli/platforms/jst/aftersales_templates/`

## 平台边界

平台逻辑（订单查询、woTypeId/fieldId、级联/选项、selectFieldValue、selectCreatedWoByField 去重、
batchInsert）完全由 Ops-Cli `jst/aftersales.py` 持有；三种工单的字段集与选项由平台层模板
`aftersales_templates/*.json` 定义。业务层不含平台 URL/Cookie/Token/Selector，不写 fieldId。

## 已知问题

- 问题分类以「一级/二级[/三级]」中文路径传入，平台层校验并转为标签数组提交；不在合法级联树内会被拒绝。
- 该订单已存在同类工单时默认拒绝提交，需重复创建须加 `--allow-duplicate`。
- 订单查询依赖聚水潭订单列表会话；会话异常时预览步骤在 dry-run 下安全降级为 skip。

<!-- AUTO-GENERATED:END -->
