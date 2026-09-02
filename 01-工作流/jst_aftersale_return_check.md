---
type: workflow
status: active
updated: 2026-09-02
source: ai-updated
workflow_id: jst_aftersale_return_check
cn_name: "聚水潭售后退货退回仓库判定"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_aftersale_return_check --dry-run"
run_cmd: "python3 run.py workflow jst_aftersale_return_check"
triggers: ["jst_aftersale_return_check", "聚水潭售后退货判定", "售后退货退回仓库", "退货退回仓库判定", "判断退货退回仓库", "售后退回仓库检测"]
---

# jst_aftersale_return_check — 聚水潭售后退货退回仓库判定

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭售后退货退回仓库判定

## 触发方式（触发词）

`jst_aftersale_return_check`, `聚水潭售后退货判定`, `售后退货退回仓库`, `退货退回仓库判定`, `判断退货退回仓库`

```bash
# 单查：按订单号判断这一单退货成功/失败（订单原商品编码自动识别，无需手输）
python3 run.py workflow jst_aftersale_return_check --order-id 260825-127596040601301
# 单查：按退货快递单号
python3 run.py workflow jst_aftersale_return_check --return-no 777441210741435

# 批量：沃瑞店 卖家已收到退货 的退货退回仓库判定（输出逐单判定 + CSV）
python3 run.py workflow jst_aftersale_return_check

# 中文入口 / 查全部店铺 / 全部货物状态
python3 run.py 聚水潭售后退货判定 --order-id 260825-127596040601301
python3 run.py workflow jst_aftersale_return_check --shop 全部 --good-status 全部
```

## 业务目标

判断售后退货是否退回仓库成功：对「货物状态=卖家已收到退货」的售后单，比对
**售后退回商品编码**与**订单原商品编码**，一致即判定「退回仓库成功」，逐单输出并落 CSV。

## 判定口径

- 售后有效商品编码 = 明细行有 combine_sku_id 用组合码，否则 sku_id（普通品比单品码、组合品比组合码，赠品/组件收敛到组合码）
- 订单原商品编码 = 订单 skuIdField（组合品也是组合码）
- 售后编码集合 == 订单编码集合 且 货物状态=卖家已收到退货 → 退回仓库成功

## 参数规则

| 参数 | 规则 |
|------|------|
| `--order-id` | 按线上订单号单查（不限店铺/状态，返回退货成功/退货失败；订单原编码自动识别） |
| `--return-no` | 按退货快递单号单查 |
| `--shop` | 店铺（key/店铺名/shop_id；默认沃瑞；传 all/全部 查全部店铺） |
| `--good-status` | 货物状态过滤（默认「卖家已收到退货」；传 all/全部 不过滤） |
| `--limit` | 最多返回条数（0=不限） |
| `--max-pages` | 最多翻页数（安全上限，默认 20） |
| `--output` | CSV 输出路径（留空=runtime/artifacts 下自动命名） |
| `--dry-run` | 干跑，不落盘 |

## 执行流程（Steps）

1. check_inputs — 解析并校验参数
2. check — 调 `ops jst aftersale return-check`（只读：读售后单 + 逐单取售后/订单编码比对）
3. write_output — 写出 CSV 产物（dry-run 不落盘）
4. collect_outputs — 汇总数量与逐单判定

## 依赖能力

- `Ops-Cli` 的 `ops jst aftersale return-check`
- 聚水潭 `order_list` 场景（复用会话；售后页 aftersale.aspx / aftersale_item.aspx）
- 订单原商品编码经 workOrderField/selectFieldValue 取得（复用售后工单模板 woTypeId）

## 相关文件

- `运营自动化工具/workflows/jst_aftersale_return_check/`
- `运营自动化工具/tasks/jst_aftersale_return_check.yaml`
- `Ops-Cli/src/ops_cli/platforms/jst/aftersale_return.py`

## 输出

- 结果 `count`（卖家已收到退货数）、`returned_to_warehouse_count`（退回成功数）、`mismatch_count`（编码不一致数）+ 逐单判定
- CSV 产物：`runtime/artifacts/jst_aftersale_return_check/aftersale_returns_<时间戳>.csv`

## 默认行为

- 默认店铺：沃瑞店（21705173）
- 默认货物状态：卖家已收到退货

## 已知问题

- 售后页为 ASP.NET WebForms，需先 GET 抓 __VIEWSTATE 再 POST；会话失效时只读步骤在 dry-run 下降级为 skip
- 组合品以组合码比对；若订单原编码取不到（selectFieldValue 失败）则该单判为不一致
- 只读工作流，无写操作

<!-- AUTO-GENERATED:END -->
