---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: jst_order_label
cn_name: "聚水潭刷单订单打标"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py 刷单订单插黄旗 --dry-run"
run_cmd: "python3 run.py workflow jst_order_label --execute"
triggers: ["jst_order_label", "刷单订单插黄旗"]
---

# jst_order_label — 刷单订单插黄旗

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭刷单订单打标

## 触发方式（触发词）

`tag_jst_brush_orders`, `聚水潭刷单订单打标`, `刷单订单插黄旗`, `刷单订单备注sfeizao`, `特殊件标记`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_order_label --dry-run
```

中文兼容入口（`tasks/jst_order_label/task.yaml` 直接映射本 workflow）：

```bash
python3 run.py 刷单订单插黄旗 --dry-run --limit 1
python3 run.py 刷单订单插黄旗 --order-id ORDER001
```

workflow 入口：

```bash
python3 run.py workflow jst_order_label --dry-run
python3 run.py workflow jst_order_label --limit 1 --dry-run
python3 run.py workflow jst_order_label --order-id ORDER001          # 真实打标
```

支持参数（透传给复用逻辑）：`--order-id`（可重复）、`--input`、`--limit N`、`--dry-run`。

## 业务目标

_详见 `01-工作流/jst_order_label.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、确定输入路径 | 只解析 |
| `load_orders` | 判定订单来源（order-id / input 文件） | 只记录 |
| `preview_labels` | 经 Ops-Cli 查询订单（**不带 `--execute`**） | 执行只读查询 |
| `apply_labels` | 经 Ops-Cli 执行打标（带 `--execute`） | **跳过，不真实打标** |
| `collect_outputs` | 汇总结果、失败文件、runtime_context | 只汇总 |

## 依赖能力

_详见 `01-工作流/jst_order_label.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_order_label/`
- `运营自动化工具/tasks/jst_order_label/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow jst_order_label
# 安全预览（不写入/不发送）
python3 run.py workflow jst_order_label --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_order_label/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
