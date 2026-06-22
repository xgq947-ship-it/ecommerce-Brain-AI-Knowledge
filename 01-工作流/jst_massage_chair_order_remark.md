---
type: workflow
status: active
updated: 2026-06-22
source: ai-updated
workflow_id: jst_massage_chair_order_remark
cn_name: "按摩椅订单自动备注"
platform: jst
hermes_auto: true
dry_run_cmd: "python3 run.py 按摩椅订单自动备注 --dry-run"
run_cmd: "python3 run.py 按摩椅订单自动备注 --execute"
triggers: ["jst_massage_chair_order_remark", "按摩椅订单自动备注"]
---

# jst_massage_chair_order_remark — 按摩椅订单自动备注

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭按摩椅订单自动备注

## 触发方式（触发词）

`jst_massage_chair_order_remark`, `按摩椅订单自动备注`, `聚水潭按摩椅备注`, `猫超按摩椅订单备注`, `按摩椅订单备注`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_massage_chair_order_remark --dry-run
```



## 业务目标

_详见 `01-工作流/jst_massage_chair_order_remark.md` 人工描述区域_

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析参数 |
| `fetch_orders` | 查询聚水潭订单（状态含「已付款待审核,异常」，异常单也纳入备注） |
| `load_massage_chair_mapping` | 读取按摩椅资料表 |
| `build_remark_plan` | 生成备注计划 |
| `apply_remarks` | 执行备注（`--execute` 才写卖家备注） |
| `normalize_abnormal_orders` | 对「异常状态 + 本次成功备注」的订单转正常单（`ops jst order normalize` / UnQuestions），本身不是异常的不处理；`--execute` 才转 |
| `collect_outputs` | 收集结果（含 abnormal_remarked_count / normalized_count / normalize_failed_count） |

## 依赖能力

_详见 `01-工作流/jst_massage_chair_order_remark.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_massage_chair_order_remark/`
- `运营自动化工具/tasks/jst_massage_chair_order_remark/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow jst_massage_chair_order_remark
# 安全预览（不写入/不发送）
python3 run.py workflow jst_massage_chair_order_remark --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_massage_chair_order_remark/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
