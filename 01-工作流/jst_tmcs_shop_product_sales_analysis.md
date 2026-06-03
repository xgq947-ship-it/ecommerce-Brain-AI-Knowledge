---
type: workflow
status: active
platform: jst
updated: 2026-06-03
source: ai-updated
workflow_id: jst_tmcs_shop_product_sales_analysis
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

`猫超店铺商品销售分析`、`猫超商品销售情况分析`、`聚水潭商品销售分析`

```bash
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --month 2026-05 --dry-run
python3 run.py 猫超店铺商品销售分析 --use-local-file /path/to/商品销售情况.csv --dry-run
```

## 业务目标

下载指定月份、指定门店的聚水潭「商品销售情况.csv」，调用集成的 CSV 分析脚本输出店铺款式编码列表，供推广和后续运营分析使用。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 解析月份、门店、输出路径、本地 CSV、dry-run/execute 参数 |
| `fetch_sales_csv` | 本地 CSV 直读，或调用 `ops --json jst report product-profit export` 获取源文件 |
| `analyze_sales_csv` | 调 `csv_analyzer.py` 生成店铺款式编码结果 |
| `write_outputs` | 按需写出 CSV / JSON / XLSX 结果 |
| `collect_artifacts` | 记录原始 CSV 和分析结果 |

## 依赖能力

- `ops --json jst report product-profit export`
- `workflows/jst_tmcs_shop_product_sales_analysis/csv_analyzer.py`
- 聚水潭商品销售情况 CSV

## 相关文件

- `运营自动化工具/workflows/jst_tmcs_shop_product_sales_analysis/`
- `运营自动化工具/tasks/jst_tmcs_shop_product_sales_analysis/task.yaml`
- `运营自动化工具/tasks/jst_tmcs_shop_product_sales_analysis/main.py`

## 输入

- `--month`
- `--shop-name`
- `--use-local-file`
- `--output`
- `--dry-run`
- `--execute`

## 输出

- `sales_source` 原始商品销售情况 CSV
- `style_code_output` 分析结果文件

## Hermes

建议先用 dry-run 确认月份、门店和输出路径；无本地 CSV 时不要跳过参数确认。

## Codex

分析逻辑只放在纯 CSV 模块，不在 workflow 层直接写聚水潭 URL、Cookie、Token、Selector。

## 已知问题

字段依赖聚水潭导出的 CSV 列名；若缺失关键字段会直接报错。

## 下次优化

补充更多销量筛选维度和结果摘要统计。

<!-- AUTO-GENERATED:END -->
