---
type: workflow
status: active
platform: local
updated: 2026-06-22
source: auto-generated
workflow_id: tmcs_product_code_lookup
cn_name: "猫超商品编码查询"
hermes_auto: false
---

# 猫超商品编码查询 (`tmcs_product_code_lookup`)

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

猫超商品编码查询

## 触发方式（触发词）

`tmcs_product_code_lookup`, `猫超商品编码查询`, `查询猫超商品编码`, `商品型号查猫超编码`, `型号查商品编码`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_product_code_lookup --dry-run
```



## 业务目标

_详见 `01-工作流/tmcs_product_code_lookup.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验输入与文件 |
| `load_tmcs_products` | 读取猫超商品列表并筛选上架 |
| `fuzzy_match_products` | 型号模糊匹配 |
| `collect_outputs` | 汇总结果与产物 |

## 依赖能力

_详见 `01-工作流/tmcs_product_code_lookup.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_product_code_lookup/`
- `运营自动化工具/tasks/tmcs_product_code_lookup/task.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow tmcs_product_code_lookup --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_product_code_lookup/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_

## 业务目标

输入商品型号（可选品牌），从**本地**猫超商品列表主数据中筛选上架商品，按型号/条码/SKU编码/商品名称做模糊匹配，输出对应的**猫超商品编码**。纯本地 Excel 只读查询：不请求猫超/聚水潭后台，不修改原始 Excel。

## 参数

| 参数 | 必填 | 默认 | 说明 |
|---|---|---|---|
| `--model` | 是 | — | 商品型号或型号关键词 |
| `--brand` | 否 | 无 | 品牌，命中时先按品牌过滤 |
| `--source-file` | 否 | 主数据「猫超商品列表导出 (最新）.xlsx」 | 自定义数据源 |
| `--limit` | 否 | 10 | 最多返回结果数 |
| `--min-score` | 否 | 0.5 | 最低匹配分数（0~1） |
| `--by-sku` | 否 | — | 退回 SKU 粒度，列出同一商品编码下的每个 SKU |
| `--output` | 否 | 无 | 输出结果文件（`.json` 或 `.xlsx`） |
| `--dry-run` | 否 | — | 安全预览，不写出文件 |

## 去重行为

**默认按猫超商品编码去重**：同一商品编码只保留匹配分最高的一条，一个商品编码挂多个 SKU 时不会重复出现（这是「查商品编码」的默认诉求）。需要看每个 SKU 明细时加 `--by-sku`。输出顶层 `dedupe_by` 字段标明当前粒度（`product_code` / `sku`）。

## 字段识别

数据源里没有独立的「产品型号」列，型号信息主要落在「条码」（如 `SUZBHLYZHH502`）与「商品名称」上，因此型号匹配会回退到这些字段；品牌取自「淘系品牌名称 / 自营品牌名称」。必需字段（商品上下架状态 / 商品编码 / SKU编码 / 条码 / 商品名称）缺失时直接报缺失字段，不硬猜。

## 示例

```bash
# 查苏泊尔足疗机 H5（默认按商品编码去重）
python3 run.py 猫超商品编码查询 --brand "苏泊尔" --model "H5"
# 看同一商品编码下每个 SKU 明细
python3 run.py 猫超商品编码查询 --brand "苏泊尔" --model "H5" --by-sku
```
