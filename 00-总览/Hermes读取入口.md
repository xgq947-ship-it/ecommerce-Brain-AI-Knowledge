---
type: hermes-entry
updated: 2026-06-02
source: auto-generated
---

# Hermes 读取入口

> 本文件是 Hermes / Claude / GPT / Codex 执行任务前的**导航文件**。
> 每次执行任务时，优先读取本文件确定阅读顺序和决策路径。

<!-- AUTO-GENERATED:START -->

## 优先读取顺序

1. **本文件** `00-总览/Hermes读取入口.md` — 确定读取路径
2. `00-总览/Workflow命令映射表.md` — 快速查找任务是否已有 workflow
3. `00-总览/系统能力地图.md` — 了解整体能力边界
4. `01-工作流/<workflow_id>.md` — 具体 workflow 执行细节

## 任务决策树

```
收到中文需求
    │
    ▼
查 Workflow命令映射表.md
    │
    ├─ 已有 workflow？
    │       ├─ YES → 读取 01-工作流/<id>.md → 按触发方式执行
    │       │        先 dry-run，确认后再真实运行
    │       └─ NO  → 进入 03-SOP/新增自动化工作流SOP.md
    │
    ├─ 需求涉及猫超？→ 先读 02-平台能力/tmcs猫超.md
    ├─ 需求涉及聚水潭？→ 先读 02-平台能力/jst聚水潭.md
    ├─ 需求涉及 Excel/主数据？→ 先读 02-平台能力/本地Excel与主数据.md
    ├─ 需求涉及浏览器/Session？→ 先读 02-平台能力/浏览器与SessionHub.md
    └─ 需求涉及定时任务？→ 先读 07-提示词/Hermes任务分发提示词.md
```

## 执行前必知规则

### 必须先 dry-run

任何涉及以下操作的任务，**必须先用 `--dry-run` 预览，用户确认后才能执行**：

| 操作类型 | 原因 |
|---|---|
| 写入聚水潭平台（打标/备注/工单/导入） | 不可逆，污染 ERP 数据 |
| 写入猫超平台（推广计划） | 产生实际费用 |
| 修改本地主数据 Excel | 破坏生产文件 |
| 发送微信/企业微信通知 | 骚扰用户 |

以下操作 **可以直接运行（无需用户二次确认）**：

| 操作 | 说明 |
|---|---|
| 任何 `--dry-run` 命令 | 只读，无副作用 |
| `tmcs_fulfillment_watch` 监控 | 只读平台数据，无写操作 |
| `tmcs_xp_workorder_watch` 监控 | 只读平台数据，无写操作 |
| `jst_pickup_watch --dry-run` | 使用模拟数据 |
| `tmcs_sku_roi` ROI 计算 | 只读 Excel，无写操作 |
| `retry_queue`（不带 --execute） | 只查看队列 |

### AUTH_REQUIRED 处理

遇到 `AUTH_REQUIRED` 错误时：

```bash
# 1. 检查浏览器状态
ops --json browser check --port 9222

# 2. 确保猫超登录
ops --json tmcs auth ensure

# 3. 确保聚水潭登录
ops --json jst auth ensure
```

如果上述命令触发交互登录，需要用户手动在 9222 浏览器中登录一次。

### 任务不确定时

**先生成需求确认，不要直接开发！**

确认模板：
```
我理解你想要：[需求描述]
拟采用的方案：[workflow_id 或 新建 workflow]
执行命令：[python3 run.py ...]
涉及平台写操作：[是/否]
是否继续？
```

## 中文需求 → workflow 快速映射

| 需求关键词 | 对应 workflow | 参考文件 |
|---|---|---|
| 月账单、账单整理、HDB | `tmall_monthly_bill` | `01-工作流/tmall_monthly_bill.md` |
| 猫超商品列表、更新商品 | `tmall_product_list` | `01-工作流/tmall_product_list.md` |
| 聚水潭商品资料、更新资料 | `jst_product_sync` | `01-工作流/jst_product_sync.md` |
| 刷单登记、表格登记 | `append_brush_orders` | `01-工作流/append_brush_orders.md` |
| 打标、黄旗、刷单插旗 | `jst_order_label` | `01-工作流/jst_order_label.md` |
| 报销、刷单报销 | `jst_brush_reimburse_workorder` | `01-工作流/jst_brush_reimburse_workorder.md` |
| 发票工单 | `jst_order_invoice_workorder` | `01-工作流/jst_order_invoice_workorder.md` |
| 揽收监控、快递揽收 | `jst_pickup_watch` | `01-工作流/jst_pickup_watch.md` |
| 履约监控、物流履约 | `tmcs_fulfillment_watch` | `01-工作流/tmcs_fulfillment_watch.md` |
| XP 工单、工单监控 | `tmcs_xp_workorder_watch` | `01-工作流/tmcs_xp_workorder_watch.md` |
| ROI、利润率测算 | `tmcs_sku_roi` | `01-工作流/tmcs_sku_roi.md` |
| 商品同步聚水潭、库存同步 | `tmcs_sync_jst_shop_goods` | `01-工作流/tmcs_sync_jst_shop_goods.md` |
| 智多星、全站推广、推广计划 | `tmcs_zdx_fullsite_plan_create` | `01-工作流/tmcs_zdx_fullsite_plan_create.md` |
| 按摩椅订单备注 | `jst_massage_chair_order_remark` | `01-工作流/jst_massage_chair_order_remark.md` |
| 买家秀、评价图打包 | `buyer_show` | `01-工作流/buyer_show.md` |
| 公司网盘、NAS 下载 | `company_nas_listing` | `01-工作流/company_nas_listing.md` |
| 网盘索引、扫描网盘 | `company_nas_index` | `01-工作流/company_nas_index.md` |
| 失败任务、重试、重放 | `retry_queue` | `01-工作流/retry_queue.md` |

## 新增功能决策

### 已有平台能力，需要新 workflow

→ 参考 `03-SOP/新增自动化工作流SOP.md`，在 `workflows/` 新建目录

### 需要新的平台接入（猫超/聚水潭新页面）

→ 参考 `03-SOP/新增平台能力SOP.md`，先在 `Ops-Cli` 封装命令

### 遇到不熟悉的代码模式

→ 参考 `04-项目文档/架构分层说明.md` 理解分层规则

### 需要执行危险操作

→ 参考 `04-项目文档/干跑规范.md`，确认 dry-run 行为

## 知识库维护

```bash
# 同步（更新 AUTO-GENERATED 内容）
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺
python scripts/sync_ai_knowledge_base.py

# 校验（检查完整性）
python scripts/validate_ai_knowledge_base.py
```

<!-- AUTO-GENERATED:END -->
