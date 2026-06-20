---
type: workflow
status: active
platform: local
updated: 2026-06-20
source: auto-generated
workflow_id: tmcs_product_code_lookup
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
