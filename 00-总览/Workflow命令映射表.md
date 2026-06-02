---
type: command-map
updated: 2026-06-02
source: auto-generated
---

# Workflow 命令映射表

> AI 任务分发的命令速查表。所有命令均来自源项目代码扫描，未经人工推断。

<!-- AUTO-GENERATED:START -->

## 完整映射表

| 中文任务名 | workflow_id | 所属平台 | 当前状态 | dry-run 命令 | 执行命令（真实） | Hermes 可自动 |
|---|---|---|---|---|---|---|
| 猫超账单整理 | `tmall_monthly_bill` | tmcs | active | `python3 run.py 猫超账单整理 --dry-run` | `python3 run.py 猫超账单整理` | ⚠️ 需确认 |
| 更新猫超商品列表 | `tmall_product_list` | tmcs | active | `python3 run.py 更新猫超商品列表 --dry-run` | `python3 run.py 更新猫超商品列表` | ✅ 可自动调用 |
| 猫超物流履约监控 | `tmcs_fulfillment_watch` | tmcs | **已跑通** | `python3 run.py 猫超履约监控 --dry-run` | `python3 run.py 猫超履约监控 --notify` | ✅ 可自动调用 |
| 猫超单品ROI测算 | `tmcs_sku_roi` | local | active | `python3 run.py 猫超单品ROI测算 --sku-code XXX --dry-run` | `python3 run.py 猫超单品ROI测算 --sku-code XXX` | ✅ 可自动调用 |
| 猫超商品信息同步聚水潭 | `tmcs_sync_jst_shop_goods` | multi | active | `python3 run.py 猫超商品信息同步聚水潭 --item-ids XXX --dry-run` | `python3 run.py 猫超商品信息同步聚水潭 --item-ids XXX --import-jst` | ⚠️ 需确认 |
| 猫超XP工单监控 | `tmcs_xp_workorder_watch` | tmcs | active | `python3 run.py 猫超工单监控 --dry-run` | `python3 run.py 猫超工单监控` | ✅ 可自动调用 |
| 创建智多星全站推广计划 | `tmcs_zdx_fullsite_plan_create` | tmcs | active | `python3 run.py 创建智多星全站推广计划 --item-id XXX --daily-budget 100 --dry-run` | 需 `--execute --confirm-plan-name XXX` | ⚠️ 需确认 |
| 更新聚水潭商品资料 | `jst_product_sync` | jst | active | `python3 run.py 更新聚水潭资料 --dry-run` | `python3 run.py 更新聚水潭资料` | ✅ 可自动调用 |
| 聚水潭刷单订单打标 | `jst_order_label` | jst | active | `python3 run.py 刷单订单插黄旗 --dry-run` | `python3 run.py workflow jst_order_label --execute` | ⚠️ 需确认 |
| 聚水潭刷单报销工单 | `jst_brush_reimburse_workorder` | jst | active | `python3 run.py 刷单报销登记 --dry-run` | `python3 run.py 刷单报销登记` | ⚠️ 需确认 |
| 聚水潭发票工单 | `jst_order_invoice_workorder` | jst | active | `python3 run.py 聚水潭发票工单 --dry-run ...` | 需 `--execute` | ⚠️ 需确认 |
| 聚水潭揽收监控 | `jst_pickup_watch` | jst | active | `python3 run.py 聚水潭揽收监控 --dry-run` | `python3 run.py 聚水潭揽收监控 --notify` | ✅ 可自动调用 |
| 按摩椅订单自动备注 | `jst_massage_chair_order_remark` | jst | active | `python3 run.py 按摩椅订单自动备注 --dry-run` | `python3 run.py 按摩椅订单自动备注 --execute` | ⚠️ 需确认 |
| 刷单表格登记 | `append_brush_orders` | local/jst | active | `python3 run.py 刷单表格登记 --dry-run` | `python3 run.py 刷单表格登记` | ⚠️ 需确认 |
| 买家秀自动化 | `buyer_show` | local | active | `python3 run.py buyer_show --buyer-show-path XXX --model XXX --dry-run` | 去掉 `--dry-run` | ⚠️ 需确认 |
| 更新公司网盘索引 | `company_nas_index` | local/nas | active | `python3 run.py 更新公司网盘索引 --dry-run` | `python3 run.py 更新公司网盘索引` | ✅ 可自动调用 |
| 公司网盘下载产品 | `company_nas_listing` | local/nas | active | `python3 run.py 公司网盘下载产品 --brand XX --category XX --models XX --dry-run` | 去掉 `--dry-run` | ⚠️ 需确认 |
| 失败任务重试队列 | `retry_queue` | local | active | `python3 run.py 查看失败任务` | `python3 run.py 查看失败任务 <id> --execute` | ✅ 可自动调用 |

