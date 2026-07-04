---
type: workflow
status: active
platform: tmcs
updated: 2026-07-04
source: auto-generated
workflow_id: tmcs_inventory_adjust
cn_name: "猫超商品库存修改"
hermes_auto: false
dry_run_cmd: "python3 run.py 猫超库存修改 --action increase --sku-adjust 6247519890565:50 --dry-run"
run_cmd: "python3 run.py 猫超库存修改 --action increase --sku-adjust 6247519890565:50 --execute"
triggers: ["tmcs_inventory_adjust", "猫超库存修改", "猫超库存调整", "猫超商品库存调整", "天猫超市库存修改", "天猫超市库存调整"]
---

# 猫超商品库存修改 (`tmcs_inventory_adjust`)

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超商品库存修改

## 触发方式（触发词）

`tmcs_inventory_adjust`, `猫超库存修改`, `猫超库存调整`, `猫超商品库存调整`, `天猫超市库存修改`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_inventory_adjust --dry-run
```

```bash
python3 run.py workflow tmcs_inventory_adjust --action increase --sku-adjust 6247519890565:50 --dry-run
python3 run.py workflow tmcs_inventory_adjust --action increase --sku-adjust 6247519890565:50
python3 run.py workflow tmcs_inventory_adjust --action increase --sku-adjust 6247519890565:50 --execute
python3 run.py 猫超库存修改 --action decrease --sku-id 6247519890565 --quantity 10
python3 run.py 猫超库存修改 --action clear --sku-id 6247519890565 --execute
```

## 业务目标

_详见 `01-工作流/tmcs_inventory_adjust.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|---|---|---|
| `check_inputs` | 解析 action、SKU、仓库与 execute 开关 | 只校验 |
| `build_adjust_plan` | 生成 Ops-Cli 调用计划 | 即使传了 `--execute` 也不会包含提交动作 |
| `run_inventory_adjust` | 调用 `ops --json tmcs inventory adjust` | 跳过，不调用 Ops-Cli |
| `collect_outputs` | 汇总提交状态、调整数量和 context artifact | 只汇总 |

## 依赖能力

_详见 `01-工作流/tmcs_inventory_adjust.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_inventory_adjust/`
- `运营自动化工具/tasks/tmcs_inventory_adjust.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow tmcs_inventory_adjust --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_inventory_adjust/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
