---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: append_brush_orders
cn_name: "刷单表格登记"
platform: "local/jst"
hermes_auto: true
dry_run_cmd: "python3 run.py 刷单表格登记 --dry-run"
run_cmd: "python3 run.py 刷单表格登记"
triggers: ["append_brush_orders", "刷单表格登记", "追加刷单登记", "登记刷单表格", "获取刷单数据源", "微信刷单表格登记"]
---

# append_brush_orders — 刷单表格登记

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local/jst

## 中文名称

刷单表格登记

## 触发方式（触发词）

`append_brush_orders`, `刷单表格登记`, `追加刷单登记`, `登记刷单表格`, `获取刷单数据源`

```bash
# dry-run（安全预览）
python3 run.py workflow append_brush_orders --dry-run
```

中文兼容入口（`tasks/append_brush_orders.yaml` 直接映射本 workflow）：

```bash
python3 run.py 刷单表格登记 --dry-run
python3 run.py 刷单表格登记 昨天的
```

workflow 入口：

```bash
python3 run.py workflow append_brush_orders --dry-run
python3 run.py workflow append_brush_orders            # 真实追加 + 触发打标
```

支持参数（透传给复用逻辑）：`--work-dir`、`--source-dir`、`--product-file`、`--brush-product-file`、`--no-auto-fetch-wechat`、`--wechat-file-dir`、`--wechat-target-dir`、`--wechat-date`、`--print-skipped-wechat`、位置日期词（如 `昨天的`、`4月29`）、`--dry-run`。

## 业务目标

_详见 `01-工作流/append_brush_orders.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、`configure_paths` 配置路径 | 只配置 |
| `load_source_orders` | 检查源表目录是否已有 xlsx | 只读 |
| `validate_orders` | 校验聚水潭商品资料 / 刷手商品表存在 | 只读 |
| `append_to_register` | 整体编排同包 `appender.run()` 完成识别/去重/追加 | 只预览，不写登记表 |
| `collect_artifacts` | 汇总追加结果、最新订单号文件 | 只汇总 |

## 依赖能力

_详见 `01-工作流/append_brush_orders.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/append_brush_orders/`
- `运营自动化工具/tasks/append_brush_orders.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow append_brush_orders
# 安全预览（不写入/不发送）
python3 run.py workflow append_brush_orders --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/append_brush_orders/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
