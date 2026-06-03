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

本 SOP 规定 Hermes 如何读取和使用本项目的 AI Knowledge Base，避免依赖历史 memory、误用旧入口或跳过最新知识库版本。

## 强制规则

- 不要依赖历史 memory。
- 每次任务前重新读取知识库版本和核心入口文件。
- 如果 Hermes memory 与 AI Knowledge Base 内容冲突，以 AI Knowledge Base 为准。

## 每次任务前的必读顺序

1. `00-总览/知识库版本.md`
2. `00-总览/Hermes读取入口.md`
3. `00-总览/系统能力地图.md`
4. `00-总览/自动化工作流总览.md`
5. `00-总览/Workflow命令映射表.md`
6. `00-总览/当前项目状态.md`

## 适用任务范围

以下任务类型都必须按上面的顺序重新读取知识库：

- 电商Brain
- 运营店铺
- 猫超
- 聚水潭
- 自动化 workflow
- 小红书内容生成
- Codex 开发交付
- Hermes 调度任务

## 执行规则

- 有写操作风险的任务必须先 dry-run
- 不确定命令时，优先写“待确认”，不要猜
- 遇到 `AUTH_REQUIRED` 先走平台鉴权恢复
- 不直接读取或暴露 Cookie、Token、账号密码
- 不跳过知识库版本和核心入口直接执行历史记忆中的命令

## 当知识库可能过期时

如果源项目刚改完，先执行：

```bash
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具
python3 run.py workflow ai_knowledge_base_update \
  --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 \
  --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge
```

必要时再执行：

```bash
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺
python3 scripts/finalize_ai_knowledge_base.py
```

## 与 AI 知识库更新 workflow 的关系

`ai_knowledge_base_update` 是知识库统一更新入口。Hermes 负责触发它、读取它生成的更新请求包，并把更新请求交给当前 AI 会话理解；Hermes 不直接内嵌模型逻辑。

<!-- AUTO-GENERATED:END -->
