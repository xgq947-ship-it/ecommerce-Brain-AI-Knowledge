---
type: workflow
status: active
updated: 2026-09-19
source: ai-updated
workflow_id: jst_stock_by_warehouse
cn_name: "聚水潭商品库存分仓查询"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py 查商品库存 --sku SUJJPJA301 --dry-run"
run_cmd: "python3 run.py 查商品库存 --sku SUJJPJA301"
triggers: ["jst_stock_by_warehouse", "查商品库存", "查询商品库存", "商品库存查询", "商品库存分仓", "查询商品库存情况", "查库存分仓", "商品分仓库存"]
---

# 聚水潭商品库存分仓查询

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭商品库存分仓查询

## 触发方式（触发词）

`jst_stock_by_warehouse`, `查商品库存`, `查询商品库存`, `商品库存查询`, `商品库存分仓`, `查询商品库存情况`, `查库存分仓`, `商品分仓库存`

```bash
# 查询单个商品在各分仓的库存 / 订单占有
python3 run.py 查商品库存 --sku SUJJPJA301

# 多个商品编码（逗号分隔或重复 --sku）
python3 run.py 查商品库存 --sku SUJJPJA301,SUJJPJA302

# dry-run
python3 run.py workflow jst_stock_by_warehouse --sku SUJJPJA301 --dry-run
```

## 业务目标

替代手工打开聚水潭「商品库存(分仓)(新)」页面逐个商品筛选：按商品编码（支持多个）查询该商品在每个分仓的实际库存 / 订单占有情况，只输出「实际库存数 > 0 或 订单占有数 > 0」的分仓（含仓储方名称），不生成文件。

## 判定口径

| 项 | 规则 |
|---|---|
| 查询范围 | 全部分仓（页面默认视图，不分店铺） |
| 匹配方式 | 商品编码精确匹配（`sku_id`），支持多个编码 |
| 保留仓位 | 实际库存数 > 0 或 订单占有数 > 0；0 与负数（如 -1、-2）不展示 |
| 实际库存数 | 聚水潭 `qty` 字段（页面「实际库存」列） |
| 订单占有数 | 聚水潭 `order_lock` 字段（页面「订单占有」列） |

## 参数规则

| 参数 | 规则 |
|------|------|
| `--sku` | 商品编码，支持多个：逗号分隔或重复传入（必填） |
| `--dry-run` | 干跑 |

## 执行流程（Steps）

1. check_inputs — 解析参数、校验 --sku
2. fetch_stock — 调 `ops jst stock query`（只读；dry-run 不触发交互登录，平台不可达则 skip）
3. summarize — 过滤有效分仓并输出结果表

## 依赖能力

- `Ops-Cli` 的 `ops jst stock query --sku`
- 聚水潭 `order_list` 场景（apiweb.erp321.com `ItemApi/ItemSku/GetPageListV2`，全部分仓视图 `wms_warhouse_co_id=2147483647`）

## 相关文件

- `运营自动化工具/workflows/jst_stock_by_warehouse/`
- `运营自动化工具/tasks/jst_stock_by_warehouse.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/inventory.py`

## 输出

```
| 商品编码 | 商品名称 | 仓储方 | 实际库存数 | 订单占有数 |
|---|---|---|---|---|
| SUJJPJA301 | 【苏泊尔】颈肩护理仪PJ-A3【蓝色】 | 福安市索隆电子有限公司 | 121 | 7 |
```

- `--json` 中为 `outputs.结果`（逐行）、`outputs.结果表`（表格文本）、`有效分仓数`；某编码在所有分仓都无库存/占有 时为 `无有效分仓商品编码`，编码无效（平台无任何记录）时为 `未查询到商品编码`；无文件产物

## 已知问题

- 只读工作流，无写操作；负库存分仓（盘亏/超卖）默认不展示，需要时在 Ops-Cli 层调整过滤
- 一个商品编码在所有分仓的记录一般 < 200 条，接口按 200/页翻页兜底
- 库存为实时值（页面 `qty_modified` 随时更新），同一编码不同时间查询结果可能不同

<!-- AUTO-GENERATED:END -->

<!-- AUTO-GENERATED:END -->
