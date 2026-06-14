---
type: workflow
status: active
updated: 2026-06-10
source: auto-generated
workflow_id: tmcs_realtime_inventory_watch
cn_name: "猫超库存实时监测"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超库存实时监测 --dry-run"
run_cmd: "python3 run.py 猫超库存实时监测 --output <桌面路径>"
triggers: ["tmcs_realtime_inventory_watch", "猫超库存实时监测", "库存实时监测", "猫超库存风险监测", "聚水潭猫超库存对比", "猫超可售库存预警"]
---

# tmcs_realtime_inventory_watch — 猫超库存实时监测

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超库存实时监测

## 触发方式（触发词）

`猫超库存实时监测`, `库存实时监测`, `猫超库存风险监测`, `聚水潭猫超库存对比`, `猫超可售库存预警`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_realtime_inventory_watch --dry-run
```

```bash
python3 run.py workflow tmcs_realtime_inventory_watch --dry-run
python3 run.py workflow tmcs_realtime_inventory_watch --threshold 20 --dry-run
python3 run.py 猫超库存实时监测 --dry-run
python3 run.py 猫超库存实时监测 --threshold 20 --dry-run
```

## 业务目标

复用既有平台下载能力（聚水潭商品资料同步 `jst product sync` / 猫超库存导出
`tmcs inventory export`），读取并合并 3 张表，输出存在库存风险的 SKU：

1. 表3 猫超商品列表筛「上架」，取 SKU编码、条码。
2. 表1 聚水潭资料筛品牌（苏泊尔/奥克斯），剩余库存 = 实际库存 − 订单占有。
3. 表4 中间表：表1.商品编码 = 表3.条码，得到 SKU编码 + 剩余库存。
4. 表2 猫超库存明细按商家仓 code 筛选，猫超可售库存 = 专享 + 共享现货可售量。
5. 记录口径：表4.SKU编码 = 表2.平台SKUID，**只看聚水潭实际库存 < threshold(默认20)**；不要求猫超可售>实际（单边为 0 仍保留）；但**聚水潭实际库存=0 且 猫超可售=0** 两边都无货则剔除。输出两张表（xlsx 两 sheet），字段一致 SKU编码 / 商品名称 / 聚水潭实际库存 / 猫超实际库存(可售)：**库存风险**(聚水潭<20,剔除两边都为0) + 子表 **猫超低库存**(排除风险表后,聚水潭≥20 且 猫超可售<tmcs_threshold默认50)。

无风险默认只记录运行结果，不发送通知。

**实时性**：真实运行（非 dry-run）默认每次都从平台实时下载两份源数据（`jst product sync`
+ `tmcs inventory export`），不复用旧文件；缺登录态时大声报 AUTH_REQUIRED，绝不静默用旧数据。
`--use-local-jst-file` / `--use-local-tmcs-stock-file` 仅供回放/测试。dry-run 绝不下载：
聚水潭读现有主数据预览、猫超跳过。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验参数 |
| `refresh_jst_product_data` | 刷新/读取聚水潭资料 |
| `refresh_tmcs_stock_data` | 刷新/读取猫超库存明细 |
| `load_maochao_goods` | 读取猫超商品列表 |
| `load_jst_products` | 读取聚水潭商品资料 |
| `load_tmcs_stock` | 读取猫超库存明细 |
| `build_inventory_table` | 构建剩余库存中间表 |
| `detect_inventory_risks` | 判定库存风险 |
| `write_outputs` | 写出结果与产物 |
| `notify_if_needed` | 按需通知（预览） |
| `collect_outputs` | 收集结果 |

## 依赖能力

- 复用 `jst product sync`（更新聚水潭商品资料），默认读主数据文件 `主数据/聚水潭商品资料（最新）.xlsx`。
- 复用 `tmcs inventory export`（猫超库存导出底层能力），默认走 `--use-local-tmcs-stock-file`。
- 本地 Excel：`主数据/猫超商品列表导出 (最新）.xlsx`。
- 所有 Excel 字段支持候选字段名，识别不到报清晰错误，不猜错列。

## 相关文件

- `运营自动化工具/workflows/tmcs_realtime_inventory_watch/`
- `运营自动化工具/tasks/tmcs_realtime_inventory_watch.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行（默认 brands=苏泊尔,奥克斯，warehouse_code=mc_aokesi_suolong，threshold=20）。
真实刷新平台数据需显式 `--execute`；否则默认读本地/主数据文件。

```bash
# 安全预览（不下载/不发送）
python3 run.py workflow tmcs_realtime_inventory_watch --dry-run
# 真实运行（需本地库存文件或 --execute 触发下载）
python3 run.py workflow tmcs_realtime_inventory_watch --use-local-tmcs-stock-file <path>
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_realtime_inventory_watch/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token / Selector
- 平台动作只能经 `clients/ops_cli_client.run_ops_json` 复用既有能力
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

## 输入

- `--brands`：聚水潭品牌筛选，默认 苏泊尔,奥克斯（空格或逗号分隔）。
- `--warehouse-code`：猫超商家仓 code，默认 mc_aokesi_suolong。
- `--threshold`：聚水潭实际库存低于此值进主表(库存风险)，默认 20。
- `--tmcs-threshold`：子表(猫超低库存)猫超可售低于此值才记录，默认 50。
- `--maochao-goods-file`：表3 猫超商品列表本地文件，默认 `主数据/猫超商品列表导出 (最新）.xlsx`。
- `--use-local-jst-file` / `--use-local-tmcs-stock-file`：回放/测试用，跳过实时下载。
- `--output`：写出结果（.xlsx/.csv/.json），四列 SKU编码 / 商品名称 / 聚水潭实际库存 / 猫超实际库存。
- `--notify`：有记录时才通知（dry-run 不发送）；`--dry-run`：只预览不下载不发送。

数据来源：真实运行默认实时下载（聚水潭 `jst product sync` + 猫超 `tmcs inventory export`）；
猫超商品列表（判上架）用现有主数据，不自动刷新。

## 已知问题

- 猫超商品列表主数据若过期，「上架」判断会偏差；需要时手动 `python3 run.py 更新猫超商品列表` 刷新。
- 一个聚水潭商品编码（=条码）可对应多个猫超 SKU，输出会按 SKU 逐条列出，属正常。
- 聚水潭/猫超平台导出依赖 9222 登录态；登录态失效时报 AUTH_REQUIRED，不会静默用旧数据兜底。

## 下次优化

- 可考虑把单边为 0 的记录（聚水潭=0猫超>0 / 聚水潭>0猫超=0）分色标注，便于区分超卖与缺货。
- 可接入 `/schedule` 定时（如每日早晚各跑一次）自动出预警表。

