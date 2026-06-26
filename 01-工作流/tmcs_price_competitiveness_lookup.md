---
type: workflow
status: active
platform: local
updated: 2026-06-27
source: auto-generated
workflow_id: tmcs_price_competitiveness_lookup
cn_name: "猫超价格竞争力查询"
hermes_auto: false
---

# 猫超价格竞争力查询 (`tmcs_price_competitiveness_lookup`)

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

猫超价格竞争力查询

## 触发方式（触发词）

`tmcs_price_competitiveness_lookup`, `猫超价格竞争力查询`, `天猫超市价格竞争力查询`, `商品价格竞争力查询`, `猫超价格力查询`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_price_competitiveness_lookup --dry-run
```



## 业务目标

_详见 `01-工作流/tmcs_price_competitiveness_lookup.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 校验商品编码（单个 / 批量） |
| `load_list` | 加载整张列表（当天缓存优先） |
| `match_codes` | 逐个精确匹配商品编码 |
| `collect_outputs` | 汇总存在 / 不存在 |

## 依赖能力

_详见 `01-工作流/tmcs_price_competitiveness_lookup.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_price_competitiveness_lookup/`
- `运营自动化工具/tasks/tmcs_price_competitiveness_lookup/task.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow tmcs_price_competitiveness_lookup --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_price_competitiveness_lookup/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
