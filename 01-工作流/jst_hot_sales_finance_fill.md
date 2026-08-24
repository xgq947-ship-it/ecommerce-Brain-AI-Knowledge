---
type: workflow
status: active
updated: 2026-08-24
source: ai-updated
workflow_id: jst_hot_sales_finance_fill
cn_name: "爆款财务数据自动填写"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_hot_sales_finance_fill --dry-run"
run_cmd: "python3 run.py workflow jst_hot_sales_finance_fill --execute"
triggers: ["jst_hot_sales_finance_fill", "爆款财务数据自动填写", "爆款数据登记表填写", "聚水潭商品利润填表", "昨日爆款财务数据填写"]
---

# 爆款财务数据自动填写

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 业务目标

查询默认店铺 `suborpdd` 昨天的聚水潭商品维度利润，将三个固定商品组的结果按字段映射汇总后写入桌面爆款数据登记表对应子表。默认日期为昨天，也可用 `--date YYYY-MM-DD` 指定日期。

## 子表与商品编码

| 子表 | 商品编码 |
|---|---|
| A41灰色披肩财务数据 | `SUJJPJA4101` |
| L9四方枕财务数据 | `SUAMZKBL701`、`SUAMZKBL801`、`SUAMZKBL901` |
| B3-B8枕财务数据 | `SUAMZKBB301`、`SUAMZKBB401`、`SUAMZKBB701`、`SUAMZKBB801` |

## 输入

- `--shop`：默认 `suborpdd`。
- `--date`：默认昨天。
- `--workbook`：默认 `~/Desktop/（拼多多）苏泊尔按摩器材旗舰店（何铭杰）爆款数据登记表.xlsx`。
- `--field-map`：默认 `~/Downloads/字段对应关系_最终版.md`。
- `--output`：可选；不传时原位更新默认工作簿。
- `--backup-dir`：默认 `~/Desktop/爆款数据登记表备份`。

默认路径由 `core/config_loader.py` 锚点推导，可通过 `paths.local.yaml` 或 `OPS_PATH_HOT_SALES_FINANCE_*` 环境变量覆盖，不在代码中写死用户目录。

## 触发方式

可通过 workflow id `jst_hot_sales_finance_fill`、中文主名“爆款财务数据自动填写”，或别名“爆款数据登记表填写”“聚水潭商品利润填表”“昨日爆款财务数据填写”调用。

## 常用命令

```bash
python3 run.py workflow jst_hot_sales_finance_fill --dry-run
python3 run.py workflow jst_hot_sales_finance_fill --execute
python3 run.py workflow jst_hot_sales_finance_fill --date 2026-08-23 --execute
```

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 解析日期和路径，读取字段映射，校验三个子表、目标日期行和既有公式 |
| `fetch_profit_rows` | 经 `clients/ops_cli_client.py` 对三个商品组分别调用商品利润 query |
| `prepare_write` | 校验必需字段和异常行，按子表聚合接口返回行 |
| `write_workbook` | 写临时工作簿并复验，备份原文件后原子替换，登记 output/backup Artifact |

## 写入范围

只写星期以及 C/D/F/H/J/K/L/N/O/P/Q/R/S 数据列；退货率、环比、退款金额、营销费比、毛利、净利润等模板公式保持不变。多商品编码或多行结果按对应源字段求和。聚水潭当日未返回动态“额外费用”列时按 0 处理，其余完整费用字段缺失即失败。

## 输出

真实执行返回更新后的 xlsx 与备份 xlsx 两个 `Artifact`，并在 outputs 中给出写入单元格数、目标子表、输出路径和备份路径。

## 安全边界

- `--dry-run` 不访问聚水潭、不下载、不写 Excel，仅校验字段映射、工作簿、子表和日期行。
- 真实查询与写表必须显式传 `--execute`。
- workflow 不含平台 URL、Cookie、Token、Selector、Playwright 或 CDP，只消费 Ops-Cli 统一 JSON。
- 任一子表无数据、必需字段缺失、模板结构漂移或命中幽灵快照规则时整体失败，不写生产工作簿。
- 原位写入先生成备份；产物通过 `Artifact` 记录。

## 依赖能力

依赖 `jst_tmcs_shop_product_sales_analysis` 使用的同一底层 Ops-Cli 能力 `jst report product-profit query`，字段口径使用完整导出行数据。

## 相关文件

- `运营自动化工具/workflows/jst_hot_sales_finance_fill/`
- `运营自动化工具/tasks/jst_hot_sales_finance_fill/task.yaml`
- `运营自动化工具/core/config_loader.py`
- `运营自动化工具/tests/test_jst_hot_sales_finance_fill_workflow.py`

## 验证状态

2026-08-24 已真实查询 2026-08-23 数据并写入三个子表；工作簿结构、目标行、公式与渲染结果均完成复验。业务层全量测试通过。

## 已知问题

接口字段或工作簿模板列名变化时会安全失败，需要先核对字段映射和模板，不会降级为猜测写入。

## 下次优化

当前无计划内优化项。

## Hermes

该 workflow 不在 `HERMES_AUTO_SAFE` 白名单。Hermes 可先运行 dry-run；真实写表需用户明确授权并带 `--execute`。

## Codex

修改后需验证 workflow 注册、dry-run、危险动作守卫、Artifact、真实工作簿结构与全量测试，并同步 AI Knowledge Base。

<!-- AUTO-GENERATED:END -->
