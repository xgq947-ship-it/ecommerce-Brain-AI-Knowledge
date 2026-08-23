---
type: workflow
status: active
updated: 2026-08-23
source: ai-updated
workflow_id: jst_tmcs_shop_product_sales_analysis
cn_name: "聚水潭商品维度利润查询"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --date YYYY-MM-DD --product-code 商品编码 --dry-run"
run_cmd: "python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --date YYYY-MM-DD --product-code 商品编码 --execute"
triggers: ["jst_tmcs_shop_product_sales_analysis", "猫超店铺商品销售分析", "猫超商品销售情况分析", "聚水潭商品销售分析", "聚水潭商品利润分析", "聚水潭商品利润导出"]
---

# 猫超店铺商品销售分析

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭商品维度利润查询

## 业务目标

按商品编码查询聚水潭商品利润绩效报表，通过 Ops-Cli HTTP 查询能力直接拿到结构化行数据。**只负责查询，不做任何分析**（不产出推广清单、不做商品分档、不产出店铺款式编码清单）；历史分析脚本 `csv_analyzer.py` 仍留在同目录但已不再被本 workflow import/调用。历史中文入口 `猫超店铺商品销售分析` 保留兼容。

## 固定报表口径

`绩效模式` → `订单发货时间` → `以进仓时间统计` → 费用方案 `通用` → 指定店铺 → 日/周/月或日期范围 → 高级筛选 `任意商品编码 / 包含` → 按 `店铺款式编码` 聚合 → 查询。导出配置保留 `末级利润表项目`。

人工/管理费用分摊/客服费用分摊/上交税费/未统计账单费用这几个明细科目只在导出流程（`isExport=True`）里由聚水潭服务端拼接进来，纯查询接口（页面预览用）拿不到——已用真实账号验证过，即使把导出专属开关加到查询请求里也拿不到。所以底层仍然要走「查询 → 创建导出任务 → 下载」两步，只是把「下载」从写文件改成留在内存里直接解析，不是绕过导出流程。

## 输入

- `--shop`：店铺别名、名称或 ID。
- `--product-code`：商品编码，可重复或使用逗号分隔。
- 时间参数：`--date`、`--week`、`--month`、日期范围或 `--days`，互斥。
- `--output`：可选，指定后额外把原始 CSV 归档到该路径/目录（排查数据异常时留档核对用）；不指定时不产生任何文件。

## 时间输入

- `--date YYYY-MM-DD`：单日。
- `--week YYYY-Www`：ISO 周，周一至周日。
- `--month YYYY-MM`：自然月。
- `--start-date` + `--end-date`：自定义闭区间。
- `--days N`：含当天在内最近 N 天。
- 时间参数互斥；不传时默认上个月。

## 触发方式

通过 workflow id、历史中文入口或“聚水潭商品利润分析”等触发词调用。

## 常用命令

```bash
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --date 2026-08-21 --product-code SUAMKZKBK401 --dry-run
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --week 2026-W34 --product-code SUAMKZKBK401 --execute
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --month 2026-08 --product-code SUAMKZKBK401 --execute
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --start-date 2026-08-01 --end-date 2026-08-21 --product-code SUAMKZKBK401 --execute
# 排查数据异常时额外归档一份原始 CSV
python3 run.py workflow jst_tmcs_shop_product_sales_analysis --shop worui --date 2026-08-21 --product-code SUAMKZKBK401 --output ~/Desktop/存档.csv --execute
```

`--product-code` 可重复，也接受逗号分隔。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 解析店铺、时间粒度、商品编码和输出参数 |
| `fetch_sales_data` | 调用 `ops --json jst report product-profit query`；正式执行为 HTTP 查询、创建导出任务、下载并在内存里解析成行数据，返回 `data.rows`（传 `--output` 时额外透传 `--keep-csv` 归档原始 CSV） |
| `collect_artifacts` | 有归档 CSV 时记录 `role=archive` 的 Artifact，行数据透传到 `outputs.rows` |

## 输出

- 默认不落盘：`outputs.rows` 直接给出结构化行数据（多商品编码/多店铺款式编码时是多行，未做聚合，聚合逻辑留给下游消费者）。
- 传 `--output` 时才会产生一份归档 CSV，登记为 `role=archive` 的 Artifact。
- `--dry-run` 不请求平台、不查询、不下载，`rows` 恒为空数组。

## 依赖能力

依赖 Ops-Cli 的 `jst report product-profit query`（新增）与 `jst report product-profit export`（仍保留，供其它调用方按原语义落盘 CSV）能力，以及 SessionHub 聚水潭登录态；workflow 仅消费统一 JSON。`query` 和 `export` 底层共享同一个「查询 → 创建导出任务 → 下载」HTTP 流程（`_run_query_and_export_bytes`），只是下载后一个落盘一个直接解析。

## 相关文件

- `Ops-Cli/src/ops_cli/platforms/jst/report.py`（`query_product_profit_rows` / `_query_via_http` / `_export_via_http` / `_run_query_and_export_bytes`）
- `运营自动化工具/workflows/jst_tmcs_shop_product_sales_analysis/`
- `运营自动化工具/tasks/jst_tmcs_shop_product_sales_analysis/task.yaml`

## 平台边界

workflow 只通过 `clients/ops_cli_client.py` 消费 `ops --json`。平台 URL、Cookie、请求头、HTTP 重放、登录恢复、浏览器学习、CSV 字节解析全部位于 Ops-Cli。浏览器 `learn` 只用于接口漂移时显式重学，正式 `query`/`export` 不操作页面。

## 验证状态

2026-08-23 已用 `suborpdd + 2026-08-20/21 + SUAMZKBL701/801/901` 完成真实端到端验证：新 `query` 能力返回的按天求和结果与旧 `export`+CSV 解析路径逐字段完全一致（含负值的额外费用字段），确认「下载改成内存解析」不改变任何数值口径。日、ISO 周、月、日期范围、`--days` 参数已通过 dry-run 与测试；`--output`/`--keep-csv` 归档路径已通过测试覆盖。

## 已知问题

- 聚水潭接口字段变更时需要重新执行显式 `learn` 校准请求结构。
- 个别店铺款式编码在聚水潭侧偶发返回与其它日期完全重复的异常快照数据（数量/成本/销售额三项数值在不同日期一字不差），已在下游消费场景中人工发现并隔离，workflow 本身不做自动识别/剔除，使用方需自行核对。

## 下次优化

当前无计划内优化项。

## Hermes

该 workflow 位于 `HERMES_AUTO_SAFE` 白名单。优先 dry-run 核对店铺、时间和商品编码，真实执行再带 `--execute`。

## Codex

修改后需同时验证 Ops-Cli（`report.py` 的 query/export 共享路径）、workflow dry-run、真实 HTTP 链路和知识库校验。

<!-- AUTO-GENERATED:END -->
