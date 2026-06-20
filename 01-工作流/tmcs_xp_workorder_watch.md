---
type: workflow
status: active
updated: 2026-06-20
source: auto-generated
workflow_id: tmcs_xp_workorder_watch
cn_name: "猫超XP工单监控"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超工单监控 --dry-run"
run_cmd: "python3 run.py 猫超工单监控"
triggers: ["tmcs_xp_workorder_watch", "猫超工单监控", "XP工单监控", "猫超XP工单数量", "猫超工单数量"]
---

# tmcs_xp_workorder_watch — 猫超 XP 工单监控

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超 XP 工单数量监控

## 触发方式（触发词）

`猫超工单监控`, `XP工单监控`, `猫超XP工单数量`, `猫超工单数量`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_xp_workorder_watch --dry-run
```



## 业务目标

_详见 `01-工作流/tmcs_xp_workorder_watch.md` 人工描述区域_

## 执行流程（Steps）

| step | 行为 | dry-run 行为 |
|---|---|---|
| `check_inputs` | 解析 `--threshold/--dry-run/--notify` | 同实模式 |
| `fetch_workorder_count` | 调 `ops --json tmcs xp-workorder count` | 透传 `--dry-run`，Ops-Cli 返回 simulated=true、count=0 |
| `evaluate_threshold` | 计算 `exceeded = count > threshold`，生成中文文案 | 同实模式（基于模拟数量） |
| `collect_outputs` | 汇总最终输出 | 标记 `dry_run=true, simulated=true`；notification 只返回委托状态，不真实发送 |

## 依赖能力

_详见 `01-工作流/tmcs_xp_workorder_watch.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_xp_workorder_watch/`
- `运营自动化工具/tasks/tmcs_xp_workorder_watch.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmcs_xp_workorder_watch
# 安全预览（不写入/不发送）
python3 run.py workflow tmcs_xp_workorder_watch --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_xp_workorder_watch/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
