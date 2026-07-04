---
type: workflow
status: active
updated: 2026-06-15
source: ai-updated
workflow_id: jst_tmcs_shop_product_sales_analysis
cn_name: "猫超店铺商品销售分析"
platform: "jst"
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_tmcs_shop_product_sales_analysis --days 7 --dry-run"
run_cmd: "python3 run.py workflow jst_tmcs_shop_product_sales_analysis --days 30 --execute"
triggers: ["jst_tmcs_shop_product_sales_analysis", "猫超店铺商品销售分析", "商品销售情况分析", "聚水潭商品销售分析", "聚水潭商品利润分析", "聚水潭商品利润宝贝分析"]
---

# 猫超店铺商品销售分析

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

猫超店铺商品销售分析

## 触发方式（触发词）

`猫超店铺商品销售分析`、`猫超商品销售情况分析`、`聚水潭商品销售分析`、`聚水潭商品利润宝贝分析`

```bash
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --month 2026-05 --dry-run
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --days 7 --dry-run
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --days 30 --execute
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --start-date 2026-06-01 --end-date 2026-06-15 --execute
python3 run.py 猫超店铺商品销售分析 --use-local-file /path/to/商品销售情况.csv --dry-run
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --month 2026-05 --execute
```

## 业务目标

下载指定月份或日期范围、指定门店的聚水潭「商品销售情况.csv」，调用集成的 CSV 分析脚本输出店铺款式编码列表（优先推广 + 次级推广，去重保序），供推广和后续运营分析使用。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 解析月份（默认上个月）或日期范围（`--days` / `--start-date` / `--end-date`）、门店、输出路径、本地 CSV、dry-run/execute；未指定 `--output` 时默认输出到桌面 |
| `fetch_sales_csv` | 本地 CSV 直读，或调用 `ops --json jst report product-profit export` 获取源文件 |
| `analyze_sales_csv` | 调 `csv_analyzer.py` 生成店铺款式编码结果 |
| `write_outputs` | 按需写出 CSV / JSON / XLSX 结果 |
| `collect_artifacts` | 记录原始 CSV 和分析结果，并按规则清理下载的 CSV |

## 输出与清理规则

- **不指定 `--output` 时默认生成 Excel 到桌面**：`<desktop_dir>/猫超店铺推广清单_<月份或日期范围>.xlsx`（分档位推广清单，`desktop_dir` 来自 `config/paths.yaml`）。
- **分析输出成功后，自动删除「我们下载的」原始 CSV**（`source=ops_export`）；`--use-local-file` 指定的本地文件**绝不删除**。删除记录在 `collect_artifacts.source_csv_deleted`，Artifact 里留 `deleted_after_analysis` 溯源标记。
- dry-run 不写文件、不删除任何东西。
- 指定 `--output` 时输出格式由后缀决定：`.xlsx` → 分档位推广清单（🏆优先 / ✅次级 / ⚠️过高预警 / 🛑建议暂停，含利润率/毛利率/销量/销售额/均价/退款率/当前推广/推广占比）；`.csv` → 单列 `店铺款式编码`；`.json` → 结构化结果（style_codes / categories / 计数）。

## 依赖能力

- `ops --json jst report product-profit export`
- `workflows/jst_tmcs_shop_product_sales_analysis/csv_analyzer.py`
- 聚水潭商品销售情况 CSV

## 相关文件

- `运营自动化工具/workflows/jst_tmcs_shop_product_sales_analysis/`
- `运营自动化工具/tasks/jst_tmcs_shop_product_sales_analysis/task.yaml`
- `运营自动化工具/tasks/jst_tmcs_shop_product_sales_analysis/task.yaml`

## 输入

- `--month`
- `--days`
- `--start-date`
- `--end-date`
- `--shop-name`
- `--use-local-file`
- `--output`
- `--dry-run`
- `--execute`

## 输出

- `sales_source` 原始商品销售情况 CSV
- `style_code_output` 分析结果文件（默认 Excel 分档推广清单）

## Hermes

建议先用 dry-run 确认月份、门店和输出路径；无本地 CSV 时不要跳过参数确认。

## Codex

分析逻辑只放在纯 CSV 模块，不在 workflow 层直接写聚水潭 URL、Cookie、Token、Selector；CSV 下载只在 Ops-Cli。

## 已知问题

字段依赖聚水潭导出的 CSV 列名；若缺「店铺款式编码」等关键字段会直接报错。

## 下次优化

补充更多销量筛选维度和结果摘要统计。

<!-- AUTO-GENERATED:END -->
