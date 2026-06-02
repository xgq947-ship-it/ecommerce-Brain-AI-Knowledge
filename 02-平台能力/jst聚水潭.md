---
type: platform-capability
status: active
platform: jst
updated: 2026-06-02
source: auto-generated
---

# JST — 聚水潭平台能力

<!-- AUTO-GENERATED:START -->

## 定位

`Ops-Cli/src/ops_cli/platforms/jst/` 封装全部聚水潭平台操作。
业务层通过 `ops --json jst ...` 调用，不直接请求平台 API。

## 执行方式

- SessionHub 9222（长期 session 沉淀）
- API 直调（部分命令通过已捕获 token 直接请求聚水潭 API）
- Playwright（店铺商品导入等 UI 操作）

## 全量命令列表

### 鉴权

| 命令 | 说明 |
|---|---|
| `ops --json jst auth check` | 检查当前 session 状态 |
| `ops --json jst auth ensure` | 确保登录态有效 |
| `ops --json jst auth capture` | 手动捕获 session |

### 商品

| 命令 | 说明 |
|---|---|
| `ops --json jst product sync` | 导出商品资料并同步主表 |
| `ops --json jst product sync --dry-run` | 只预览 |
| `ops --json jst product sync --use-local-only` | 用本地现有文件 |
| `ops --json jst product sync --keep-brands 奥克斯 苏泊尔` | 按品牌过滤 |
| `ops --json jst product learn` | 学习商品资料导出 scene |

### 订单打标

| 命令 | 说明 |
|---|---|
| `ops --json jst order label --input /path/to/orders.json` | 预览打标（无 `--execute`，只读） |
| `ops --json jst order label --input /path/to/orders.json --execute` | 真实打标（插黄旗） |
| `ops --json jst order label --input /path/to/orders.json --limit 10` | 限制数量 |

### 订单备注

| 命令 | 说明 |
|---|---|
| `ops --json jst order remark --order-id 123456 --remark-text "备注" --execute` | 写卖家备注 |

### 订单物流

| 命令 | 说明 |
|---|---|
| `ops --json jst order logistics --outer-order-id TB001` | 查单笔物流 |
| `ops --json jst order logistics --outer-order-id TB001 --outer-order-id TB002` | 批量查询 |
| `ops --json jst order logistics --input /path/to/orders.txt --limit 10` | 文件输入 |
| `ops --json jst order logistics learn` | 学习物流查询 scene |

### 揽收监控

| 命令 | 说明 |
|---|---|
| `ops --json jst order pickup-watch --hours 48` | 真实拉取近 48 小时订单与轨迹 |
| `ops --json jst order pickup-watch --hours 48 --dry-run` | 用离线模拟数据 |

输出：统一 JSON，含已揽收/各风险时长/猫超付款偏移/17:30后订单等各类样本。

### 订单统计与利润

| 命令 | 说明 |
|---|---|
| `ops --json jst order stats` | 订单统计 |
| `ops --json jst profit yesterday` | 昨日利润 |
| `ops --json jst profit month` | 本月利润 |
| `ops --json jst profit learn` | 学习利润查询 scene |

### 发票工单

| 命令 | 说明 |
|---|---|
| `ops --json jst order invoice` | 提交发票工单（需参数） |
| `ops --json jst order invoice learn` | 学习发票工单 scene |

### 订单报销

| 命令 | 说明 |
|---|---|
| `ops --json jst order reimburse --outer-order-id ... --principal-total ... --payout-total ... --product-code ... --workbook-file ... --execute` | 提交报销工单 |

### 店铺商品导入

| 命令 | 说明 |
|---|---|
| `ops --json jst shop-goods import --file ... --shop-name "（猫超）启明工贸有限公司" --mode cover --output json` | 导入店铺商品 |
| `ops --json jst browser learn --scene shop-goods-import` | 学习导入 scene |

### 订单查询

| 命令 | 说明 |
|---|---|
| `ops --json jst order query` | 查询订单（按摩椅 workflow 使用） |

## SessionHub 恢复机制

与 TMCS 相同：scene 失效时自动拉起 9222，等待手动登录后自动恢复。

## 输出标准

```json
{
  "success": true,
  "platform": "jst",
  "command": "product sync",
  "data": {
    "capability_id": "jst.product.sync",
    "artifacts": [],
    "context_path": "runtime/context/...",
    "session_recovery": { "required": false }
  }
}
```

## 关键配置

```env
JST_ORDER_STATS_STORE=（猫超）福安市启明工贸有限公司（肖国清）
JST_PRODUCT_SOURCE_PATH=/Users/dasheng/Desktop/电商Brain/02-运营店铺/主数据/聚水潭商品资料（最新）.xlsx
JST_PRODUCT_KEEP_BRANDS=奥克斯,苏泊尔
```

## 错误码

| 错误码 | 说明 |
|---|---|
| `AUTH_REQUIRED` | 登录态失效（无 TTY 时返回） |
| `FULFILLMENT_OVERVIEW_NOT_FOUND` | 页面结构变化或未登录 |
| `retryable: true` | 可重试错误，放入 retry_queue |

<!-- AUTO-GENERATED:END -->
