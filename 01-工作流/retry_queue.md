---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: retry_queue
cn_name: "失败任务重试队列"
platform: "local"
hermes_auto: true
dry_run_cmd: "python3 run.py 查看失败任务"
run_cmd: "python3 run.py 查看失败任务 <id> --execute"
triggers: ["retry_queue", "查看失败任务", "查看重试队列", "重试失败任务", "重放失败任务"]
---

# retry_queue — 失败任务重放

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

失败任务重试队列

## 触发方式（触发词）

`retry_queue`, `查看失败任务`, `查看重试队列`, `重试失败任务`, `重放失败任务`

```bash
# dry-run（安全预览）
python3 run.py workflow retry_queue --dry-run
```

中文兼容入口（`tasks/retry_queue.yaml` 直接映射本 workflow）：

```bash
python3 run.py 查看失败任务
python3 run.py 查看失败任务 <retry_id>
python3 run.py 查看失败任务 --all
python3 run.py 查看失败任务 <retry_id> --done
python3 run.py 查看失败任务 <retry_id> --execute
```

workflow 入口：

```bash
python3 run.py workflow retry_queue --dry-run            # 仅查看队列
python3 run.py workflow retry_queue <retry_id> --dry-run  # dry-run 重放单个
python3 run.py workflow retry_queue --all --dry-run       # dry-run 重放全部
python3 run.py workflow retry_queue <retry_id> --execute  # 真实重放
```

支持参数（透传给复用逻辑）：位置 `retry_id`、`--all`、`--done`、`--execute`、`--dry-run`。

## 业务目标

_详见 `01-工作流/retry_queue.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、判定模式（view/replay_one/replay_all/done） | 只解析；强制 `execute=False` |
| `load_retry_items` | 列出待重试项（`list_retries`） | 只读 |
| `preview_retry` | 给出本次计划描述 | 只读 |
| `execute_retry` | 重放或标记完成 | view 跳过；replay 走 dry-run；done 跳过 |
| `collect_outputs` | 汇总结果 | 只汇总 |

## 依赖能力

_详见 `01-工作流/retry_queue.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/retry_queue/`
- `运营自动化工具/tasks/retry_queue.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow retry_queue
# 安全预览（不写入/不发送）
python3 run.py workflow retry_queue --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/retry_queue/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
