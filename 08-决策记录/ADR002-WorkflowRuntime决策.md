---
type: decision-record
status: active
updated: 2026-06-02
source: auto-generated
decision_id: ADR-002
---

# ADR-002：引入 Workflow Runtime 和 step 化执行

<!-- AUTO-GENERATED:START -->

## 决策

在 `core/runtime/` 使用 WorkflowRunner，把所有业务统一为 step 化 workflow，逐步落运行记录到 `runtime/runs/`。

## 状态

已执行（2026-07 已完成单一 workflow 执行链路迁移）

## 背景

早期任务以单脚本运行，存在以下问题：
- 运行过程无中间状态记录（失败不知道走到哪一步）
- 产物无法追溯（Excel 文件没有对应的生成记录）
- 无法统一管理重试逻辑
- dry-run 行为不一致

## 决策内容

1. 新建 `core/runtime/` 内核：WorkflowRunner、models、storage、registry
2. 每个功能在 `workflows/<workflow_id>/` 维护正式 step 化业务实现
3. 旧中文命令继续保留，但 `tasks/` 只保存 YAML 映射，进程内直达 workflow
4. 业务主逻辑放 workflow 同包模块；`steps.py` 只负责编排
5. 每步写 `StepRun` 状态到 `runtime/runs/YYYY-MM/run_xxx/steps/`
6. 所有文件产物通过 `Artifact` 记录

## Workflow 设计原则

- `steps.py` 只做编排，纯业务逻辑放 workflow 同包模块
- `tasks/` 不含 Python 代码，只保存 `task.yaml`
- 平台能力经 `clients/ops_cli_client.py` 调 Ops-Cli；workflow 不直连平台
- 中文入口与 `workflow <id>` 共用 WorkflowRunner、StepRun 和 Artifact

## 当前 workflow 清单（已完成）

见 `00-总览/自动化工作流总览.md`

## 影响

- ✅ 每次运行有完整记录，失败可追溯
- ✅ 产物有 Artifact 记录，AI 可读取
- ✅ dry-run 语义统一
- ✅ 旧入口向后兼容，无需迁移用户习惯
- ⚠️ 新增功能必须在 workflows/ 实现；禁止在 tasks/ 恢复 Python wrapper

<!-- AUTO-GENERATED:END -->
