---
type: platform
status: active
updated: 2026-09-29
source: ai-updated
platform: jst
---

# JST — 聚水潭平台能力

<!-- AUTO-GENERATED:START -->

## 定位

`Ops-Cli/src/ops_cli/platforms/jst/` 封装全部聚水潭平台操作。业务层通过 `ops --json jst ...` 调用，不直接请求平台 API。

## 执行方式

- SessionHub 9222（长期 session 沉淀）
- HTTP 直调（商品利润等能力复用有效 SessionHub Cookie 请求真实接口）
- Playwright（店铺商品导入，以及接口漂移时显式 learn）

## 店铺注册表（多店铺）

店铺身份的单一数据源在 `Ops-Cli/src/ops_cli/platforms/jst/shops.py`，每个店铺一条记录绑定 `key / shop_id / shop_name`。各命令通过 `--shop <key>` 选择店铺；不传 `--shop` 走默认店铺，行为与历史一致。

| key | shop_id | 店铺名 | 默认 |
|---|---|---|---|
| `qiming` | 12633507 | （猫超）福安市启明工贸有限公司（肖国清） | 是 |
| `subor` | 14696833 | 苏泊尔迎众专卖店（曹林辉） | |
| `aux` | 11574492 | 奥克斯索隆专卖店（肖国清） | |
| `worui` | 21705173 | （拼多多）沃瑞健康按摩器专营店（国清） | |
| `auxpdd` | 11497058 | （拼多多）奥克斯AUX按摩椅旗舰店（刘杰） | |
| `yingzhongpdd` | 12785838 | （拼多多）迎众电器专营店（公司） | |
| `suborpdd` | 14729737 | （拼多多）苏泊尔按摩器材旗舰店（刘杰） | |
| `suborchairpdd` | 18811758 | （拼多多）苏泊尔按摩椅旗舰店（刘杰） | |

- `--shop` 取值支持 key / shop_id / 店铺名三种写法；传错给出可选清单报错。
- 扩展新店铺：在 `shops.py` 的 `_BUILTIN_SHOPS` 增行，或配 `.env` 的 `JST_SHOPS`（JSON 数组），无需改命令代码。
- 已接入 `--shop` 的命令：`order stats`、`profit yesterday`、`profit month`、`report product-profit export/learn`、`order reimburse`、`shop-goods import`。
- 历史散落硬编码（`reimburse.SHOP_ID`、`report.DEFAULT_SHOP_NAME`、`stats` 的店铺过滤 ID）已统一由注册表派生。
- 订单统计接口按 `shop_id` 过滤（店铺名只进响应元数据），`--shop` 会同步覆盖查询用的 `shop_id`。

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

### 订单异常转正常

| 命令 | 说明 |
|---|---|
| `ops --json jst order normalize --order-id 123456` | 预览（无 `--execute`，只按订单号解析唯一 o_id，不写） |
| `ops --json jst order normalize --order-id 123456 --execute` | 转正常单（聚水潭「转正常单」/ UnQuestions，清除异常标记；只清异常、不改金额/收货等） |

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
| `ops --json jst order stats` | 订单统计（默认店铺） |
| `ops --json jst order stats --shop subor --date today` | 指定店铺当日订单统计/营业额 |
| `ops --json jst profit yesterday` | 昨日利润（默认简版契约） |
| `ops --json jst profit yesterday --detail` | 昨日利润完整明细，返回 `metrics`、`summary_data_keys`、`raw_data`、`raw_response` |
| `ops --json jst profit yesterday --shop aux --detail` | 指定店铺昨日利润完整明细 |
| `ops --json jst profit month --month 2026-06 --shop qiming --detail` | 指定店铺月度利润完整明细 |
| `ops --json jst profit learn` | 学习利润查询 scene |

营业额口径：`order stats` 的「已付款金额」，剔除「代付款/已取消」状态和黄色旗帜订单。

利润口径：默认不带 `--detail` 时保持旧 JSON 契约；需要全部字段时显式带 `--detail`。长期自动化不要直接调用 `ops jst profit ...`，统一走 `jst_shop_profit_snapshot` workflow。

### 商品维度利润报表

| 命令 | 说明 |
|---|---|
| `ops --json jst report product-profit export --shop worui --date 2026-08-21 --product-code SUAMKZKBK401 --dry-run` | 单日预览，不请求、不导出 |
| `ops --json jst report product-profit export --shop worui --date 2026-08-21 --product-code SUAMKZKBK401 --execute` | 单日真实 HTTP 查询、创建导出任务并下载 CSV |
| `ops --json jst report product-profit export --shop worui --week 2026-W34 --product-code SUAMKZKBK401 --execute` | ISO 周（周一至周日） |
| `ops --json jst report product-profit export --shop worui --month 2026-08 --product-code SUAMKZKBK401 --execute` | 自然月 |
| `ops --json jst report product-profit learn --force` | 显式浏览器学习查询/导出模板；正式 export 不操作页面 |

