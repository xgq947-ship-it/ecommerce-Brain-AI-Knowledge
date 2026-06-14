---
type: workflow
status: active
updated: 2026-06-05
source: ai-updated
workflow_id: jst_brush_reimburse_workorder
cn_name: "聚水潭刷单报销工单"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py 刷单报销登记 --dry-run"
run_cmd: "python3 run.py 刷单报销登记"
triggers: ["jst_brush_reimburse_workorder", "聚水潭刷单报销工单", "刷单报销登记", "运营特殊单报销打款"]
---

# jst_brush_reimburse_workorder — 刷单报销工单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭刷单报销工单

## 触发方式（触发词）

`jst_brush_reimburse_workorder`, `聚水潭刷单报销工单`, `刷单报销登记`, `运营特殊单报销打款`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_brush_reimburse_workorder --dry-run
```

旧命令（不变，走 `tasks/jst_brush_reimburse_workorder.py`）：

```bash
python3 run.py 刷单报销登记 --dry-run
python3 run.py 刷单报销登记 --order-no 3302371490526182153
```

新 workflow 入口：

```bash
python3 run.py workflow jst_brush_reimburse_workorder --dry-run
python3 run.py workflow jst_brush_reimburse_workorder --order-no 3302371490526182153   # 真实提交
```

支持参数（透传给复用逻辑）：`--input`（登记表路径）、`--order-no`、`--dry-run`。

## 业务目标

_详见 `01-工作流/jst_brush_reimburse_workorder.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、定位登记表 | 文件缺失时安全跳过 |
| `load_reimburse_data` | 读取当前未标记批次（`read_current_batch`） | 只读 |
| `validate_amounts` | 计算本金/打款合计 | 只读 |
| `preview_workorder` | 核验候选工单（Ops-Cli `execute=False` 只读查询） | 只读查询 |
| `submit_workorder` | 提交报销工单（Ops-Cli `--execute`） | **跳过，不提交真实工单** |
| `update_register` | 备份 + 写黄色标记行（ZIP/XML 补丁，按颜色 FFFFFF00 定位/新建黄色填充，模板填充顺序变动也不失色） | **跳过，登记表零改写** |
| `collect_artifacts` | 汇总结果、失败导出 | dry-run 不写任何文件 |

## 依赖能力

_详见 `01-工作流/jst_brush_reimburse_workorder.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_brush_reimburse_workorder/`
- `运营自动化工具/tasks/jst_brush_reimburse_workorder.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow jst_brush_reimburse_workorder
# 安全预览（不写入/不发送）
python3 run.py workflow jst_brush_reimburse_workorder --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_brush_reimburse_workorder/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
