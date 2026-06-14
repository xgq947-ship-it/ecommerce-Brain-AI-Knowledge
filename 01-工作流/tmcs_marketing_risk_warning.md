---
type: workflow
status: active
updated: 2026-06-10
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

tmcs

## 中文名称

猫超营销端风险预警数值读取

## 触发方式（触发词）

`猫超营销风险预警`, `天猫超市营销风险预警`, `营销端风险预警`, `猫超风险预警`, `风险预警数值`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_marketing_risk_warning --dry-run
```

## 业务目标

读取「天猫超市 → 营销 →（新）营销活动中心 → 风险预警（N）」中的预警数值并输出。
页面显示「风险预警（0）」输出 0，「风险预警（3）」输出 3。只读取、只输出，不处理、不关闭预警。

## 执行流程（Steps）

| step | 行为 | dry-run 行为 |
|---|---|---|
| `check_inputs` | 解析 `--dry-run` 参数 | 同实模式 |
| `fetch_risk_warning_count` | 调 `ops --json tmcs marketing risk-warning count` | 透传 `--dry-run`，Ops-Cli 返回 simulated=true、risk_warning_count=0 |
| `collect_outputs` | 汇总 `risk_warning_count / label_text / source`，写入 runtime | 标记 `dry_run=true, simulated=true`，不写入、不处理预警 |

## 依赖能力

- Ops-Cli `tmcs marketing risk-warning count`（capability `tmcs.marketing.risk-warning.count`，scene `tmall_chaoshi/marketing_risk_warning_count`）

## 相关文件

- `运营自动化工具/workflows/tmcs_marketing_risk_warning/`
- `运营自动化工具/tasks/tmcs_marketing_risk_warning.yaml`
- `Ops-Cli/src/ops_cli/platforms/tmcs/marketing.py`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接读取并输出风险预警数值，无需追问参数。

```bash
# 直接执行（真实读取）
python3 run.py workflow tmcs_marketing_risk_warning
# 安全预览（不访问页面/不写入）
python3 run.py workflow tmcs_marketing_risk_warning --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_marketing_risk_warning/steps.py` 中添加新 step
- 营销活动中心页面访问、风险预警文本读取均在 Ops-Cli `marketing.py`，禁止在 workflow 层写平台 URL / Cookie / Token / Selector / Playwright / CDP
- 必须支持 `--dry-run`，dry-run 透传给 Ops-Cli，返回 simulated 结果
- 营销活动中心 frameUrl 可能随平台改版变化；真实读取报 `RISK_WARNING_COUNT_NOT_FOUND` 时需人工核对入口或沉淀 scene

<!-- AUTO-GENERATED:END -->
