---
type: overview
status: active
platform: all
updated: 2026-06-03
source: ai-updated
---

# Workflow 命令映射表

> AI 任务分发的命令速查表。所有命令均来自源项目代码扫描，未经人工推断。

<!-- AUTO-GENERATED:START -->

## 完整映射表

| 中文任务名 | workflow_id | 所属平台 | 当前状态 | dry-run 命令 | 执行命令（真实） | Hermes 可自动 |
|---|---|---|---|---|---|---|
| AI知识库同步更新 | `ai_knowledge_base_update` | all | active | `python3 run.py workflow ai_knowledge_base_update --source-root ... --kb-root ...` | 提供 `updates.json` 后再次运行 | ✅ 可自动调用 |
| 猫超账单整理 | `tmall_monthly_bill` | tmcs | active | `python3 run.py 猫超账单整理 --dry-run` | `python3 run.py 猫超账单整理` | ✅ 可自动调用 |
| 更新猫超商品列表 | `tmall_product_list` | tmcs | active | `python3 run.py 更新猫超商品列表 --dry-run` | `python3 run.py 更新猫超商品列表` | ✅ 可自动调用 |
| 猫超物流履约监控 | `tmcs_fulfillment_watch` | tmcs | 已跑通 | `python3 run.py 猫超履约监控 --dry-run` | `python3 run.py 猫超履约监控 --notify` | ✅ 可自动调用 |
| 猫超资金表生成 | `tmcs_fund_table_generate` | tmcs | active | `python3 run.py 猫超资金表生成 --month 2026-05 --dry-run` | `python3 run.py 猫超资金表生成 --month 2026-05` | ✅ 可自动调用 |
| 猫超库存实时监测 | `tmcs_realtime_inventory_watch` | tmcs | 已跑通 | `python3 run.py 猫超库存实时监测 --dry-run` | `python3 run.py 猫超库存实时监测 --output <桌面路径>` | ✅ 可自动调用 |
| 猫超营销端风险预警 | `tmcs_marketing_risk_warning` | tmcs | active | `python3 run.py 猫超营销风险预警 --dry-run` | `python3 run.py 猫超营销风险预警` | ✅ 可自动调用 |
| 猫超单品ROI测算 | `tmcs_sku_roi` | local | active | `python3 run.py 猫超单品ROI测算 --sku-code XXX --dry-run` | `python3 run.py 猫超单品ROI测算 --sku-code XXX` | ✅ 可自动调用 |
| 猫超商品信息同步聚水潭 | `tmcs_sync_jst_shop_goods` | multi | active | `python3 run.py 猫超商品信息同步聚水潭 --item-ids XXX --dry-run` | `python3 run.py 猫超商品信息同步聚水潭 --item-ids XXX --import-jst` | ⚠️ 需确认 |
| 猫超XP工单监控 | `tmcs_xp_workorder_watch` | tmcs | active | `python3 run.py 猫超工单监控 --dry-run` | `python3 run.py 猫超工单监控` | ✅ 可自动调用 |
| 创建智多星全站推广计划 | `tmcs_zdx_fullsite_plan_create` | tmcs | active | `python3 run.py 创建智多星全站推广计划 --item-id XXX --daily-budget 100 --dry-run` | 需 `--execute --confirm-plan-name XXX` | ✅ 可自动调用 |
| 猫超优先推广自动建计划 | `tmcs_priority_promotion_plan_create` | tmcs | active | `python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --dry-run` | `python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --execute` | ⚠️ 需确认 |
| 更新聚水潭商品资料 | `jst_product_sync` | jst | active | `python3 run.py 更新聚水潭资料 --dry-run` | `python3 run.py 更新聚水潭资料` | ✅ 可自动调用 |
| 聚水潭刷单订单打标 | `jst_order_label` | jst | active | `python3 run.py 刷单订单插黄旗 --dry-run` | `python3 run.py workflow jst_order_label --execute` | ✅ 可自动调用 |
| 聚水潭刷单报销工单 | `jst_brush_reimburse_workorder` | jst | active | `python3 run.py 刷单报销登记 --dry-run` | `python3 run.py 刷单报销登记` | ✅ 可自动调用 |
| 聚水潭发票工单 | `jst_order_invoice_workorder` | jst | active | `python3 run.py 聚水潭发票工单 --dry-run ...` | 需 `--execute` | ✅ 可自动调用 |
| 聚水潭揽收监控 | `jst_pickup_watch` | jst | active | `python3 run.py 聚水潭揽收监控 --dry-run` | `python3 run.py 聚水潭揽收监控 --notify` | ✅ 可自动调用 |
| 按摩椅订单自动备注 | `jst_massage_chair_order_remark` | jst | active | `python3 run.py 按摩椅订单自动备注 --dry-run` | `python3 run.py 按摩椅订单自动备注 --execute` | ✅ 可自动调用 |
| 猫超店铺商品销售分析 | `jst_tmcs_shop_product_sales_analysis` | jst | active | `python3 run.py workflow jst_tmcs_shop_product_sales_analysis --month 2026-05 --dry-run` | `python3 run.py workflow jst_tmcs_shop_product_sales_analysis --month 2026-05 --output output/编码.csv --execute` | ⚠️ 需确认 |
| 刷单表格登记 | `append_brush_orders` | local/jst | active | `python3 run.py 刷单表格登记 --dry-run` | `python3 run.py 刷单表格登记` | ✅ 可自动调用 |
| 买家秀自动化 | `buyer_show` | local | active | `python3 run.py buyer_show --buyer-show-path XXX --model XXX --dry-run` | 去掉 `--dry-run` | ✅ 可自动调用 |
| 更新公司网盘索引 | `company_nas_index` | local/nas | active | `python3 run.py 更新公司网盘索引 --dry-run` | `python3 run.py 更新公司网盘索引` | ✅ 可自动调用 |
| 公司网盘下载产品 | `company_nas_listing` | local/nas | active | `python3 run.py 公司网盘下载产品 --brand XX --category XX --models XX --dry-run` | 去掉 `--dry-run` | ✅ 可自动调用 |
| 失败任务重试队列 | `retry_queue` | local | active | `python3 run.py 查看失败任务` | `python3 run.py 查看失败任务 <id> --execute` | ✅ 可自动调用 |
| 买家秀文件整理 | `organize_buyer_show` | local | active | `python3 run.py workflow organize_buyer_show --path XXX --dry-run` | `python3 run.py 买家秀文件整理 --path XXX --execute` | ⚠️ 需确认 |
| 聚水潭订单物流查询 | `jst_order_logistics` | jst | active | `python3 run.py workflow jst_order_logistics --dry-run --order-id XXX` | `python3 run.py 物流查询 --order-id XXX --output 结果.json` | ✅ 可自动调用 |

