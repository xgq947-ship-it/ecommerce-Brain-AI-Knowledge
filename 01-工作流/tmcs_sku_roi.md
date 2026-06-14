---
type: workflow
status: active
updated: 2026-06-05
source: auto-generated
workflow_id: tmcs_sku_roi
cn_name: "猫超单品ROI测算"
platform: "local"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超单品ROI测算 --sku-code XXX --dry-run"
run_cmd: "python3 run.py 猫超单品ROI测算 --sku-code XXX"
triggers: ["tmcs_sku_roi", "猫超单品ROI测算"]
---

# tmcs_sku_roi — 猫超单品 ROI 测算

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

猫超单品ROI测算

## 触发方式（触发词）

`tmcs_sku_roi`, `猫超单品ROI测算`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_sku_roi --dry-run
```

```bash
python3 run.py workflow tmcs_sku_roi --sku-code AUXAMUZ8102R01 --dry-run
python3 run.py workflow tmcs_sku_roi --product-code 762065566026 --dry-run
python3 run.py 猫超单品ROI测算 --sku-code AUXAMUZ8102R01 --dry-run
python3 run.py workflow tmcs_sku_roi --sku-code AUXAMUZ8102R01 --output "/Users/dasheng/Desktop/roi_result.xlsx"
```

## 业务目标

_详见 `01-工作流/tmcs_sku_roi.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验输入与文件 |
| `lookup_tmcs_barcode` | 查询猫超条码 |
| `lookup_jst_product` | 查询聚水潭商品 |
| `calculate_roi` | 计算ROI |
| `collect_outputs` | 汇总结果与产物 |

## 依赖能力

_详见 `01-工作流/tmcs_sku_roi.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_sku_roi/`
- `运营自动化工具/tasks/tmcs_sku_roi/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmcs_sku_roi
# 安全预览（不写入/不发送）
python3 run.py workflow tmcs_sku_roi --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_sku_roi/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
