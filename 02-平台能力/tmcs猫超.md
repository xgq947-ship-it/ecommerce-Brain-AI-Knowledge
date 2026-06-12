---
type: platform
status: active
platform: tmcs
updated: 2026-06-03
source: ai-updated
---

# TMCS — 天猫超市平台能力

<!-- AUTO-GENERATED:START -->

## 定位

`Ops-Cli/src/ops_cli/platforms/tmcs/` 封装全部猫超平台操作。
业务层通过 `ops --json tmcs ...` 调用，不直接请求平台。

## 执行方式

- SessionHub 9222 专用浏览器（稳定执行、长期 scene 沉淀）
- Playwright + CDP（页面操作与数据读取）
- 部分命令为 DOM 文本直接提取（无需 scene 学习）

## 全量命令列表

### 鉴权

| 命令 | 说明 |
|---|---|
| `ops --json tmcs auth check` | 检查当前 session 状态 |
| `ops --json tmcs auth ensure` | 确保登录态有效（可触发交互恢复） |
| `ops --json tmcs auth capture` | 手动捕获 session |

### 商品

| 命令 | 说明 |
|---|---|
| `ops --json tmcs product list` | 列出商品 |
| `ops --json tmcs product sync` | 导出商品列表并同步主表 |
| `ops --json tmcs product sync --dry-run` | 只预览，不写主表 |
| `ops --json tmcs product sync --use-local-only` | 跳过下载，用本地文件 |
| `ops --json tmcs product sync --force-refresh` | 强制刷新 |
| `ops --json tmcs product learn` | 学习商品列表 scene |

### 库存

| 命令 | 说明 |
|---|---|
| `ops --json tmcs inventory export` | 导出库存 |
| `ops --json tmcs inventory learn` | 学习库存 scene |
| `ops --json tmcs inventory adjust` | 库存调整 |
| `ops --json tmcs stock query --item-ids ... --warehouse-code ... --output json` | 一盘货库存查询 |

> 库存登录态**纯 9222 沉淀**：`inventory` / `stock query` 走原生 CDP 抓包路径，scene 与 cookie 只在 9222 专用浏览器内沉淀，并**按域名过滤 cookie**，避免跨域 cookie 串入导致登录态误判。失效时单独做登录检测，必要时切 9222 前台等待手动登录。

### 账单

| 命令 | 说明 |
|---|---|
| `ops --json tmcs bill download --last-month` | 下载上月 HDB 账单 |
| `ops --json tmcs bill download --download-statement-list --last-month` | 同时下载对账单列表 |
| `ops --json tmcs bill learn` | 学习账单 scene |

账单 scene 依赖：
- `statement_bill_list_for_supplier`（HDB 列表查询）
- `statement_bill_dynamic_list`（触发对账单列表导出）
- `download_file_query`（查询下载中心文件）

### 推广账单

| 命令 | 说明 |
|---|---|
| `ops --json tmcs promotion-bill download --last-month` | 下载上月推广账单（智多星+万象台） |
| `ops --json tmcs promotion-bill download --source zdx --last-month` | 仅下载智多星（`.xlsx` 完整资金流水） |
| `ops --json tmcs promotion-bill download --source wxt --last-month` | 仅下载万象台（`.csv`） |
| `ops --json tmcs promotion-bill learn --source all` | 学习推广账单 scene |

### XP 工单

| 命令 | 说明 |
|---|---|
| `ops --json tmcs xp-workorder count` | 读取首页 DOM 中 `XP工单处理 紧急(n)` |
| `ops --json tmcs xp-workorder count --threshold 4` | 指定阈值 |
| `ops --json tmcs xp-workorder count --dry-run` | 返回 simulated=true |

实现方式：直接提取首页可见文本，不依赖接口，不需要 scene 学习。

### 物流履约

| 命令 | 说明 |
|---|---|
| `ops --json tmcs fulfillment overview` | 读取「日常考核 / 数据概览」（已真实跑通） |
| `ops --json tmcs fulfillment learn` | 返回口径说明（不需要 scene 学习） |

读取路径：猫超首页 → 商仓履约（天机）→ 物流履约 → 日常考核 → 数据概览

返回指标：
- `pickup_24h_rate`（24H 支揽率，≥95%）
- `pickup_48h_rate`（48H 支揽率，=100%）
- `door_delivery_rate`（送货上门率，≥75%）
- `next_day_delivery_rate`（隔日达率，≥55%）
- `four_cp_rate`（4CP 占比，观测）
- `four_cp_rate_ex_remote`（4CP 占比_剔偏远，观测）
- `delivery_promise_rate`（表达签准率，≥92%，可能为 null）
- `avg_pay_to_sign_hours`（支签时长，只记录，可能为 null）
- `exception_feedback_required`（履约异常单，>0 需反馈）
- `weekly_warning_level`（周预警等级 A/B/C）

### 资金表数据读取

| 命令 | 说明 |
|---|---|
| `ops --json tmcs fund receivable-bill sum --month 2026-05 --screenshot-dir <dir>` | 读取页面展示的「商家开票含税总额」并求和，保存对账单/查询页截图 |
| `ops --json tmcs fund promotion-balance sum --screenshot-dir <dir>` | 读取聚宝盆余额、智多星余额、万相台余额并求和，保存推广平台页截图 |

实现方式：9222 + Playwright 读取页面渲染文本和全屏截图，不使用接口请求或抓包。dry-run 返回 simulated 数据和占位截图。

### 智多星推广

| 命令 | 说明 |
|---|---|
| `ops --json tmcs zdx fullsite-plan create --item-id ... --daily-budget ... --execute` | 创建货品全站推广计划 |

## SessionHub 恢复机制

当 scene 失效时：
1. 自动拉起 9222 专用浏览器
2. 等待手动登录一次
3. 登录后按 scene 配置刷新/点击固定按钮
4. 捕获新 scene 后只重试原命令一次

- `--dry-run` 和 `auth check` 不触发恢复
- 无 TTY 时，若 `OPS_UNATTENDED_LOGIN_RECOVERY` 开启仍可从 9222 自愈，否则返回 `AUTH_REQUIRED`（详见「浏览器与 SessionHub」）
- `--interactive-login` / `--no-interactive-login` 可显式覆盖

## 输出标准

```json
{
  "success": true,
  "platform": "tmcs",
  "command": "product sync",
  "data": {
    "capability_id": "tmcs.product.sync",
    "artifacts": [],
    "context_path": "runtime/context/...",
    "session_recovery": { "required": false }
  }
}
```

## 关键配置

```env
TMCS_PRODUCT_IMPORT_PATH=/Users/dasheng/Downloads/猫超商品列表导出.xlsx
TMCS_PRODUCT_LATEST_PATH=/Users/dasheng/Desktop/电商Brain/02-运营店铺/主数据/猫超商品列表导出 (最新）.xlsx
TMCS_BILL_DOWNLOAD_DIR=/Users/dasheng/Downloads
```

<!-- AUTO-GENERATED:END -->
