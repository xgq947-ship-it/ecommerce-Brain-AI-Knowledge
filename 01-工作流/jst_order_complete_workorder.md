---
type: workflow
status: active
updated: 2026-09-02
source: ai-updated
workflow_id: jst_order_complete_workorder
cn_name: "聚水潭完成工单"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_order_complete_workorder --dry-run --order-id <订单号>"
run_cmd: "python3 run.py workflow jst_order_complete_workorder --order-id <订单号> --execute"
triggers: ["jst_order_complete_workorder", "聚水潭完成工单", "完成工单", "工单完成", "完成售后工单"]
---

# jst_order_complete_workorder — 聚水潭完成工单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭完成工单

## 触发方式（触发词）

`jst_order_complete_workorder`, `聚水潭完成工单`, `完成工单`, `工单完成`, `完成售后工单`

```bash
# 预览（按订单查工单，不完成）
python3 run.py workflow jst_order_complete_workorder --order-id 260902-316586146141408

# 真实完成（写操作，须 --execute）
python3 run.py workflow jst_order_complete_workorder --order-id 260902-316586146141408 --remark 已处理 --execute

# 指定工单号完成
python3 run.py workflow jst_order_complete_workorder --wo-no GD568488870 --execute

# 中文入口
python3 run.py 聚水潭完成工单 --order-id 260902-316586146141408 --execute
```

## 业务目标

按线上订单号（或直接给工单号 GD…）查到工单系统里的工单，并「完成工单」
（workOrder/operate COMPLETE）。写操作，须显式 `--execute`。

## 参数规则

| 参数 | 规则 |
|------|------|
| `--order-id` | 按线上订单号查工单并完成（与 --wo-no 二选一） |
| `--wo-no` | 指定工单号（GD…）直接完成 |
| `--remark` | 完成备注（可选） |
| `--all` | 订单命中多个工单时全部完成/撤销（否则要求 --wo-no 指定） |
| `--cancel` | 撤销完成（把已完成工单撤回待处理），而非完成 |
| `--execute` | 真实执行（不加则只预览） |
| `--dry-run` | 干跑，跳过完成 |

## 执行流程（Steps）

1. check_inputs — 解析并校验参数（--order-id 或 --wo-no 必填）
2. preview — 调 `ops jst order complete-wo`（不含 --execute）：按订单查工单、构建预览
3. complete — 真实完成工单（需 --execute；dry-run 强制跳过）
4. collect_outputs — 汇总结果

## 依赖能力

- `Ops-Cli` 的 `ops jst order complete-wo`
- 聚水潭 `order_list` 场景（工单接口 workOrder/list、workOrder/load、workOrder/operate）

## 相关文件

- `运营自动化工具/workflows/jst_order_complete_workorder/`
- `运营自动化工具/tasks/jst_order_complete_workorder.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/aftersales.py`（`complete_workorder`）

## 已知问题

- 完成工单把状态 WAIT_CONFIRM（待处理）→ CONFIRMED（已完成）；CONFIRMED 视为已完成，重复完成被拒
- `--cancel` 撤销完成（CANCEL_COMPLETED）把 CONFIRMED 撤回 WAIT_CONFIRM；未完成的工单撤销被拒
- 一个订单可能命中多个工单：默认要求 `--wo-no` 指定，或加 `--all` 全部完成
- 写操作，dry-run / 不加 --execute 时只预览不完成；撤销完成对应平台 CANCEL_COMPLETED（本 workflow 暂不含撤销）

<!-- AUTO-GENERATED:END -->
