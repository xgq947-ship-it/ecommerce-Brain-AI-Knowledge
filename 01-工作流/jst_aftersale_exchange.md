---
type: workflow
status: active
updated: 2026-09-29
source: ai-updated
workflow_id: jst_aftersale_exchange
cn_name: "聚水潭换货售后单"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py 售后换货 --order-no <线上订单号> --dry-run"
run_cmd: "python3 run.py 售后换货 --order-no <线上订单号> --execute --confirm-order-no <线上订单号>"
triggers: ["jst_aftersale_exchange", "聚水潭换货售后单", "聚水潭售后换货", "售后换货", "换货售后单", "创建换货售后单"]
---

# 聚水潭换货售后单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭换货售后单

## 触发方式（触发词）

`jst_aftersale_exchange`, `聚水潭换货售后单`, `聚水潭售后换货`, `售后换货`, `换货售后单`, `创建换货售后单`

```bash
# 预览（只读：定位订单、列出已有售后单、生成提交预览）
python3 run.py 售后换货 --order-no <线上订单号> --dry-run

# 多商品订单指定商品 / 数量 / 原因
python3 run.py 售后换货 --order-no <线上订单号> --sku-code <商品编码> --qty 1 --question-type 质量问题 --remark "不通电 换新"

# 真实创建（二次确认订单号，不可逆）
python3 run.py 售后换货 --order-no <线上订单号> --execute --confirm-order-no <线上订单号>
```

## 业务目标

发货后客户要换货时，在聚水潭订单上创建一张**换货售后单**（退货行 + 换货行）；默认勾选「创建并确认售后单」，确认后聚水潭立即派生一张带「换货」标签的新订单去发新货。替代手工在订单列表右键「创建售后单」→ 选换货 → 选商品 → 填问题类型 → 确定。

与 `jst_order_exchange_resend --mode exchange` 是两件事：后者改**订单内的商品**（订单列表 `ChangeBatchItem`，未发货/刚下单时用）；本 workflow 走**发货后售后换货**（新增售后单 + 新发货订单）。中文入口分开：「聚水潭换货 / 订单换货」仍指向旧 workflow，「售后换货 / 换货售后单」指向本 workflow。

## 判定口径

| 项 | 规则 |
|---|---|
| 换货范围 | v1 只换同款（换货行取订单原商品）；换成其它 SKU 走商品库选择器，尚未抓取，不支持 |
| 商品选择 | 单商品订单默认选该行；多商品订单必须传 `--sku-code`；组合 / 非普通商品拒绝自动处理 |
| 订单定位 | 按线上订单号定位内部单号；同 so_id 的「换货订单 / 补发订单」衍生单自动排除，仍多条则要求 `--internal-order-id` |
| 金额 | 数量 × 订单单价；退货金额 = 换货金额；收货信息留空 = 沿用原单地址 |
| 重复换货 | 订单已有换货记录时聚水潭二次确认；默认不强制（失败并回显提示），仅显式 `--allow-duplicate` 才重发 |

## 参数规则

| 参数 | 规则 |
|------|------|
| `--order-no` | 线上订单号或聚水潭内部单号（必填；兼容 `--order-id`） |
| `--internal-order-id` | 内部单号（订单号命中多条非衍生订单时指定） |
| `--sku-code` | 要换的商品编码（多商品订单必填；只支持换同款） |
| `--qty` | 换货数量，默认 1，不得超过订单数量 |
| `--question-type` | 售后问题类型，默认「质量问题」，须在页面候选项内 |
| `--remark` | 售后单备注 |
| `--warehouse-id` | 退货仓库 id，默认取页面默认仓 |
| `--no-auto-confirm` | 只创建待确认售后单，不立即派生换货新订单 |
| `--allow-duplicate` | 订单已有换货记录时仍创建（重复换货 = 重复发货，慎用） |
| `--execute` / `--confirm-order-no` | 真实创建必须同时传入，且确认订单号等于 `--order-no` |
| `--dry-run` | 干跑：只预览，不创建 |

## 执行流程（Steps）

1. check_inputs — 校验参数；`--execute` 必须配 `--confirm-order-no` 且一致
2. preview — 调 `ops jst aftersale exchange preview`（只读：定位订单、列出已有售后单、取页面默认仓与问题类型、生成换货明细、组装提交载荷；dry-run 下平台不可达则 skip）
3. submit — 调 `ops jst aftersale exchange submit --execute`（dry-run / 未传 `--execute` 一律跳过；提交后复查新增售后单）
4. collect_outputs — 汇总 `final_payload`、新单号与复查结果

## 依赖能力

- `Ops-Cli` 的 `ops jst aftersale exchange preview` / `submit`
- 聚水潭 `order_list` 场景（复用会话；订单列表定位 + `pickasbyoid.aspx` / `asv2.aspx` / `asv2_item.aspx` 售后创建页，回调 `AddReturns` / `Confirm`）
- 纯 HTTP，不依赖 9222 浏览器；提交阶段不做登录失效重试（不可逆），只读阶段可刷新会话重试一次

## 相关文件

- `运营自动化工具/workflows/jst_aftersale_exchange/`
- `运营自动化工具/tasks/jst_aftersale_exchange.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/aftersale_exchange.py`
- `Ops-Cli/tests/fixtures/jst_aftersale_exchange_har.json`（真实提交载荷金标准，测试逐字节比对）

## 输出

- preview：`final_payload`（退货 / 换货明细、金额、退货仓、问题类型）、`existing_aftersales`、`active_exchange_records`、`duplicate_risk`、`warnings`
- submit：`submitted`、`change_new_order_id`（派生的换货新订单）、`created_as_id`、`created_aftersales`（提交前后售后单差集）、`verified`；被二次确认拦下时 `submitted=false` 且 `pending_confirmation` 回显提示
- 无本地文件产物，Artifact 记为 skipped

## 已知问题

- `isforce=true` 重发的请求/响应不在 HAR 中，但有结果佐证（Confirm 返回二次确认提示约 2 秒后即生成新售后单与换货订单）；未验证的只是重发响应里的字段名（`ChangeNewOrderId` / `as_id`），首次真实使用 `--allow-duplicate` 请核对输出与聚水潭界面一致
- 若「平台先线上下载换货申请、客服再手工建单」是常态，二次确认提示几乎每单出现：应先确认处理哪张单，不要习惯性加 `--allow-duplicate`；`preview` 的 `warnings` 会点出线上下载的换货单
- 提交阶段失败一律不可重试：`EXCHANGE_SUBMIT_UNCERTAIN`（状态未知，先去聚水潭核对）/ `EXCHANGE_SUBMIT_REJECTED`（明确被拒），外层不会自动重跑
- 只支持换同款；换成别的 SKU、修改收货地址均未支持
- 订单不是已发货状态时只给出 warning，不拦截，以聚水潭服务端校验为准
- 写操作不可逆：默认 dry-run / 无 `--execute` 只预览

<!-- AUTO-GENERATED:END -->
