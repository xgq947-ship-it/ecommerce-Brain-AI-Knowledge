---
type: workflow
status: active
updated: 2026-09-04
source: ai-updated
workflow_id: pdd_promotion_breakeven
cn_name: "拼多多推广保本测算"
platform: "local"
hermes_auto: false
dry_run_cmd: "python3 run.py 拼多多推广保本测算 --price 111 --cost 55 --refund-rate 0.5 --dry-run"
run_cmd: "python3 run.py 拼多多推广保本测算 --price 111 --cost 55 --refund-rate 0.5"
triggers: ["pdd_promotion_breakeven", "拼多多推广保本测算", "拼多多保本测算", "推广保本测算"]
---

# pdd_promotion_breakeven — 拼多多推广保本测算

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

拼多多推广保本测算

## 触发方式（触发词）

`pdd_promotion_breakeven`, `拼多多推广保本测算`, `拼多多保本测算`, `推广保本测算`

```bash
# dry-run（安全预览）
python3 run.py workflow pdd_promotion_breakeven --price 111 --cost 55 --refund-rate 0.5 --dry-run
```

```bash
python3 run.py 拼多多推广保本测算 --price 111 --cost 55 --refund-rate 0.5 --dry-run
python3 run.py workflow pdd_promotion_breakeven --price 149 --cost 89 --refund-rate 0.55 --fixed-fee-rate 0.206
python3 run.py workflow pdd_promotion_breakeven --price 111 --cost 55 --refund-rate 0.5 --output "/Users/dasheng/Desktop/保本测算.xlsx"
```

## 业务目标

复刻《拼多多推广保本测算_优化版》表格 ② 最终要看的结果两列：给定产品成本、销售均价、预估成功退款率、店铺固定费用比例，算出每成交一单（已扣退款）推广费的保本上限，以及留出目标利润后的推广花费线。

- `扣退后的每笔推广净成交保本花费`（H）= 销售均价 ×（毛利率 − 店铺固定费用比例）× 未退款率
- `留利润后净成交推广花费`（I）= 销售均价 ×（毛利率 − 店铺固定费用比例 − 留利润率）× 未退款率
- 其中 `毛利率 = 1 − 成本 ÷ 销售均价`，`未退款率 = 1 − 预估成功退款率`

## 输入区（对应表格 D/E/F/G）

| 参数 | 表格列 | 含义 | 必填 | 默认 |
|---|---|---|---|---|
| `--cost` | D | 产品成本（含仓储费用） | 是 | — |
| `--price` | E | 销售均价 | 是 | — |
| `--refund-rate` | F | 预估成功退款率（小数） | 是 | — |
| `--fixed-fee-rate` | G | 店铺固定费用比例（小数） | 否 | 0.206（20.6%） |
| `--profit-reserve-rate` | — | 留利润率（小数） | 否 | 0.05（5%） |

比例统一用小数口径（0.206 表示 20.6%），填入 ≥ 1 的值直接报错，避免百分号/小数混淆。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验必填参数并解析默认值（固定费用比例缺省 20.6%、留利润率缺省 5%） |
| `calculate_breakeven` | 计算保本 / 留利润推广花费（数值非法在此 step 报错） |
| `collect_outputs` | 汇总结果与产物 |

## 输出

- `扣退后的每笔推广净成交保本花费`、`留利润后净成交推广花费`（保留 2 位小数）
- `outputs.display` 提供带 `¥` 的展示串
- 另透出产品毛利率、扣固定费用后毛利率、未退款率等中间量便于核对
- `warnings`：无保本空间（K≤0）或无法留出目标利润（K≤留利润率）时提示，负值原样返回

## 依赖能力

纯本地算术，不请求任何平台、不读主数据 Excel、不发通知。指定 `--output` 时可写 `.json` / `.xlsx`。

## 相关文件

- `运营自动化工具/workflows/pdd_promotion_breakeven/`
- `运营自动化工具/tasks/pdd_promotion_breakeven/task.yaml`

## 校验样例（golden row）

成本 55 / 均价 111 / 退款率 0.5 / 固定费用比例 0.206 → H = ¥16.57，I = ¥13.79。

## Hermes 调用建议

⚠️ 需确认：必须带上 `--price` / `--cost` / `--refund-rate` 三个必填参数，无默认值，Hermes 不应无参数自动执行；`--fixed-fee-rate` 缺省按 20.6%。

```bash
python3 run.py workflow pdd_promotion_breakeven --price 111 --cost 55 --refund-rate 0.5
python3 run.py workflow pdd_promotion_breakeven --price 111 --cost 55 --refund-rate 0.5 --dry-run
```

## Codex 开发建议

- 计算逻辑集中在 `workflows/pdd_promotion_breakeven/breakeven_calculator.py`，step handler 只做编排
- 禁止在此 workflow 层请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`：dry-run 完成计算但不落盘 `--output`
- 前身 `tmcs_sku_roi` 已归档，其 `excel_lookup.py` / `roi_calculator.py` 仍供 `tmcs_zdx_fullsite_plan_create` 复用，勿删

<!-- AUTO-GENERATED:END -->
