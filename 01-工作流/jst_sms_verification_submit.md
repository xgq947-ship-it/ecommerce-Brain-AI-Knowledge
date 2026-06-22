---
type: workflow
status: active
updated: 2026-06-22
source: auto-generated
workflow_id: jst_sms_verification_submit
cn_name: "聚水潭短信验证码提交"
platform: "jst"
hermes_auto: false
dry_run_cmd: "python3 run.py 聚水潭短信验证码提交 --code 1234 --dry-run"
run_cmd: "python3 run.py 聚水潭短信验证码提交 --code 1234 --execute"
triggers: ["jst_sms_verification_submit", "聚水潭短信验证码提交", "聚水潭验证码提交", "JST验证码提交", "JST短信验证", "聚水潭短信验证"]
---

# jst_sms_verification_submit — 聚水潭短信验证码提交

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

聚水潭短信验证码提交

## 触发方式（触发词）

`聚水潭短信验证码提交`, `聚水潭验证码提交`, `JST验证码提交`, `JST短信验证`, `聚水潭短信验证`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_sms_verification_submit --dry-run
```



## 业务目标

_详见 `01-工作流/jst_sms_verification_submit.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验参数 |
| `find_trigger_workflow` | 查找触发 workflow |
| `detect_sms_dialog` | 检测验证码弹窗 |
| `trigger_with_pickup_watch_if_needed` | 按需触发弹窗 |
| `submit_sms_code` | 填写并提交验证码 |
| `verify_session_restored` | 确认验证通过 |
| `collect_outputs` | 收集结果 |

## 依赖能力

_详见 `01-工作流/jst_sms_verification_submit.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_sms_verification_submit/`
- `运营自动化工具/tasks/jst_sms_verification_submit.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow jst_sms_verification_submit --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_sms_verification_submit/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
