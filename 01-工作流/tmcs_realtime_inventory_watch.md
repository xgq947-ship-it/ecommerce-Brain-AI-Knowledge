---
type: workflow
status: active
updated: 2026-06-20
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

local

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

_详见 `01-工作流/tmcs_realtime_inventory_watch.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run / 默认行为 |
|------|------|--------------------|
| `check_inputs` | 校验 brands/warehouse_code/threshold/文件 | 只校验 |
| `refresh_jst_product_data` | 默认实时 `jst product sync` 下载 | dry-run 不下载，读现有主数据预览 |
| `refresh_tmcs_stock_data` | 默认实时 `tmcs inventory export` 导出 | dry-run 不下载，跳过 |
| `load_maochao_goods` | 读表3 | 只读本地 |
| `load_jst_products` | 读表1 | 只读本地 |
| `load_tmcs_stock` | 读表2 | 无文件则跳过 |
| `build_inventory_table` | 构建表4 | 纯计算 |
| `detect_inventory_risks` | 判风险 | 纯计算 |
| `write_outputs` | 写结果 + Artifact | 未指定 `--output` 不写文件 |
| `notify_if_needed` | 按需通知预览 | 无风险不通知；dry-run 不发送 |
| `collect_outputs` | 汇总 summary | 只汇总 |

## 依赖能力

_详见 `01-工作流/tmcs_realtime_inventory_watch.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_realtime_inventory_watch/`
- `运营自动化工具/tasks/tmcs_realtime_inventory_watch.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmcs_realtime_inventory_watch
# 安全预览（不写入/不发送）
python3 run.py workflow tmcs_realtime_inventory_watch --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_realtime_inventory_watch/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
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

