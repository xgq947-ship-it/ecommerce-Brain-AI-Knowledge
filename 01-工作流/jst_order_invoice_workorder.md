---
type: workflow
status: active
updated: 2026-06-20
source: auto-generated
workflow_id: jst_order_invoice_workorder
cn_name: "聚水潭发票工单"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py 聚水潭发票工单 --dry-run ..."
run_cmd: "需 `--execute"
triggers: ["jst_order_invoice_workorder", "聚水潭发票工单", "发票工单", "jst发票工单"]
---

# jst_order_invoice_workorder — 聚水潭发票工单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭发票工单

## 触发方式（触发词）

`jst_order_invoice_workorder`, `聚水潭发票工单`, `发票工单`, `jst发票工单`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_order_invoice_workorder --dry-run
```



## 业务目标

_详见 `01-工作流/jst_order_invoice_workorder.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 | dry-run 行为 |
|------|------|------------|
| check_inputs | 解析并校验所有参数 | 正常运行（纯校验，无副作用） |
| resolve_order | 调用 ops（不含 --execute）解析订单、构建工单预览 | 尝试只读查询；平台不可达时 skip |
| submit_workorder | 真实提交发票工单（需加 --execute） | 直接跳过，绝不调用 --execute |
| collect_outputs | 汇总所有结果 | 正常运行 |

## 依赖能力

_详见 `01-工作流/jst_order_invoice_workorder.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_order_invoice_workorder/`
- `运营自动化工具/tasks/jst_order_invoice_workorder.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow jst_order_invoice_workorder
# 安全预览（不写入/不发送）
python3 run.py workflow jst_order_invoice_workorder --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_order_invoice_workorder/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
