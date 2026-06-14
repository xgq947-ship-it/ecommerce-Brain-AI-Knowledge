---
type: workflow
status: active
updated: 2026-06-13
source: auto-generated
workflow_id: jst_massage_chair_order_remark
cn_name: "按摩椅订单自动备注"
platform: "jst"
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
| `fetch_orders` | 查询聚水潭订单 |
| `load_massage_chair_mapping` | 读取按摩椅资料表 |
| `build_remark_plan` | 生成备注计划 |
| `apply_remarks` | 执行备注；任一订单备注失败时 workflow 标记为 failed |
| `collect_outputs` | 收集结果 |

## 依赖能力

- `ops --json jst order query`
- `ops --json jst order remark`
- `config/paths.yaml` 的 `massage_chair_mapping_file`，默认 `主数据/按摩椅资料表.xlsx`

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
- 跨 step 状态已收口到 workflow-local typed state；新增状态字段先补 dataclass，不要散落 `ctx.state["key"]`
- 聚水潭平台返回优先通过 `run_ops_command(...)` 的 `OpsCommandResult` 消费，不要在 step 内重复拆原始 JSON dict
- 默认资料表必须使用 `massage_chair_mapping_file`，不要复用 `massage_title_library_file`（该键是上架标题库）
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫
- 执行备注出现部分失败时，不允许只写 `failed_count` 后返回成功；必须返回 failure_result，避免调度误判。

<!-- AUTO-GENERATED:END -->
