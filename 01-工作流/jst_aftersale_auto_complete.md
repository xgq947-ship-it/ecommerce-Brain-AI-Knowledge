---
type: workflow
status: active
updated: 2026-09-02
source: ai-updated
workflow_id: jst_aftersale_auto_complete
cn_name: "聚水潭售后自动完成工单"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_aftersale_auto_complete --dry-run"
run_cmd: "python3 run.py workflow jst_aftersale_auto_complete --execute --json"
triggers: ["jst_aftersale_auto_complete", "聚水潭售后自动完成工单", "售后自动完成工单", "退回仓库自动完成工单"]
---

# jst_aftersale_auto_complete — 聚水潭售后自动完成工单

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭售后自动完成工单

## 触发方式（触发词）

`jst_aftersale_auto_complete`, `聚水潭售后自动完成工单`, `售后自动完成工单`

```bash
# 预览（扫工单+查退货，不完成）
python3 run.py workflow jst_aftersale_auto_complete

# 真实自动完成（写操作，须 --execute）— Hermes 定时用这个
python3 run.py workflow jst_aftersale_auto_complete --execute --json
```

## 业务目标

每天定时的售后闭环：扫指定店铺（默认沃瑞 21705173）「待处理」售后工单 → 逐单用线上订单号
查退货是否**退回仓库**（return-check）→ **退货成功**（货物状态=卖家已收到退货 且 商品编码与
订单原编码一致）的 → **完成该工单**；未退回 / 未找到售后单 → 不处理。

编排三件套：`ops jst order aftersales list` + `ops jst aftersale return-check` +
`ops jst order complete-wo`。通知不在 workflow 内发送，透出 should_notify / notify_content
由外层 Hermes 脚本投递飞书。

## 参数规则

| 参数 | 规则 |
|------|------|
| `--shop-id` | 店铺 id（默认沃瑞 21705173） |
| `--remark` | 完成备注（默认「退货已退回仓库，自动完成」） |
| `--limit` | 最多处理工单数（0=不限） |
| `--execute` | 真实完成工单（不加则只查+标记，不完成） |
| `--dry-run` | 干跑 |

## 执行流程（Steps）

1. check_inputs — 解析参数
2. scan — 扫待处理售后工单（只读）
3. evaluate_and_complete — 逐单查退货；退回成功的完成工单（--execute 时）
4. collect_outputs — 汇总 + 透出 should_notify / notify_content

## 依赖能力

- `ops jst order aftersales list`（扫待处理工单）
- `ops jst aftersale return-check`（查退货退回仓库）
- `ops jst order complete-wo`（完成工单）

## 相关文件

- `运营自动化工具/workflows/jst_aftersale_auto_complete/`
- `运营自动化工具/tasks/jst_aftersale_auto_complete.yaml`
- `~/.hermes/scripts/jst_aftersale_auto_complete.py`（Hermes no_agent 定时脚本）

## Hermes 调用建议

- 定时：每天 1 次 18:00（`0 18 * * *`）；no_agent 脚本 `jst_aftersale_auto_complete.py`
- 脚本跑 `run.py workflow jst_aftersale_auto_complete --execute --json`，读 should_notify/notify_content 推飞书
- 有工单被完成（或有异常）才推飞书，否则静默；失败告警走飞书

## 已知问题

- 写操作（完成工单）须 --execute；dry-run / 无 --execute 时只查不完成
- 链路为多次串行 ops 调用，工单多时耗时较长；Hermes no_agent 硬超时需足够（脚本内部 540s）
- 逐单异常不中断整体，异常单计入 error_count 并推飞书

<!-- AUTO-GENERATED:END -->
