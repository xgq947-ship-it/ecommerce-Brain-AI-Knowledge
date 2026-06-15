---
type: workflow
status: active
updated: 2026-06-15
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

jst

## 中文名称

聚水潭短信验证码提交

## 触发方式（触发词）

`jst_sms_verification_submit`, `聚水潭短信验证码提交`, `聚水潭验证码提交`, `JST验证码提交`, `JST短信验证`, `聚水潭短信验证`

```bash
# dry-run（安全预览：只检测弹窗，不填写、不提交）
python3 run.py workflow jst_sms_verification_submit --code 1234 --dry-run
```

旧命令（中文入口，走 `tasks/jst_sms_verification_submit.py`）：

```bash
python3 run.py 聚水潭短信验证码提交 --code 1234 --dry-run
python3 run.py 聚水潭短信验证码提交 --code 1234 --execute
```

新 workflow 入口：

```bash
# 弹窗已存在时直接提交
python3 run.py workflow jst_sms_verification_submit --code 1234 --execute
# 先复用「聚水潭揽收监控」尝试触发弹窗，再提交
python3 run.py workflow jst_sms_verification_submit --code 1234 \
  --trigger-with-pickup-watch --max-trigger-attempts 3 --execute
```

支持参数：`--code`（必填，4 位数字）、`--execute`（真实提交必传）、`--dry-run`（只检测）、`--trigger-with-pickup-watch`、`--max-trigger-attempts N`（默认 3，上限 5）、`--trigger-cooldown-seconds N`（默认 20）、`--timeout-seconds N`（默认 120）、`--screenshot-dir`。

## 业务目标

当聚水潭在 9222 专用 Chrome 中弹出短信验证码弹窗时，把用户本人收到、主动提供的
4 位验证码填入并提交，恢复 JST 登录态，使后续 launchd / Hermes / workflow 能继续运行。
Hermes 收到用户飞书回复的验证码后调用本 workflow 即可。

> 仅填写用户主动提供的验证码：不读取短信、不破解、不绕过验证码。

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 校验 4 位 code / execute / attempts / timing，生成 masked_code | 只校验；非 dry-run 缺 `--execute` 报 EXECUTE_REQUIRED |
| `find_trigger_workflow` | 查找触发 workflow `jst_pickup_watch`（聚水潭揽收监控） | 只查找；启用触发却找不到报 TRIGGER_WORKFLOW_NOT_FOUND |
| `detect_sms_dialog` | 经 Ops-Cli `jst auth sms detect` 检测验证码弹窗 | 只读检测；浏览器未启动在 dry-run 下视为软结果 |
| `trigger_with_pickup_watch_if_needed` | 未出现弹窗且启用触发时，最多 max_trigger_attempts 次（每次 cooldown），出现即停 | **dry-run 不触发** |
| `submit_sms_code` | 经 Ops-Cli `jst auth sms submit` 填码并提交 | **dry-run 跳过：不填写、不提交** |
| `verify_session_restored` | 采信 submit 内部复检结果，输出 verified | 跳过 |
| `collect_outputs` | 输出 submitted / verified / sms_required_before / trigger_attempts / masked_code | 只输出 masked_code |

## 安全边界

- 连 9222 / CDP / Selector / Playwright / 填码 / 提交全在 Ops-Cli（`jst auth sms detect|submit`），workflow 层不出现平台细节。
- 验证码明文绝不进 outputs / artifact / 日志：outputs 只含 `masked_code`；落盘的 `--code` 由 runtime 统一脱敏成 `****`。
- 触发次数硬上限 5，每次有 cooldown，检测到弹窗即停，禁止无限触发短信。
- 不修改账号密码 / cookie / token / session，不关闭或重置 9222 Chrome。

## 依赖能力

- Ops-Cli `jst auth sms detect`：跨 page/frame 只读检测验证码弹窗。
- Ops-Cli `jst auth sms submit --code --execute`：填写并提交，内部复检验证是否通过。
- workflow `jst_pickup_watch`（聚水潭揽收监控）：可选触发场景（只读监控）。

## 相关文件

- `运营自动化工具/workflows/jst_sms_verification_submit/`
- `运营自动化工具/tasks/jst_sms_verification_submit.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/sms_verification.py`

## Hermes 调用建议

✅ 可自动调用（收到用户提供的 4 位验证码后）

Hermes 收到用户飞书回复的验证码后调用，必须带 `--code` 与 `--execute`：

```bash
# 弹窗已存在时直接提交
python3 run.py workflow jst_sms_verification_submit --code <用户提供的4位码> --execute
# 安全预览（只检测，不填写/不提交）
python3 run.py workflow jst_sms_verification_submit --code <用户提供的4位码> --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_sms_verification_submit/steps.py` 中添加新 step
- 浏览器 / Selector / 填码逻辑只能放 `Ops-Cli/src/ops_cli/platforms/jst/sms_verification.py`
- 禁止在 workflow / tasks 层写 JST URL / Cookie / Token / Selector / Playwright / CDP
- 必须支持 `--dry-run`，危险操作用 `--execute` 守卫；验证码只输出 masked_code

<!-- AUTO-GENERATED:END -->
