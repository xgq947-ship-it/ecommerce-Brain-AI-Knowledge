---
type: overview
status: active
platform: all
updated: 2026-06-12
source: ai-updated
---

# Workflow 命令映射表

> AI 任务分发的命令速查表。所有命令均来自源项目代码扫描，未经人工推断。

<!-- AUTO-GENERATED:START -->

## 最后生成时间

由 `scripts/gen_workflow_dispatch.py` 从各 workflow 文件 frontmatter 确定性生成，请勿手改本区。

## 全量派发表（共 50 个）

| 中文名 | workflow_id | 平台 | 状态 | dry-run 命令 | 真实执行 | Hermes |
|---|---|---|---|---|---|---|
| AI 文件迭代优化 | `ai_file_iterate` | local | active | `python3 run.py workflow ai_file_iterate --dry-run` | `python3 run.py 文件优化 --request \"优化这个文件 <路径>\` | ✅ 可自动调用 |
| AI知识库同步更新 | `ai_knowledge_base_update` | all | active | `python3 run.py workflow ai_knowledge_base_update --source-root ... --kb-root ...` | 提供 updates.json 后再次运行 | ✅ 可自动调用 |
| 刷单表格登记 | `append_brush_orders` | local/jst | active | `python3 run.py 刷单表格登记 --dry-run` | `python3 run.py 刷单表格登记` | ✅ 可自动调用 |
| 买家秀自动化 | `buyer_show` | local | active | `python3 run.py buyer_show --buyer-show-path XXX --model XXX --dry-run` | 去掉 --dry-run | ✅ 可自动调用 |
| 更新公司网盘索引 | `company_nas_index` | local/nas | active | `python3 run.py 更新公司网盘索引 --dry-run` | `python3 run.py 更新公司网盘索引` | ✅ 可自动调用 |
| 公司网盘下载产品 | `company_nas_listing` | local/nas | active | `python3 run.py workflow company_nas_listing --path 苏泊尔/按摩靠垫/K4 --dry-run` | 去掉 --dry-run | ✅ 可自动调用 |
| 京东快车推广轮换 | `jd_kuaiche_plan_rotate` | jd | active | `python3 run.py 京东快车推广轮换 --dry-run` | `python3 run.py workflow jd_kuaiche_plan_rotate --execute` | ⚠️ 需确认 |
| 京东快车批量推广轮换 | `jd_kuaiche_plan_rotate_batch` | jd | active | `python3 run.py workflow jd_kuaiche_plan_rotate_batch --request-file <request.json> --dry-run` | `python3 run.py workflow jd_kuaiche_plan_rotate_batch --request-file <request.json> --execute` | ⚠️ 需确认 |
| 京东快车秒级监控 | `jd_kuaiche_plan_rotate_watch` | jd | active | `python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --dry-run` | `python3 run.py workflow jd_kuaiche_plan_rotate_watch --request-file <request.json> --execute` | ⚠️ 需确认 |
| 聚水潭售后自动完成工单 | `jst_aftersale_auto_complete` | jst | active | `python3 run.py workflow jst_aftersale_auto_complete --dry-run` | `python3 run.py workflow jst_aftersale_auto_complete --execute --json` | ⚠️ 需确认 |
| 聚水潭换货售后单 | `jst_aftersale_exchange` | jst | active | `python3 run.py 售后换货 --order-no <线上订单号> --dry-run` | `python3 run.py 售后换货 --order-no <线上订单号> --execute --confirm-order-no <线上订单号>` | ⚠️ 需确认 |
| 聚水潭售后退货退回仓库判定 | `jst_aftersale_return_check` | jst | active | `python3 run.py workflow jst_aftersale_return_check --dry-run` | `python3 run.py workflow jst_aftersale_return_check` | ⚠️ 需确认 |
| 聚水潭售后工单检测 | `jst_aftersales_workorder_scan` | jst | active | `python3 run.py workflow jst_aftersales_workorder_scan --dry-run` | `python3 run.py workflow jst_aftersales_workorder_scan` | ⚠️ 需确认 |
| 聚水潭刷单报销工单 | `jst_brush_reimburse_workorder` | jst | active | `python3 run.py 刷单报销登记 --dry-run` | `python3 run.py 刷单报销登记` | ✅ 可自动调用 |
| 爆款财务数据自动填写 | `jst_hot_sales_finance_fill` | jst | active | `python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --dry-run` | `python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute` | ⚠️ 需确认 |
| 按摩椅订单自动备注 | `jst_massage_chair_order_remark` | jst | active | `python3 run.py 按摩椅订单自动备注 --dry-run` | `python3 run.py 按摩椅订单自动备注 --execute` | ✅ 可自动调用 |
| 聚水潭售后工单 | `jst_order_aftersales_workorder` | jst | active | `python3 run.py workflow jst_order_aftersales_workorder --dry-run --wo-type <小件|大件|足浴盆> --order-id <订单号> --category <问题分类路径> --liability <责任方>` | `python3 run.py workflow jst_order_aftersales_workorder --wo-type <小件|大件|足浴盆> --order-id <订单号> --category <问题分类路径> --result <处理结果> --liability <责任方> --execute` | ⚠️ 需确认 |
| 聚水潭完成工单 | `jst_order_complete_workorder` | jst | active | `python3 run.py workflow jst_order_complete_workorder --dry-run --order-id <订单号>` | `python3 run.py workflow jst_order_complete_workorder --order-id <订单号> --execute` | ⚠️ 需确认 |
| 聚水潭订单换货补发 | `jst_order_exchange_resend` | jst | active | `python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --sku-code 商品编码 --dry-run` | `python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode exchange --sku-code 商品编码 --execute --confirm-order-no 订单号` | ✅ 可自动调用 |
| 聚水潭发票工单 | `jst_order_invoice_workorder` | jst | active | `python3 run.py workflow jst_order_invoice_workorder --dry-run --order-id <线上订单号> --title <抬头>` | `python3 run.py workflow jst_order_invoice_workorder --order-id <线上订单号> --title <抬头> [--tax-no <税号>] [--amount <开票金额>] --execute` | ✅ 可自动调用 |
| 聚水潭刷单订单打标 | `jst_order_label` | jst | active | `python3 run.py 刷单订单插黄旗 --dry-run` | `python3 run.py workflow jst_order_label --execute` | ✅ 可自动调用 |
| 聚水潭订单物流查询 | `jst_order_logistics` | jst | active | `python3 run.py workflow jst_order_logistics --dry-run --order-id XXX` | `python3 run.py 物流查询 --order-id XXX --output 结果.json` | ✅ 可自动调用 |
| 聚水潭揽收监控 | `jst_pickup_watch` | jst | active | `python3 run.py 聚水潭揽收监控 --dry-run` | `python3 run.py 聚水潭揽收监控 --notify` | ✅ 可自动调用 |
| 更新聚水潭商品资料 | `jst_product_sync` | jst | active | `python3 run.py 更新聚水潭资料 --dry-run` | `python3 run.py 更新聚水潭资料` | ✅ 可自动调用 |
| 聚水潭退货率统计 | `jst_return_rate` | jst | active | `python3 run.py 计算退货率 --sku SUAMZKBL901,SUAMZKBL801,SUAMZKBL701 --shop suborpdd --dry-run` | `python3 run.py 计算退货率 --sku SUAMZKBL901,SUAMZKBL801,SUAMZKBL701 --shop suborpdd` | ⚠️ 需确认 |
| 聚水潭店铺利润快照 | `jst_shop_profit_snapshot` | jst | active | `python3 run.py workflow jst_shop_profit_snapshot --dry-run` | `python3 run.py workflow jst_shop_profit_snapshot` | ✅ 可自动调用 |
| 聚水潭短信验证码提交 | `jst_sms_verification_submit` | jst | active | `python3 run.py 聚水潭短信验证码提交 --code 1234 --dry-run` | `python3 run.py 聚水潭短信验证码提交 --code 1234 --execute` | ✅ 可自动调用 |
| 聚水潭商品库存分仓查询 | `jst_stock_by_warehouse` | jst | active | `python3 run.py 查商品库存 --sku SUJJPJA301 --dry-run` | `python3 run.py 查商品库存 --sku SUJJPJA301` | ⚠️ 需确认 |
| 聚水潭商品维度利润查询 | `jst_tmcs_shop_product_sales_analysis` | jst | active | `python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --date YYYY-MM-DD --product-code 商品编码 --dry-run` | `python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --date YYYY-MM-DD --product-code 商品编码 --execute` | ✅ 可自动调用 |
| 买家秀文件整理 | `organize_buyer_show` | local | active | `python3 run.py workflow organize_buyer_show --path XXX --dry-run` | `python3 run.py 买家秀文件整理 --path XXX --execute` | ⚠️ 需确认 |
| 拼多多每日趋势与降价建议 | `pdd_daily_trend_recommendation` | pdd | active | `python3 run.py 拼多多每日降价建议 --simulate-rising --dry-run` | `python3 run.py 拼多多每日降价建议 --notify` | ✅ 可自动调用 |
| 拼多多商品数据查询 | `pdd_goods_data_query` | pdd | active | `python3 run.py 拼多多商品数据查询 --goods-id 993378518512 --dry-run` | `python3 run.py 拼多多商品数据查询 --goods-id 993378518512` | ⚠️ 需确认 |
| 拼多多推广保本测算 | `pdd_promotion_breakeven` | local | active | `python3 run.py 拼多多推广保本测算 --price 111 --cost 55 --refund-rate 0.5 --dry-run` | `python3 run.py 拼多多推广保本测算 --price 111 --cost 55 --refund-rate 0.5` | ⚠️ 需确认 |
| 拼多多登录态监控 | `pdd_session_watch` | pdd | active | `python3 run.py 拼多多登录态监控 --dry-run` | `python3 run.py workflow pdd_session_watch --notify` | ✅ 可自动调用 |
| 失败任务重试队列 | `retry_queue` | local | active | `python3 run.py 查看失败任务` | `python3 run.py 查看失败任务 <id> --execute` | ✅ 可自动调用 |
| 营业额查询 | `revenue_query` | jst | active | `python3 run.py workflow revenue_query --dry-run` | `python3 run.py workflow revenue_query` | ✅ 可自动调用 |
| 猫超账单整理 | `tmall_monthly_bill` | tmcs | active | `python3 run.py 猫超账单整理 --dry-run` | `python3 run.py 猫超账单整理` | ✅ 可自动调用 |
| 天猫商品价格监控 | `tmall_price_monitor` | tmcs | active | `python3 run.py 天猫商品价格监控 --item-id 1006136614102 --dry-run` | `python3 run.py 天猫商品价格监控 --item-id 1006136614102` | ✅ 可自动调用 |
| 更新猫超商品列表 | `tmall_product_list` | tmcs | active | `python3 run.py 更新猫超商品列表 --dry-run` | `python3 run.py 更新猫超商品列表` | ✅ 可自动调用 |
| 猫超物流履约监控 | `tmcs_fulfillment_watch` | tmcs | active | `python3 run.py 猫超履约监控 --dry-run` | `python3 run.py 猫超履约监控 --notify` | ✅ 可自动调用 |
| 猫超资金表生成 | `tmcs_fund_table_generate` | tmcs | active | `python3 run.py 猫超资金表生成 --month 2026-05 --dry-run` | `python3 run.py 猫超资金表生成 --month 2026-05` | ✅ 可自动调用 |
| 猫超商品库存修改 | `tmcs_inventory_adjust` | tmcs | active | `python3 run.py 猫超库存修改 --action increase --sku-adjust 6247519890565:50 --dry-run` | `python3 run.py 猫超库存修改 --action increase --sku-adjust 6247519890565:50 --execute` | ✅ 可自动调用 |
| 猫超营销端风险预警 | `tmcs_marketing_risk_warning` | tmcs | active | `python3 run.py 猫超营销风险预警 --dry-run` | `python3 run.py 猫超营销风险预警` | ✅ 可自动调用 |
| 猫超价格竞争力查询 | `tmcs_price_competitiveness_lookup` | local | active |  |  | ✅ 可自动调用 |
| 猫超优先推广自动建计划 | `tmcs_priority_promotion_plan_create` | tmcs | active | `python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --dry-run` | `python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --execute` | ⚠️ 需确认 |
| 猫超商品编码查询 | `tmcs_product_code_lookup` | local | active |  |  | ✅ 可自动调用 |
| 猫超库存实时监测 | `tmcs_realtime_inventory_watch` | tmcs | active | `python3 run.py 猫超库存实时监测 --dry-run` | `python3 run.py 猫超库存实时监测 --output <桌面路径>` | ✅ 可自动调用 |
| 猫超商品信息同步聚水潭 | `tmcs_sync_jst_shop_goods` | multi | active | `python3 run.py 猫超商品同步聚水潭 --item-ids XXX --dry-run` | `python3 run.py 猫超商品同步聚水潭 --item-ids XXX --import-jst --import-mode cover` | ✅ 可自动调用 |
| 猫超XP工单监控 | `tmcs_xp_workorder_watch` | tmcs | active | `python3 run.py 猫超工单监控 --dry-run` | `python3 run.py 猫超工单监控` | ✅ 可自动调用 |
| 创建智多星全站推广计划 | `tmcs_zdx_fullsite_plan_create` | tmcs | active | `python3 run.py 创建智多星全站推广计划 --item-id XXX --daily-budget 100 --dry-run` | 需 --execute --confirm-plan-name XXX | ✅ 可自动调用 |

## 触发词反查（中文需求 → workflow_id）

| 触发词 | workflow_id |
|---|---|
| AI互改 | `ai_file_iterate` |
| AI迭代优化 | `ai_file_iterate` |
| ai_file_iterate | `ai_file_iterate` |
| 优化文件 | `ai_file_iterate` |
| 双AI优化 | `ai_file_iterate` |
| 打磨文件 | `ai_file_iterate` |
| 文件优化 | `ai_file_iterate` |
| 润色文件 | `ai_file_iterate` |
| AI知识库 | `ai_knowledge_base_update` |
| AI知识库同步更新 | `ai_knowledge_base_update` |
| ai_knowledge_base_update | `ai_knowledge_base_update` |
| 更新AI Knowledge Base | `ai_knowledge_base_update` |
| 更新AI知识库 | `ai_knowledge_base_update` |
| 更新知识库 | `ai_knowledge_base_update` |
| 知识库同步 | `ai_knowledge_base_update` |
| 知识库同步更新 | `ai_knowledge_base_update` |
| append_brush_orders | `append_brush_orders` |
| 刷单表格登记 | `append_brush_orders` |
| 微信刷单表格登记 | `append_brush_orders` |
| 登记刷单表格 | `append_brush_orders` |
| 获取刷单数据源 | `append_brush_orders` |
| 追加刷单登记 | `append_brush_orders` |
| buyer_show | `buyer_show` |
| 买家秀打包 | `buyer_show` |
| 买家秀自动化 | `buyer_show` |
| 生成买家秀评价 | `buyer_show` |
| 评价图分组压缩 | `buyer_show` |
| company_nas_index | `company_nas_index` |
| 公司网盘目录层级记录 | `company_nas_index` |
| 建立NAS目录索引 | `company_nas_index` |
| 扫描公司网盘目录 | `company_nas_index` |
| 搜索公司网盘文件 | `company_nas_index` |
| 更新公司网盘索引 | `company_nas_index` |
| NAS产品资料下载 | `company_nas_listing` |
| company_nas_listing | `company_nas_listing` |
| 下载产品资料并生成上架数据 | `company_nas_listing` |
| 公司网盘下载产品 | `company_nas_listing` |
| jd_kuaiche_plan_rotate | `jd_kuaiche_plan_rotate` |
| 京东快车推广轮换 | `jd_kuaiche_plan_rotate` |
| 京东快车轮换 | `jd_kuaiche_plan_rotate` |
| 京东推广计划轮换 | `jd_kuaiche_plan_rotate` |
| 京准通快车轮换 | `jd_kuaiche_plan_rotate` |
| jd_kuaiche_plan_rotate_batch | `jd_kuaiche_plan_rotate_batch` |
| 京东快车批量推广轮换 | `jd_kuaiche_plan_rotate_batch` |
| 京东快车批量轮换 | `jd_kuaiche_plan_rotate_batch` |
| 京准通快车批量轮换 | `jd_kuaiche_plan_rotate_batch` |
| jd_kuaiche_plan_rotate_watch | `jd_kuaiche_plan_rotate_watch` |
| 京东快车常驻监控 | `jd_kuaiche_plan_rotate_watch` |
| 京东快车秒级监控 | `jd_kuaiche_plan_rotate_watch` |
| 京准通快车秒级监控 | `jd_kuaiche_plan_rotate_watch` |
| jst_aftersale_auto_complete | `jst_aftersale_auto_complete` |
| 售后自动完成工单 | `jst_aftersale_auto_complete` |
| 聚水潭售后自动完成工单 | `jst_aftersale_auto_complete` |
| 退回仓库自动完成工单 | `jst_aftersale_auto_complete` |
| jst_aftersale_exchange | `jst_aftersale_exchange` |
| 创建换货售后单 | `jst_aftersale_exchange` |
| 售后换货 | `jst_aftersale_exchange` |
| 换货售后单 | `jst_aftersale_exchange` |
| 聚水潭售后换货 | `jst_aftersale_exchange` |
| 聚水潭换货售后单 | `jst_aftersale_exchange` |
| jst_aftersale_return_check | `jst_aftersale_return_check` |
| 判断退货退回仓库 | `jst_aftersale_return_check` |
| 售后退回仓库检测 | `jst_aftersale_return_check` |
| 售后退货退回仓库 | `jst_aftersale_return_check` |
| 聚水潭售后退货判定 | `jst_aftersale_return_check` |
| 退货退回仓库判定 | `jst_aftersale_return_check` |
| jst_aftersales_workorder_scan | `jst_aftersales_workorder_scan` |
| 售后工单列表 | `jst_aftersales_workorder_scan` |
| 售后工单检测 | `jst_aftersales_workorder_scan` |
| 售后工单统计 | `jst_aftersales_workorder_scan` |
| 检测售后工单 | `jst_aftersales_workorder_scan` |
| 聚水潭售后工单检测 | `jst_aftersales_workorder_scan` |
| jst_brush_reimburse_workorder | `jst_brush_reimburse_workorder` |
| 刷单报销登记 | `jst_brush_reimburse_workorder` |
| 聚水潭刷单报销工单 | `jst_brush_reimburse_workorder` |
| 运营特殊单报销打款 | `jst_brush_reimburse_workorder` |
| jst_hot_sales_finance_fill | `jst_hot_sales_finance_fill` |
| 昨日爆款财务数据填写 | `jst_hot_sales_finance_fill` |
| 爆款数据登记表填写 | `jst_hot_sales_finance_fill` |
| 爆款财务数据自动填写 | `jst_hot_sales_finance_fill` |
| 聚水潭商品利润填表 | `jst_hot_sales_finance_fill` |
| jst_massage_chair_order_remark | `jst_massage_chair_order_remark` |
| 按摩椅订单自动备注 | `jst_massage_chair_order_remark` |
| jst_order_aftersales_workorder | `jst_order_aftersales_workorder` |
| 售后工单 | `jst_order_aftersales_workorder` |
| 售后工单大件 | `jst_order_aftersales_workorder` |
| 售后工单小件 | `jst_order_aftersales_workorder` |
| 售后工单足浴盆 | `jst_order_aftersales_workorder` |
| 按摩椅售后工单 | `jst_order_aftersales_workorder` |
| 聚水潭售后工单 | `jst_order_aftersales_workorder` |
| 足浴盆售后工单 | `jst_order_aftersales_workorder` |
| jst_order_complete_workorder | `jst_order_complete_workorder` |
| 完成售后工单 | `jst_order_complete_workorder` |
| 完成工单 | `jst_order_complete_workorder` |
| 工单完成 | `jst_order_complete_workorder` |
| 聚水潭完成工单 | `jst_order_complete_workorder` |
| jst_order_exchange_resend | `jst_order_exchange_resend` |
| 聚水潭换货 | `jst_order_exchange_resend` |
| 聚水潭补发 | `jst_order_exchange_resend` |
| 聚水潭订单换货补发 | `jst_order_exchange_resend` |
| 订单换货 | `jst_order_exchange_resend` |
| 订单补发 | `jst_order_exchange_resend` |
| jst_order_invoice_workorder | `jst_order_invoice_workorder` |
| jst个人发票工单 | `jst_order_invoice_workorder` |
| jst发票工单 | `jst_order_invoice_workorder` |
| 个人发票 | `jst_order_invoice_workorder` |
| 个人发票工单 | `jst_order_invoice_workorder` |
| 发票工单 | `jst_order_invoice_workorder` |
| 聚水潭个人发票工单 | `jst_order_invoice_workorder` |
| 聚水潭发票工单 | `jst_order_invoice_workorder` |
| jst_order_label | `jst_order_label` |
| 刷单订单插黄旗 | `jst_order_label` |
| jst_order_logistics | `jst_order_logistics` |
| 查询物流 | `jst_order_logistics` |
| 物流查询 | `jst_order_logistics` |
| 物流轨迹查询 | `jst_order_logistics` |
| 聚水潭物流查询 | `jst_order_logistics` |
| 订单物流查询 | `jst_order_logistics` |
| jst_pickup_watch | `jst_pickup_watch` |
| 聚水潭揽收监控 | `jst_pickup_watch` |
| 聚水潭订单揽收监控 | `jst_pickup_watch` |
| 订单揽收异常提醒 | `jst_pickup_watch` |
| jst_product_sync | `jst_product_sync` |
| 更新聚水潭资料 | `jst_product_sync` |
| jst_return_rate | `jst_return_rate` |
| 商品退货率 | `jst_return_rate` |
| 查退货率 | `jst_return_rate` |
| 聚水潭退货率 | `jst_return_rate` |
| 计算退货率 | `jst_return_rate` |
| 退货率统计 | `jst_return_rate` |
| jst_shop_profit_snapshot | `jst_shop_profit_snapshot` |
| 利润快照 | `jst_shop_profit_snapshot` |
| 店铺利润 | `jst_shop_profit_snapshot` |
| 店铺利润快照 | `jst_shop_profit_snapshot` |
| 日利润飞书 | `jst_shop_profit_snapshot` |
| 月利润 | `jst_shop_profit_snapshot` |
| 月度营业额 | `jst_shop_profit_snapshot` |
| 月度财务 | `jst_shop_profit_snapshot` |
| 月营业额 | `jst_shop_profit_snapshot` |
| 本月利润 | `jst_shop_profit_snapshot` |
| 本月店铺营业额 | `jst_shop_profit_snapshot` |
| 本月营业额 | `jst_shop_profit_snapshot` |
| 本月营销费用 | `jst_shop_profit_snapshot` |
| 本月财务 | `jst_shop_profit_snapshot` |
| 本月财务费用 | `jst_shop_profit_snapshot` |
| 猫超日利润 | `jst_shop_profit_snapshot` |
| 猫超月利润 | `jst_shop_profit_snapshot` |
| 聚水潭店铺利润快照 | `jst_shop_profit_snapshot` |
| JST短信验证 | `jst_sms_verification_submit` |
| JST验证码提交 | `jst_sms_verification_submit` |
| jst_sms_verification_submit | `jst_sms_verification_submit` |
| 聚水潭短信验证 | `jst_sms_verification_submit` |
| 聚水潭短信验证码提交 | `jst_sms_verification_submit` |
| 聚水潭验证码提交 | `jst_sms_verification_submit` |
| jst_stock_by_warehouse | `jst_stock_by_warehouse` |
| 商品分仓库存 | `jst_stock_by_warehouse` |
| 商品库存分仓 | `jst_stock_by_warehouse` |
| 商品库存查询 | `jst_stock_by_warehouse` |
| 查商品库存 | `jst_stock_by_warehouse` |
| 查库存分仓 | `jst_stock_by_warehouse` |
| 查询商品库存 | `jst_stock_by_warehouse` |
| 查询商品库存情况 | `jst_stock_by_warehouse` |
| jst_tmcs_shop_product_sales_analysis | `jst_tmcs_shop_product_sales_analysis` |
| 猫超商品销售情况分析 | `jst_tmcs_shop_product_sales_analysis` |
| 猫超店铺商品利润导出 | `jst_tmcs_shop_product_sales_analysis` |
| 猫超店铺商品销售分析 | `jst_tmcs_shop_product_sales_analysis` |
| 聚水潭商品利润分析 | `jst_tmcs_shop_product_sales_analysis` |
| 聚水潭商品利润导出 | `jst_tmcs_shop_product_sales_analysis` |
| 聚水潭商品利润查询 | `jst_tmcs_shop_product_sales_analysis` |
| 聚水潭商品销售分析 | `jst_tmcs_shop_product_sales_analysis` |
| organize_buyer_show | `organize_buyer_show` |
| 买家秀整理 | `organize_buyer_show` |
| 买家秀文件整理 | `organize_buyer_show` |
| 整理买家秀 | `organize_buyer_show` |
| 整理买家秀文件 | `organize_buyer_show` |
| pdd_daily_trend_recommendation | `pdd_daily_trend_recommendation` |
| 拼多多推广日报 | `pdd_daily_trend_recommendation` |
| 拼多多推广趋势建议 | `pdd_daily_trend_recommendation` |
| 拼多多每日调价建议 | `pdd_daily_trend_recommendation` |
| 拼多多每日趋势 | `pdd_daily_trend_recommendation` |
| 拼多多每日降价建议 | `pdd_daily_trend_recommendation` |
| pdd_goods_data_query | `pdd_goods_data_query` |
| 拼多多商品ID查询 | `pdd_goods_data_query` |
| 拼多多商品数据 | `pdd_goods_data_query` |
| 拼多多商品数据查询 | `pdd_goods_data_query` |
| 拼多多商品经营数据 | `pdd_goods_data_query` |
| 拼多多查商品数据 | `pdd_goods_data_query` |
| pdd_promotion_breakeven | `pdd_promotion_breakeven` |
| 拼多多保本测算 | `pdd_promotion_breakeven` |
| 拼多多推广保本测算 | `pdd_promotion_breakeven` |
| 推广保本测算 | `pdd_promotion_breakeven` |
| pdd_session_watch | `pdd_session_watch` |
| 拼多多会话监控 | `pdd_session_watch` |
| 拼多多登录态检查 | `pdd_session_watch` |
| 拼多多登录态监控 | `pdd_session_watch` |
| 拼多多登录监控 | `pdd_session_watch` |
| retry_queue | `retry_queue` |
| 查看失败任务 | `retry_queue` |
| 查看重试队列 | `retry_queue` |
| 重放失败任务 | `retry_queue` |
| 重试失败任务 | `retry_queue` |
| revenue_query | `revenue_query` |
| 今日营业额 | `revenue_query` |
| 今日营业额查询 | `revenue_query` |
| 天猫超市今日营业额 | `revenue_query` |
| 天猫超市营业额 | `revenue_query` |
| 猫超今日营业额 | `revenue_query` |
| 猫超今日销售额 | `revenue_query` |
| 猫超营业额 | `revenue_query` |
| 营业额查询 | `revenue_query` |
| tmall_monthly_bill | `tmall_monthly_bill` |
| 猫超账单整理 | `tmall_monthly_bill` |
| tmall_price_monitor | `tmall_price_monitor` |
| 商品控价监控 | `tmall_price_monitor` |
| 天猫价格监控 | `tmall_price_monitor` |
| 天猫商品价格监控 | `tmall_price_monitor` |
| 天猫控价监控 | `tmall_price_monitor` |
| tmall_product_list | `tmall_product_list` |
| 更新猫超商品列表 | `tmall_product_list` |
| tmcs_fulfillment_watch | `tmcs_fulfillment_watch` |
| 商家仓履约监控 | `tmcs_fulfillment_watch` |
| 天猫超市履约监控 | `tmcs_fulfillment_watch` |
| 猫超商家仓履约 | `tmcs_fulfillment_watch` |
| 猫超履约监控 | `tmcs_fulfillment_watch` |
| 猫超物流履约 | `tmcs_fulfillment_watch` |
| tmcs_fund_table_generate | `tmcs_fund_table_generate` |
| 天猫超市资金表生成 | `tmcs_fund_table_generate` |
| 猫超公司资金表生成 | `tmcs_fund_table_generate` |
| 猫超资金表生成 | `tmcs_fund_table_generate` |
| 生成猫超资金表 | `tmcs_fund_table_generate` |
| tmcs_inventory_adjust | `tmcs_inventory_adjust` |
| 天猫超市库存修改 | `tmcs_inventory_adjust` |
| 天猫超市库存调整 | `tmcs_inventory_adjust` |
| 猫超商品库存调整 | `tmcs_inventory_adjust` |
| 猫超库存修改 | `tmcs_inventory_adjust` |
| 猫超库存调整 | `tmcs_inventory_adjust` |
| tmcs_marketing_risk_warning | `tmcs_marketing_risk_warning` |
| 天猫超市营销风险预警 | `tmcs_marketing_risk_warning` |
| 猫超营销风险预警 | `tmcs_marketing_risk_warning` |
| 猫超风险预警 | `tmcs_marketing_risk_warning` |
| 营销端风险预警 | `tmcs_marketing_risk_warning` |
| 风险预警数值 | `tmcs_marketing_risk_warning` |
| tmcs_priority_promotion_plan_create | `tmcs_priority_promotion_plan_create` |
| 优先推广商品建计划 | `tmcs_priority_promotion_plan_create` |
| 猫超优先推广自动建计划 | `tmcs_priority_promotion_plan_create` |
| 猫超推广清单自动建计划 | `tmcs_priority_promotion_plan_create` |
| 猫超智多星批量建计划 | `tmcs_priority_promotion_plan_create` |
| tmcs_realtime_inventory_watch | `tmcs_realtime_inventory_watch` |
| 库存实时监测 | `tmcs_realtime_inventory_watch` |
| 猫超可售库存预警 | `tmcs_realtime_inventory_watch` |
| 猫超库存实时监测 | `tmcs_realtime_inventory_watch` |
| 猫超库存风险监测 | `tmcs_realtime_inventory_watch` |
| 聚水潭猫超库存对比 | `tmcs_realtime_inventory_watch` |
| tmcs_sync_jst_shop_goods | `tmcs_sync_jst_shop_goods` |
| 平台商品ID同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 推广商品同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 猫超商品信息同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 猫超商品同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 猫超开推广商品同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 猫超推广商品信息同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 猫超推广商品同步聚水潭 | `tmcs_sync_jst_shop_goods` |
| 聚水潭商品信息同步猫超 | `tmcs_sync_jst_shop_goods` |
| XP工单监控 | `tmcs_xp_workorder_watch` |
| tmcs_xp_workorder_watch | `tmcs_xp_workorder_watch` |
| 猫超XP工单数量 | `tmcs_xp_workorder_watch` |
| 猫超工单数量 | `tmcs_xp_workorder_watch` |
| 猫超工单监控 | `tmcs_xp_workorder_watch` |
| tmcs_zdx_fullsite_plan_create | `tmcs_zdx_fullsite_plan_create` |
| 创建智多星全站推广计划 | `tmcs_zdx_fullsite_plan_create` |
| 创建货品全站推 | `tmcs_zdx_fullsite_plan_create` |
| 智多星全站推广 | `tmcs_zdx_fullsite_plan_create` |
| 货品全站推创建计划 | `tmcs_zdx_fullsite_plan_create` |

<!-- AUTO-GENERATED:END -->
