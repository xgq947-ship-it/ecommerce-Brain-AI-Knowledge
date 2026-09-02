---
type: workflow
status: active
updated: 2026-09-02
source: ai-updated
workflow_id: jst_aftersales_workorder_scan
cn_name: "聚水潭售后工单检测"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_aftersales_workorder_scan --dry-run"
run_cmd: "python3 run.py workflow jst_aftersales_workorder_scan"
triggers: ["jst_aftersales_workorder_scan", "聚水潭售后工单检测", "售后工单检测", "售后工单统计", "检测售后工单", "售后工单列表"]
---

# jst_aftersales_workorder_scan — 聚水潭售后工单检测

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭售后工单检测

## 触发方式（触发词）

`jst_aftersales_workorder_scan`, `聚水潭售后工单检测`, `售后工单检测`, `售后工单统计`, `检测售后工单`

```bash
# 全部店铺的售后工单（统计数量 + 输出三字段 + 落 CSV）
python3 run.py workflow jst_aftersales_workorder_scan

# 指定店铺 + 只看待确认
python3 run.py workflow jst_aftersales_workorder_scan --shop-id 21705173 --status WAIT_CONFIRM

# 只看小件
python3 run.py workflow jst_aftersales_workorder_scan --wo-type 小件

# 中文入口
python3 run.py 聚水潭售后工单检测
```

## 业务目标

检测聚水潭当前有多少售后工单（小件/大件/足浴盆三种类型），并输出每单的
**线上订单号 / 商品编码 / 退货单号**，落一份 CSV 产物。只读工作流，不做任何写操作。

## 参数规则

| 参数 | 规则 |
|------|------|
| `--shop-id` | 按店铺 id 过滤（留空=全部店铺） |
| `--status` | 按工单状态过滤，如 WAIT_CONFIRM（留空=全部） |
| `--wo-type` | 只看某类型：小件/大件/足浴盆（留空=三种全部） |
| `--limit` | 最多返回条数（0=不限） |
| `--max-pages` | 最多翻页数（安全上限，默认 30） |
| `--output` | CSV 输出路径（留空=runtime/artifacts 下自动命名） |
| `--dry-run` | 干跑，不落盘 |

## 执行流程（Steps）

1. check_inputs — 解析并校验参数
2. scan — 调 `ops jst order aftersales list`（只读，自动翻页 + 按三种售后 woTypeId 客户端过滤）
3. write_output — 写出 CSV 产物（dry-run 不落盘）
4. collect_outputs — 汇总数量与三字段列表

## 依赖能力

- `Ops-Cli` 的 `ops jst order aftersales list`
- 聚水潭 `order_list` 场景（工单列表接口 workOrder/list）
- 平台层售后工单模板 `aftersales_templates/*.json`（提供三种 woTypeId 用于过滤）

## 相关文件

- `运营自动化工具/workflows/jst_aftersales_workorder_scan/`
- `运营自动化工具/tasks/jst_aftersales_workorder_scan.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/aftersales.py`（`list_aftersales_workorders`）

## 输出

- 结果 `count`（售后工单数量）+ `workorders`（线上订单号/商品编码/退货单号/工单号/工单类型/状态）
- CSV 产物：`runtime/artifacts/jst_aftersales_workorder_scan/aftersales_workorders_<时间戳>.csv`

## 已知问题

- 线上订单号=orderField、商品编码=skuIdField、退货单号=TEXTField…150333；拦截类工单退货单号常为空
- 不带店铺过滤时会翻遍全部工单（含发票/报销）再按售后 woTypeId 客户端过滤；量大时用 `--shop-id` 收窄
- 只读工作流，无写操作；dry-run 下不落盘 CSV

<!-- AUTO-GENERATED:END -->
