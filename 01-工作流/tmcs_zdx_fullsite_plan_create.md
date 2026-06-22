---
type: workflow
status: active
updated: 2026-06-22
source: auto-generated
workflow_id: tmcs_zdx_fullsite_plan_create
cn_name: "创建智多星全站推广计划"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 创建智多星全站推广计划 --item-id XXX --daily-budget 100 --dry-run"
run_cmd: "需 `--execute --confirm-plan-name XXX"
triggers: ["tmcs_zdx_fullsite_plan_create", "创建智多星全站推广计划", "智多星全站推广", "创建货品全站推", "货品全站推创建计划"]
---

# tmcs_zdx_fullsite_plan_create — 智多星全站推广计划创建

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

创建智多星全站推广计划

## 触发方式（触发词）

`创建智多星全站推广计划`, `智多星全站推广`, `创建货品全站推`, `货品全站推创建计划`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_zdx_fullsite_plan_create --dry-run
```



## 业务目标

_详见 `01-工作流/tmcs_zdx_fullsite_plan_create.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验输入参数 |
| `build_plan_name` | 生成计划名称 |
| `resolve_target_roi` | 获取目标投产比ROI |
| `preview_plan_payload` | 预览计划内容 |
| `create_zdx_plan` | 调用Ops-Cli创建计划 |
| `collect_outputs` | 收集结果与产物 |

## 依赖能力

_详见 `01-工作流/tmcs_zdx_fullsite_plan_create.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_zdx_fullsite_plan_create/`
- `运营自动化工具/tasks/tmcs_zdx_fullsite_plan_create.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmcs_zdx_fullsite_plan_create
# 安全预览（不写入/不发送）
python3 run.py workflow tmcs_zdx_fullsite_plan_create --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_zdx_fullsite_plan_create/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
