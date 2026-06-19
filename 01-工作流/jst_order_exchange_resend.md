---
type: workflow
status: active
updated: 2026-06-19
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

jst

## 中文名称

聚水潭订单换货补发

## 触发方式（触发词）

`jst_order_exchange_resend`, `聚水潭订单换货补发`, `聚水潭补发`, `聚水潭换货`, `订单补发`, `订单换货`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --dry-run
```

## 业务目标

根据指定订单号，在聚水潭中定位订单并执行换货 / 补发流程。封装 Ops-Cli 能力
`ops jst order exchange-resend`（learn / preview / submit）：preview 复用订单查询能力解析订单与资格，
learn 用 9222 Chrome 探索「售后 / 换货 / 补发」入口并截图，submit 仅在显式确认下尝试提交。

## 执行流程（Steps）

| Step | 说明 | dry-run 行为 |
|------|------|------------|
| check_inputs | 校验 order_no、mode、execute、confirm_order_no、qty | 正常运行（纯校验） |
| inspect_existing_capabilities | 复用订单查询能力（只读 preview）解析订单与资格 | 平台不可达时 skip |
| learn_or_preview_flow | --learn-only 时用 9222 Chrome 探索换货/补发入口并截图；否则沿用 preview | 探索失败时 skip |
| validate_eligibility | 订单存在、状态允许、商品匹配，否则停止 | 无 preview 数据时 skip |
| submit_if_execute | 仅 --execute 且确认订单号一致时提交 | 直接跳过，绝不调用 --execute |
| collect_outputs | 汇总 submitted / final_payload / 截图 / 探索步骤 | 正常运行 |

## 参数

- `--order-no`：必填，聚水潭订单号 / 线上订单号
- `--mode`：必填，`resend`=补发 / `exchange`=换货
- `--reason` / `--remark`：可选，原因 / 备注
- `--sku-code`：可选，指定补发/换货商品编码（传入则校验是否在订单中）
- `--qty`：数量，默认 1
- `--dry-run`：只预览，不提交
- `--execute`：真实执行必须显式传入
- `--confirm-order-no`：真实执行二次确认，必须等于 `--order-no`
- `--learn-only`：只探索页面并截图，不提交（与 `--execute` 互斥）
- `--screenshot-dir`：探索截图保存目录

## 依赖能力

- `ops jst order exchange-resend learn`（jst.order.exchange-resend.learn）
- `ops jst order exchange-resend preview`（jst.order.exchange-resend.preview）
- `ops jst order exchange-resend submit`（jst.order.exchange-resend.submit）

## 相关文件

- `运营自动化工具/workflows/jst_order_exchange_resend/`
- `运营自动化工具/tasks/jst_order_exchange_resend.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/exchange_resend.py`

## Hermes 调用建议

⚠️ 不建议自动调用：涉及订单售后写操作，必须人工提供订单号并二次确认。

```bash
# 安全预览（不写入/不提交）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --dry-run
# 探索页面入口（截图 + 候选步骤，绝不提交）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --learn-only --dry-run
# 真实执行（二次确认）
python3 run.py workflow jst_order_exchange_resend --order-no 订单号 --mode resend --execute --confirm-order-no 订单号
```

## 安全护栏

- 默认 dry-run，不真实提交；没有 `--execute` 绝不点击最终确认。
- `--execute` 必须配 `--confirm-order-no` 且等于 `--order-no`。
- 换货 / 补发页面路径尚未「学习并人工确认」，因此即使 `--execute`，submit 也只输出
  `final_payload` 并停在待确认（`submitted=false`），不点击任何不可逆按钮。需先 `--learn-only`
  探索、人工核对、固化 `Ops-Cli/data/jst/order_exchange_resend_template.json`（`confirmed=true`）后才会真正提交。
- 找不到订单 / 状态不允许 / 商品不匹配时停止。

## Codex 开发建议

- 平台细节（页面探索、Selector、9222 Chrome、Cookie、URL）只在 `Ops-Cli/.../jst/exchange_resend.py`
- workflow 层只做参数校验、调用 Ops-Cli、收集结果，禁止出现平台 URL / Cookie / Token / Selector / Playwright / CDP
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
