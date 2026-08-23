---
type: workflow
status: active
updated: 2026-08-23
source: ai-updated
workflow_id: pdd_daily_trend_recommendation
cn_name: "拼多多每日趋势与降价建议"
platform: pdd
hermes_auto: true
dry_run_cmd: "python3 run.py 拼多多每日降价建议 --simulate-rising --dry-run"
run_cmd: "python3 run.py 拼多多每日降价建议 --notify"
triggers: ["pdd_daily_trend_recommendation", "拼多多每日降价建议", "拼多多每日调价建议", "拼多多推广趋势建议", "拼多多每日趋势", "拼多多推广日报"]
---

# 拼多多每日趋势与降价建议

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

pdd

## 中文名称

拼多多每日趋势与降价建议

## 触发方式（触发词）

`拼多多每日降价建议`, `拼多多每日调价建议`, `拼多多推广趋势建议`, `拼多多每日趋势`, `拼多多推广日报`

```bash
# dry-run：不访问平台、不写结果文件
python3 run.py 拼多多每日降价建议 --simulate-rising --dry-run

# 真实只读 HTTP：默认分析全部投放中的推广，截止昨天
python3 run.py 拼多多每日降价建议 --notify

# 指定推广
python3 run.py workflow pdd_daily_trend_recommendation --promotion-id <推广ID>
```

## 业务目标

通过 9222 已登录态读取拼多多推广详情与逐日指标，整理最近 7 个完整自然日趋势。默认用最近 3 个完整日判断连续上涨，只生成目标 ROI 或日预算的保守降价建议，不自动修改平台。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析日期、阈值、推广 ID 与 dry-run 参数 |
| `fetch_promotions` | 通过 Ops-Cli HTTP 读取推广列表或详情 |
| `fetch_daily_stats` | 通过 Ops-Cli HTTP 读取逐日趋势 |
| `evaluate_daily_trends` | 纯业务规则判断连续趋势 |
| `build_notification_preview` | 生成通知预览，不直接发送 |
| `write_recommendation_artifact` | 写 JSON 建议产物并登记 Artifact |
| `collect_outputs` | 汇总建议、HTTP 命令和安全标记 |

## 默认建议规则

1. `bidType=1`、最近 3 日 ROI 严格连续上涨且总涨幅至少 5%，每天至少 1 单，最新 ROI 不低于当前 `targetRoi`：建议下调 `0.01`。
2. 最近 3 日花费严格连续上涨且总涨幅至少 5%，ROI 未改善，预算为有限值：建议日预算下调 10%，不低于 100 元。
3. 数据不足、趋势不连续或安全条件不满足：保持，不给出调价建议。

## 依赖能力

- `clients/ops_cli_client.py`：业务层调用 Ops-Cli 的唯一桥接。
- `ops --json pdd promotion detail/list/stats`：9222 动态登录态 HTTP 查询。
- `WorkflowRunner` 与 `Artifact`：step 运行记录和 JSON 建议产物。

## HTTP 与安全边界

- 数据读取统一走 `clients/ops_cli_client.py -> ops --json pdd promotion ...`。
- Ops-Cli 使用 9222 的动态登录态在同一已登录页面发起 HTTP 请求；不靠页面点击提交。
- workflow 不包含平台 URL、Cookie、Token、Selector、Playwright、CDP 或 SessionHub 逻辑。
- 输出中的 preview command 不含 `--execute`；`platform_write_performed` 固定为 `false`。
- dry-run 不调用 Ops-Cli、不访问平台、不写结果文件。

## Artifact

真实模式写入 `runtime/artifacts/pdd_daily_trend_recommendation/recommendation_YYYY-MM-DD_HHMMSS.json`，登记 `type=json / role=recommendation / platform=pdd`。

## Hermes 调用建议

✅ 可自动调用

该 workflow 只读平台数据并写本地 Artifact。`--notify` 只透出 `should_notify / notify_content`，由外层 watchdog 发送，不在 workflow 内直接触达外部系统。

## 相关文件

- `运营自动化工具/workflows/pdd_daily_trend_recommendation/`
- `运营自动化工具/tasks/pdd_daily_trend_recommendation.yaml`
- `Ops-Cli/src/ops_cli/platforms/pdd/`

<!-- AUTO-GENERATED:END -->