## 触发词扩展（补充）

| 触发词 | workflow_id |
|---|---|
| 知识库同步、AI知识库、更新知识库 | `ai_knowledge_base_update` |
| 买家秀文件整理、整理买家秀文件、买家秀整理、整理买家秀 | `organize_buyer_show` |
| 物流查询、物流轨迹查询、订单物流查询、聚水潭物流查询、查询物流 | `jst_order_logistics` |
| 猫超店铺商品销售分析、商品销售情况分析、聚水潭商品销售分析 | `jst_tmcs_shop_product_sales_analysis` |
| 猫超优先推广自动建计划、猫超推广清单自动建计划、优先推广商品建计划、猫超智多星批量建计划 | `tmcs_priority_promotion_plan_create` |
| 猫超资金表生成、天猫超市资金表生成、生成猫超资金表、猫超公司资金表生成 | `tmcs_fund_table_generate` |

## 依赖能力速查

| workflow_id | 依赖能力 |
|---|---|
| `ai_knowledge_base_update` | 固定提示词、当前 AI 会话、`scripts/validate_ai_knowledge_base.py` |
| `jst_tmcs_shop_product_sales_analysis` | `ops jst report product-profit export`、`csv_analyzer.py` |
| `tmcs_priority_promotion_plan_create` | `tmcs_zdx_fullsite_plan_create`、`openpyxl`、优先推广清单、正在推广商品列表 |
| `tmcs_fund_table_generate` | `ops tmcs fund receivable-bill sum`、`ops tmcs fund promotion-balance sum`、`openpyxl`、`Pillow` |
| `organize_buyer_show` | 纯本地文件操作（`shutil`/`os`），无平台依赖 |

<!-- AUTO-GENERATED:END -->
