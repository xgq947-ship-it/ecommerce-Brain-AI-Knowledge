---
type: workflow
status: active
updated: 2026-06-20
source: auto-generated
workflow_id: tmcs_fulfillment_watch
cn_name: "猫超物流履约监控"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超履约监控 --dry-run"
run_cmd: "python3 run.py 猫超履约监控 --notify"
triggers: ["tmcs_fulfillment_watch", "猫超履约监控", "天猫超市履约监控", "猫超物流履约", "猫超商家仓履约", "商家仓履约监控"]
---

# tmcs_fulfillment_watch — 猫超物流履约监控

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超物流履约监控

## 触发方式（触发词）

`猫超履约监控`, `天猫超市履约监控`, `猫超物流履约`, `猫超商家仓履约`, `商家仓履约监控`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_fulfillment_watch --dry-run
```

```bash
python3 run.py workflow tmcs_fulfillment_watch --dry-run
python3 run.py workflow tmcs_fulfillment_watch --warning-margin 2 --dry-run
python3 run.py workflow tmcs_fulfillment_watch --simulate-risk --dry-run        # 预览预警文案
python3 run.py 猫超履约监控 --dry-run
python3 run.py 猫超履约监控 --warning-margin 2 --dry-run
```

## 业务目标

_详见 `01-工作流/tmcs_fulfillment_watch.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析参数 |
| `fetch_fulfillment_overview` | 拉取履约数据概览 |
| `evaluate_metrics` | 判断指标与接近预警 |
| `build_warning_message` | 生成预警信息 |
| `notify_if_needed` | 按需通知（预览） |
| `collect_outputs` | 收集结果 |

## 依赖能力

_详见 `01-工作流/tmcs_fulfillment_watch.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_fulfillment_watch/`
- `运营自动化工具/tasks/tmcs_fulfillment_watch.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmcs_fulfillment_watch
# 安全预览（不写入/不发送）
python3 run.py workflow tmcs_fulfillment_watch --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_fulfillment_watch/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