## 触发词扩展（模糊匹配参考）

| 触发词 | workflow_id |
|---|---|
| 猫超账单、月账单、HDB、账单整理、整理猫超账单 | `tmall_monthly_bill` |
| 更新猫超商品、猫超商品列表 | `tmall_product_list` |
| 猫超履约、物流履约、商家仓履约 | `tmcs_fulfillment_watch` |
| ROI测算、单品ROI、猫超ROI | `tmcs_sku_roi` |
| 聚水潭商品同步猫超、库存同步、平台商品ID同步 | `tmcs_sync_jst_shop_goods` |
| 猫超工单、XP工单 | `tmcs_xp_workorder_watch` |
| 智多星、全站推广、货品全站推 | `tmcs_zdx_fullsite_plan_create` |
| 更新聚水潭资料、聚水潭商品资料、JST商品 | `jst_product_sync` |
| 刷单打标、刷单黄旗、插黄旗、特殊件标记 | `jst_order_label` |
| 刷单报销、刷单报销登记、特殊单报销打款 | `jst_brush_reimburse_workorder` |
| 发票工单、聚水潭发票 | `jst_order_invoice_workorder` |
| 揽收监控、订单揽收异常、快递揽收 | `jst_pickup_watch` |
| 按摩椅备注、按摩椅订单 | `jst_massage_chair_order_remark` |
| 刷单登记、追加刷单、微信刷单表格 | `append_brush_orders` |
| 买家秀、评价图、买家秀打包 | `buyer_show` |
| 公司网盘索引、NAS索引、扫描网盘 | `company_nas_index` |
| 公司网盘下载、NAS产品、网盘下载 | `company_nas_listing` |
| 失败任务、查看重试、重放任务 | `retry_queue` |

## 依赖能力速查

| workflow_id | 依赖 Ops-Cli 命令 |
|---|---|
| `tmall_monthly_bill` | `ops tmcs bill download`, `ops tmcs promotion-bill download` |
| `tmall_product_list` | `ops tmcs product sync` |
| `tmcs_fulfillment_watch` | `ops tmcs fulfillment overview` |
| `tmcs_sku_roi` | _无平台调用（纯本地 Excel）_ |
| `tmcs_sync_jst_shop_goods` | `ops tmcs stock query`, `ops jst shop-goods import` |
| `tmcs_xp_workorder_watch` | `ops tmcs xp-workorder count` |
| `tmcs_zdx_fullsite_plan_create` | `ops tmcs zdx fullsite-plan create` |
| `jst_product_sync` | `ops jst product sync` |
| `jst_order_label` | `ops jst order label` |
| `jst_brush_reimburse_workorder` | `ops jst order reimburse` |
| `jst_order_invoice_workorder` | `ops jst order invoice` |
| `jst_pickup_watch` | `ops jst order pickup-watch` |
| `jst_massage_chair_order_remark` | `ops jst order query`, `ops jst order remark` |
| `append_brush_orders` | `ops jst order label`（打标触发） |
| `buyer_show` | _无平台调用（纯本地）_ |
| `company_nas_index` | _无平台调用（NAS 挂载）_ |
| `company_nas_listing` | _无平台调用（NAS 挂载）_ |
| `retry_queue` | _视重放任务而定_ |

## 数据来源说明

本表基于以下文件自动生成，不含人工推断：

- `运营自动化工具/workflows/*/workflow.py`（workflow_id、steps）
- `运营自动化工具/tasks/*.yaml`（中文触发词、aliases）
- `运营自动化工具/tasks/*/task.yaml`（子目录中文触发词）
- `运营自动化工具/README.md`（执行命令参考）

最后同步：2026-06-02

<!-- AUTO-GENERATED:END -->
