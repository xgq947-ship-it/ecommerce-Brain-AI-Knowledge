---
type: workflow
status: active
updated: 2026-06-20
source: auto-generated
workflow_id: jst_order_exchange_resend
cn_name: "聚水潭订单换货补发"
platform: "jst"
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --dry-run"
run_cmd: "需 `--execute --confirm-order-no`"
triggers: ["jst_order_exchange_resend", "聚水潭订单换货补发", "聚水潭补发", "聚水潭换货", "订单补发", "订单换货"]
---

# jst_order_exchange_resend — 聚水潭订单换货补发

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

聚水潭订单换货补发

## 触发方式（触发词）

`jst_order_exchange_resend`, `聚水潭订单换货补发`, `聚水潭补发`, `聚水潭换货`, `订单补发`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_order_exchange_resend --dry-run
```



## 业务目标

_详见 `01-工作流/jst_order_exchange_resend.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 | dry-run 行为 |
|------|------|------------|
| check_inputs | 校验 order_no、mode、execute、confirm_order_no、qty | 正常运行（纯校验） |
| inspect_existing_capabilities | 复用订单查询能力（只读 preview）解析订单与资格 | 平台不可达时 skip |
| learn_or_preview_flow | --learn-only 时用 9222 Chrome 探索换货/补发入口并截图；否则沿用 preview | 探索失败时 skip |
| validate_eligibility | 订单存在、状态允许、商品匹配，否则停止 | 无 preview 数据时 skip |
| submit_if_execute | 仅 --execute 且确认订单号一致时提交 | 直接跳过，绝不调用 --execute |
| collect_outputs | 汇总 submitted / final_payload / 截图 / 探索步骤 | 正常运行 |

## 依赖能力

_详见 `01-工作流/jst_order_exchange_resend.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_order_exchange_resend/`
- `运营自动化工具/tasks/jst_order_exchange_resend.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow jst_order_exchange_resend --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_order_exchange_resend/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
