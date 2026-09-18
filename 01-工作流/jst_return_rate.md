---
type: workflow
status: active
updated: 2026-09-18
source: ai-updated
workflow_id: jst_return_rate
cn_name: "聚水潭退货率统计"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py 计算退货率 --sku SUAMZKBL901,SUAMZKBL801,SUAMZKBL701 --shop suborpdd --dry-run"
run_cmd: "python3 run.py 计算退货率 --sku SUAMZKBL901,SUAMZKBL801,SUAMZKBL701 --shop suborpdd"
triggers: ["jst_return_rate", "计算退货率", "退货率统计", "聚水潭退货率", "商品退货率", "查退货率"]
---

# jst_return_rate — 聚水潭退货率统计

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭退货率统计

## 触发方式（触发词）

`jst_return_rate`, `计算退货率`, `退货率统计`, `聚水潭退货率`, `商品退货率`, `查退货率`

```bash
# 本月（默认 1 号 ~ 今天）
python3 run.py 计算退货率 --sku SUAMZKBL901,SUAMZKBL801,SUAMZKBL701 --shop suborpdd

# 指定下单时间区间
python3 run.py 计算退货率 --sku SUAMZKBL901,SUAMZKBL801,SUAMZKBL701 --shop suborpdd --begin 2026-08-01 --end 2026-08-17

# dry-run
python3 run.py workflow jst_return_rate --sku SUAMZKBL901 --shop suborpdd --dry-run
```

## 业务目标

替代手工「订单页组合查询 → 导出订单 → Excel 筛订单退款金额 → 计算器」流程：
按下单时间 + 商品编码 + 店铺统计已发货订单的退货率，输出总体与按商品编码的退货率及订单明细 xlsx。

## 判定口径

| 项 | 规则 |
|---|---|
| 分母 | 下单时间区间内、订单状态=已发货、指定店铺、包含任意指定商品编码的订单（多编码按内部单号去重） |
| 刷单 | 排除黑色标、黄色旗帜 |
| 退款金额 | 订单明细退款状态为「等待线上退款操作 / 退款成功」等的商品金额合计；「退款关闭」不算 |
| 退货 | 退款金额 ≥ 付款金额 × 50%（`--min-refund-ratio`）；低于阈值为部分退款，不计入 |
| 退货进度 | 订单备注含「(收)」= 已入库；否则 = 在退路上。两者都计入退货 |

## 参数规则

| 参数 | 规则 |
|------|------|
| `--sku` | 商品编码，逗号分隔或重复传入（必填）；组合装编码不自动展开，需要就显式传入 |
| `--shop` | 店铺 key / shop_id / 店铺名（必填，如 `suborpdd`） |
| `--begin` / `--end` | 下单时间 YYYY-MM-DD，默认本月 1 号 ~ 今天 |
| `--min-refund-ratio` | 退货判定阈值，默认 0.5 |
| `--output` | xlsx 路径（留空=runtime/artifacts/jst_return_rate/ 下自动命名） |
| `--dry-run` | 干跑，不落盘 |

## 执行流程（Steps）

1. check_inputs — 解析参数、补默认日期
2. fetch_orders — 调 `ops jst order return-rate`（只读；dry-run 不触发交互登录，平台不可达则 skip）
3. calculate — `return_rate_calculator` 判定退货、计算总体/按编码退货率
4. write_output — 写 xlsx（汇总 / 按商品编码 / 订单明细；dry-run 不落盘）
5. collect_outputs — 汇总 `--json` 输出

## 依赖能力

- `Ops-Cli` 的 `ops jst order return-rate --sku --shop --begin --end`
- 聚水潭 `order_list` 场景（订单页 LoadDataToJSON；查询条件 sku_id / status=sent / shop_id / order_date / nolabels=黑色标 / seller_flag=-2）

## 相关文件

- `运营自动化工具/workflows/jst_return_rate/`
- `运营自动化工具/tasks/jst_return_rate.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/return_rate.py`

## 输出

- `order_count` / `return_count` / `return_rate`、`return_received_count`（已入库）、`return_in_transit_count`（在退路上）、`partial_refund_excluded_count`、`per_sku`
- xlsx 产物：`runtime/artifacts/jst_return_rate/退货率_<店铺>_<起>_<止>_<时间戳>.xlsx`

## 已知问题

- 订单列表接口没有「订单退款金额」字段，退款金额按明细退款状态的商品金额推算；不经过商品明细的小额打款补偿看不到（本来也不计入退货）
- 单次查询页大小 2000，满页时按日期二分重查；单日 ≥ 2000 单会报错
- 默认本月区间里，近几天下单的订单还没到退货高峰，退货率偏低；月度对比用已结束区间
- 已发货口径会随时间变化（订单退款/状态变更），同一区间不同时间跑结果可能不同
- 只读工作流，无写操作

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
