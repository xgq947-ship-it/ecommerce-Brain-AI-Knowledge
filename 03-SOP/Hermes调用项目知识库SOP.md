---
type: sop
status: active
platform: all
updated: 2026-06-03
source: ai-updated
---

# Hermes调用项目知识库SOP

<!-- AUTO-GENERATED:START -->

## 概述

本 SOP 规定 Hermes 如何读取和使用本项目的 AI Knowledge Base，避免跳过总览、误用旧入口或直接猜测任务命令。

## 标准流程

1. 先读 `00-总览/Hermes读取入口.md`
2. 再读 `00-总览/Workflow命令映射表.md`
3. 确认已有 workflow 后，再进入 `01-工作流/<workflow_id>.md`
4. 如果没有现成 workflow，按 `03-SOP/新增自动化工作流SOP.md` 或 `03-SOP/新增平台能力SOP.md` 处理

## 读取顺序

| 顺序 | 文件 | 用途 |
|---|---|---|
| 1 | `00-总览/Hermes读取入口.md` | 决定应该继续读哪里 |
| 2 | `00-总览/Workflow命令映射表.md` | 中文需求到 workflow 的快速映射 |
| 3 | `00-总览/系统能力地图.md` | 了解平台边界和能力范围 |
| 4 | `01-工作流/<workflow_id>.md` | 查看执行命令、dry-run、依赖能力 |
| 5 | `02-平台能力/*.md` | 查看平台命令和鉴权/浏览器口径 |

## 执行规则

- 有写操作风险的任务必须先 dry-run
- 不确定命令时，优先写“待确认”，不要猜
- 遇到 `AUTH_REQUIRED` 先走平台鉴权恢复
- 不直接读取或暴露 Cookie、Token、账号密码
- 不跳过知识库总览直接执行历史记忆中的命令

## 当知识库可能过期时

如果源项目刚改完，先执行：

```bash
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具
python3 run.py workflow ai_knowledge_base_update \
  --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 \
  --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge
```

由当前 AI 会话完成理解和更新后，再执行知识库校验。

## 输出要求

Hermes 在回复用户时，至少要明确：

- 采用的 workflow 或平台命令
- 是否先 dry-run
- 是否涉及真实写入
- 如果没有现成能力，应该进入哪个 SOP

## 与 AI 知识库更新 workflow 的关系

`ai_knowledge_base_update` 是知识库统一更新入口。Hermes 负责触发它、读取它生成的更新请求包，并把更新请求交给当前 AI 会话理解；Hermes 不直接内嵌模型逻辑。

<!-- AUTO-GENERATED:END -->
