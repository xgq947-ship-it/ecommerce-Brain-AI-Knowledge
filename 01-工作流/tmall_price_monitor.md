---
type: workflow
status: active
updated: 2026-06-27
source: auto-generated
workflow_id: tmall_price_monitor
cn_name: "天猫商品价格监控"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 天猫商品价格监控 --item-id 1006136614102 --dry-run"
run_cmd: "python3 run.py 天猫商品价格监控 --item-id 1006136614102"
triggers: ["tmall_price_monitor", "天猫商品价格监控", "天猫价格监控", "天猫控价监控", "商品控价监控"]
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
| `check_inputs` | 解析商品ID输入（单个/批量/CSV） |
| `resolve_control_prices` | 读猫超+聚水潭，匹配淘系控价（输出文件路径、各商品匹配状态、控价） |
| `fetch_realtime_prices` | 只对匹配到控价的商品调 `ops tmall price get` 抓实时价 |
| `compare_prices` | 控价对比、差价、状态判定 |
| `notify_login_if_needed` | 发现登录失效/滑块验证时只记录异常商品，不发送通知 |
| `write_outputs` | 写出 Excel 与 JSON，记录 Artifact |
| `collect_outputs` | 汇总最终结果 |

## 依赖能力

_详见 `01-工作流/tmall_price_monitor.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmall_price_monitor/`
- `运营自动化工具/tasks/tmall_price_monitor/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmall_price_monitor
# 安全预览（不写入/不发送）
python3 run.py workflow tmall_price_monitor --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmall_price_monitor/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
