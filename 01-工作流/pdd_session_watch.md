---
type: workflow
status: active
updated: 2026-09-06
source: ai-updated
workflow_id: pdd_session_watch
cn_name: "拼多多登录态监控"
platform: pdd
hermes_auto: true
dry_run_cmd: "python3 run.py 拼多多登录态监控 --dry-run"
run_cmd: "python3 run.py workflow pdd_session_watch --notify"
triggers: ["pdd_session_watch", "拼多多登录态监控", "拼多多登录监控", "拼多多登录态检查", "拼多多会话监控"]
---

# 拼多多登录态监控

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

pdd

## 中文名称

拼多多登录态监控

## 触发方式（触发词）

`拼多多登录态监控`, `拼多多登录监控`, `拼多多登录态检查`, `拼多多会话监控`

```bash
# dry-run（安全预览，不读平台）
python3 run.py workflow pdd_session_watch --dry-run
```

```bash
python3 run.py workflow pdd_session_watch --dry-run
python3 run.py workflow pdd_session_watch --dry-run --simulate-expired --notify   # 预览预警文案
python3 run.py workflow pdd_session_watch --warn-hours 3 --notify
python3 run.py 拼多多登录态监控 --dry-run
```

## 业务目标

拼多多商家后台的短效店铺 token 实测约 24 小时（2026-09-06 复盘）。过期后接口不返回 401/302，
而是 HTTP 200 + `error_code 43001「会话已过期」`，跑批当场失败且每天同一时刻复发。

本 workflow 在跑批前探一次登录态：已失效或即将过期就把预警内容透出，由外层 watchdog 推飞书，
提醒去 9222 专用 Chrome 重新登录。

**它不能续期登录态** —— 真过期仍需人工登录一次，价值是「早发现」而不是「保活」。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析参数 |
| `probe_session` | 探测拼多多登录态（dry-run 跳过） |
| `evaluate_session` | 判断失效与临期 |
| `build_notify_content` | 生成预警内容 |
| `notify_if_needed` | 按需通知（预览） |
| `collect_outputs` | 收集结果 |

## 依赖能力

- `ops --json pdd auth status`（零副作用探针，输出 `logged_in` / `min_cookie_expires_in_hours`）

## 相关文件

- `运营自动化工具/workflows/pdd_session_watch/`
- `运营自动化工具/tasks/pdd_session_watch.yaml`
- `~/.hermes/scripts/pdd_session_watch.py`（外层 watchdog，推飞书）
- `Ops-Cli/docs/pdd_session_login.md`（登录态失效判定与恢复机制）

## Hermes 调用建议

✅ 可自动调用

无参数即按默认阈值（剩余不足 3 小时预警）执行。通知不在 workflow 内发送，
由外层 watchdog 读 `--json` 的 `should_notify` / `notify_content` 后投递飞书。

```bash
# 直接执行（按默认参数）
python3 run.py workflow pdd_session_watch --notify
# 安全预览（不读平台、不发送）
python3 run.py workflow pdd_session_watch --dry-run
```

## Codex 开发建议

- 新增判断逻辑写在 `workflows/pdd_session_watch/steps.py` 的 step 中
- 禁止在此 workflow 层直接请求拼多多 URL / Cookie / Token
- dry-run 必须完全不读平台（探针虽只读，仍会驱动 9222 打开页面）

<!-- AUTO-GENERATED:END -->
