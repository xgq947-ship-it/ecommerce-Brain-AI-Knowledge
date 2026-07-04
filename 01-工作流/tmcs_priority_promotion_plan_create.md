---
type: workflow
status: active
updated: 2026-06-13
source: ai-updated
workflow_id: tmcs_priority_promotion_plan_create
cn_name: "猫超优先推广自动建计划"
platform: "tmcs"
hermes_auto: false
dry_run_cmd: "python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --dry-run"
run_cmd: "python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --execute"
triggers: ["tmcs_priority_promotion_plan_create", "猫超优先推广自动建计划", "猫超推广清单自动建计划", "优先推广商品建计划", "猫超智多星批量建计划"]
---

# 猫超优先推广自动建计划

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超优先推广自动建计划

## 触发方式（触发词）

`猫超优先推广自动建计划`、`猫超推广清单自动建计划`、`优先推广商品建计划`、`猫超智多星批量建计划`

```bash
python3 run.py workflow tmcs_priority_promotion_plan_create --month 2026-05 --daily-budget 100 --dry-run
python3 run.py 猫超优先推广自动建计划 --month 2026-05 --daily-budget 100 --dry-run
python3 run.py workflow tmcs_priority_promotion_plan_create --month 2026-05 --daily-budget 100 --execute
```

## 业务目标

读取 `猫超推广清单_<month>.xlsx` 的优先推广段，过滤已在 `正在推广商品列表.xlsx` 中的商品，批量调用 `tmcs_zdx_fullsite_plan_create` 创建智多星全站推广计划；真实创建成功后把成功商品回写 `正在推广商品列表.xlsx`。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验月份、预算、dry-run/execute、输出路径和 limit |
| `load_priority_promotion_list` | 读取优先推广清单；必要时可先生成源文件 |
| `load_active_promotion_list` | 读取正在推广商品列表 |
| `filter_not_active` | 过滤已在推广中的店铺款式编码 |
| `resolve_item_ids_for_plan` | 优先用源文件字段，否则回退到猫超商品主表映射 `item_id` |
| `build_create_plan_payloads` | 组装子 workflow 调用参数 |
| `create_zdx_plans` | dry-run 只预览 payload；execute 才逐个调用 `tmcs_zdx_fullsite_plan_create` |
| `sync_active_promotion_list` | **真实创建成功后，把成功商品的店铺款式编码去重回写 `正在推广商品列表.xlsx`** |
| `write_outputs` | 按需写 JSON / XLSX / CSV |
| `collect_outputs` | 汇总成功、跳过和待创建列表；若存在子计划创建失败，最终 workflow 标记为 failed |

## 依赖能力

- `tmcs_zdx_fullsite_plan_create`
- `openpyxl`
- `猫超推广清单_<month>.xlsx`
- `正在推广商品列表.xlsx`
- 猫超商品主数据映射

## 相关文件

- `运营自动化工具/workflows/tmcs_priority_promotion_plan_create/`
- `运营自动化工具/tasks/tmcs_priority_promotion_plan_create.yaml`
- `运营自动化工具/tasks/tmcs_priority_promotion_plan_create.yaml`

## 输入

- `--month`
- `--daily-budget`
- `--execute`
- `--dry-run`
- `--limit`

## 输出

- `priority_items`
- `skipped_items`
- `to_create_items`
- `plan_payloads`
- 可选 JSON / XLSX / CSV 产物
- 回写后的 `正在推广商品列表.xlsx`（仅 `--execute` 且真实创建成功时）

## dry-run 规则

- 默认 dry-run；没有 `--execute` 绝不真实创建。
- dry-run 只输出预览（不直连平台、不调用真实创建、不写原始主数据）。
- 只有 `--execute` 且计划真实创建成功，才会回写 `正在推广商品列表.xlsx`，且只追加、不修改推广清单。
- 批量创建时允许先回写已成功创建的商品；但只要有任一子计划失败，最终 workflow 状态必须为 `failed`，避免自动化调度误判全成功。

## Hermes

优先使用 dry-run 先看待建计划清单；真实创建前必须确认月份、预算和计划名策略。

## Codex

真实创建动作继续复用 `tmcs_zdx_fullsite_plan_create`，不要在本 workflow 层直接写平台 URL、Cookie、Token、Selector；回写仅在创建成功后追加。跨 step 状态已收口到 workflow-local typed state，新增中间状态先补 dataclass 字段，不要散落 `ctx.state["key"]`。

## 已知问题

`item_id` 依赖源文件字段或猫超主表映射；若两边都缺失，会进入跳过列表。

## 下次优化

补充更细的过滤规则、批量失败重试和执行摘要输出。

<!-- AUTO-GENERATED:END -->