固定口径：绩效模式、订单发货时间、以进仓时间统计、费用方案「通用」、任意商品编码「包含」、按店铺款式编码聚合，导出「末级利润表项目」。`--product-code` 可重复；时间还支持 `--start-date/--end-date` 自定义闭区间。正式执行依次请求查询接口、导出接口和返回的下载 URL，统一返回 `transport=http`、`source=http_api`。

### 发票工单

| 命令 | 说明 |
|---|---|
| `ops --json jst order invoice` | 提交发票工单（需参数） |
| `ops --json jst order invoice learn` | 学习发票工单 scene |

### 订单报销

| 命令 | 说明 |
|---|---|
| `ops --json jst order reimburse --outer-order-id ... --principal-total ... --payout-total ... --product-code ... --workbook-file ... --execute` | 提交报销工单（默认店铺） |
| `ops --json jst order reimburse ... --shop aux --execute` | 指定店铺提交报销工单 |

### 店铺商品导入

| 命令 | 说明 |
|---|---|
| `ops --json jst shop-goods import --file ... --shop-name "（猫超）启明工贸有限公司" --mode cover --output json` | 导入店铺商品（`--shop <key>` 可替代 `--shop-name`） |
| `ops --json jst browser learn --scene shop-goods-import` | 学习导入 scene |

### 订单查询

| 命令 | 说明 |
|---|---|
| `ops --json jst order query` | 查询订单（按摩椅 workflow 使用） |

### 订单换货 / 补发

| 命令 | 说明 |
|---|---|
| `ops --json jst order exchange-resend preview --order-no 订单号 --mode resend --dry-run` | 解析订单、判断补发资格，输出 `final_payload`，不提交 |
| `ops --json jst order exchange-resend preview --order-no 订单号 --mode exchange --dry-run` | 解析订单、判断换货资格，输出 `final_payload`，不提交 |
| `ops --json jst order exchange-resend learn --order-no 订单号 --mode resend --dry-run` | 学习补发页面路径，不提交 |
| `ops --json jst order exchange-resend learn --order-no 订单号 --mode exchange --dry-run` | 真实进入换货创建链路并生成草稿行预览，不保存换货单 |
| `ops --json jst order exchange-resend submit --order-no 订单号 --mode resend --execute --confirm-order-no 订单号` | 真实补发提交，必须二次确认订单号 |

当前 confirmed 模板支持 `resend` 补发原订单商品。未传商品编码时，平台层默认从订单明细取原商品编码。`exchange` 已能学习真实换货创建链路并生成退货行 / 换货行草稿预览；没有 confirmed exchange 模板时，submit 会停在 `pending_confirmation`，不会创建换货单。聚水潭返回二次确认提示时不会默认强制重复创建。

### 售后换货单（发货后换货）

与上面的「订单换货 / 补发」不同：这里在订单上**创建换货售后单**（退货行 + 换货行），默认「创建并确认售后单」后聚水潭派生换货新订单。v1 只换同款，纯 HTTP。

| 命令 | 说明 |
|---|---|
| `ops --json jst aftersale exchange preview --order-no 订单号` | 定位订单、列出已有售后单、生成换货明细与提交预览，不创建 |
| `ops --json jst aftersale exchange submit --order-no 订单号 --execute --confirm-order-no 订单号` | 真实创建换货售后单（不可逆），必须二次确认订单号；订单已有换货记录时默认不强制，需显式 `--allow-duplicate` |

平台层在 `Ops-Cli/src/ops_cli/platforms/jst/aftersale_exchange.py`：订单列表定位（排除换货 / 补发衍生单）→ `asv2.aspx` 取订单 KeyData 与 ViewState → `asv2_item.aspx` 取退货行、默认退货仓、问题类型 → 回调 `AddReturns` 生成换货行 → 回调 `Confirm` 创建。`Confirm` 首次返回 `IsSuccess=false` 的「提示:当前订单有过换货记录」是二次确认而非失败。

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
JST_SHOPS=[{"key":"newshop","shop_id":"123","shop_name":"新店铺"}]
```

## 错误码

| 错误码 | 说明 |
|---|---|
| `AUTH_REQUIRED` | 登录态失效（无 TTY 时返回） |
| `FULFILLMENT_OVERVIEW_NOT_FOUND` | 页面结构变化或未登录 |
| `retryable: true` | 可重试错误，放入 retry_queue |

<!-- AUTO-GENERATED:END -->
