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

在 `core/runtime/` 新增 WorkflowRunner，将原有单脚本任务包装为 step 化 workflow，逐步落运行记录到 `runtime/runs/`。

## 状态

已执行（已完成所有主要任务的 workflow 包装）

## 背景

早期任务以单脚本运行，存在以下问题：
- 运行过程无中间状态记录（失败不知道走到哪一步）
- 产物无法追溯（Excel 文件没有对应的生成记录）
- 无法统一管理重试逻辑
- dry-run 行为不一致

## 决策内容

1. 新建 `core/runtime/` 内核：WorkflowRunner、models、storage、registry
2. 每个功能在 `workflows/<workflow_id>/` 新增 step 化包装层
3. 旧中文命令继续保留在 `tasks/`，不破坏现有触发方式
4. workflow 是 **包装层**，复用 tasks/ 成熟业务实现，不重写业务逻辑
5. 每步写 `StepRun` 状态到 `runtime/runs/YYYY-MM/run_xxx/steps/`
6. 所有文件产物通过 `Artifact` 记录

## 包装层设计原则

- workflow 只做编排，不写业务逻辑
- step handler 调用 tasks/ 现有函数
- 不在 workflow 层复制 API 调用、Excel 解析等代码
- tasks/ 现有功能的单元测试继续有效

## 当前 workflow 清单（已完成）

见 `00-总览/自动化工作流总览.md`

## 影响

- ✅ 每次运行有完整记录，失败可追溯
- ✅ 产物有 Artifact 记录，AI 可读取
- ✅ dry-run 语义统一
- ✅ 旧入口向后兼容，无需迁移用户习惯
- ⚠️ 新增功能必须在 workflows/ 写包装层（不再新增散落脚本）

<!-- AUTO-GENERATED:END -->
