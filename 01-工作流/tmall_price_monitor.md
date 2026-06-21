---
type: workflow
status: active
platform: local
updated: 2026-06-21
source: auto-generated
workflow_id: tmall_price_monitor
hermes_auto: false
---

# 天猫商品价格监控 (`tmall_price_monitor`)

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

天猫商品价格监控

## 触发方式（触发词）

`tmall_price_monitor`, `天猫商品价格监控`, `天猫价格监控`, `天猫控价监控`, `商品控价监控`

```bash
# dry-run（安全预览）
python3 run.py workflow tmall_price_monitor --dry-run
```



## 业务目标

_详见 `01-工作流/tmall_price_monitor.md` 人工描述区域_

## 执行流程（Steps）

| step | 说明 |
|---|---|
| `check_inputs` | 解析参数、读取控价表、汇总待检商品及控价 |
| `fetch_realtime_prices` | 调 `ops tmall price get` 单次抓取全部商品实时价格 |
| `compare_prices` | 按 `item_id` 对齐返回行，做控价对比、差价、状态判定 |
| `write_outputs` | 写出 Excel 与 JSON，记录 Artifact |
| `collect_outputs` | 汇总最终结果 |

## 依赖能力

_详见 `01-工作流/tmall_price_monitor.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmall_price_monitor/`
- `运营自动化工具/tasks/tmall_price_monitor/task.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow tmall_price_monitor --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmall_price_monitor/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
