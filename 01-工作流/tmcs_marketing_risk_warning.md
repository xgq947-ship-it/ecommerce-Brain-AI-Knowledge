---
type: workflow
status: active
updated: 2026-06-20
source: auto-generated
workflow_id: tmcs_marketing_risk_warning
cn_name: "猫超营销端风险预警"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超营销风险预警 --dry-run"
run_cmd: "python3 run.py 猫超营销风险预警"
triggers: ["tmcs_marketing_risk_warning", "猫超营销风险预警", "天猫超市营销风险预警", "营销端风险预警", "猫超风险预警", "风险预警数值"]
---

# tmcs_marketing_risk_warning — 猫超营销端风险预警数值读取

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

猫超营销端风险预警数值读取

## 触发方式（触发词）

`猫超营销风险预警`, `天猫超市营销风险预警`, `营销端风险预警`, `猫超风险预警`, `风险预警数值`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_marketing_risk_warning --dry-run
```



## 业务目标

_详见 `01-工作流/tmcs_marketing_risk_warning.md` 人工描述区域_

## 执行流程（Steps）

| step | 说明 |
|---|---|
| `check_inputs` | 解析 `--dry-run` 等参数 |
| `fetch_risk_warning_count` | 调用 `ops --json tmcs marketing risk-warning count`，dry-run 透传 `--dry-run` |
| `collect_outputs` | 输出 `risk_warning_count / label_text / source`，写入 runtime |

## 依赖能力

_详见 `01-工作流/tmcs_marketing_risk_warning.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_marketing_risk_warning/`
- `运营自动化工具/tasks/tmcs_marketing_risk_warning.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmcs_marketing_risk_warning
# 安全预览（不写入/不发送）
python3 run.py workflow tmcs_marketing_risk_warning --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_marketing_risk_warning/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
