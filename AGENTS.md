# AGENTS.md - AI Knowledge Base 入口规则

本目录是 `/Users/dasheng/Desktop/电商Brain/02-运营店铺` 的共享 AI Knowledge Base，供 Hermes / Claude Code / Codex 读取。

进入本目录后必须先读：

1. `00-总览/知识库版本.md`
2. `00-总览/Hermes读取入口.md`
3. `KNOWLEDGE_INDEX.md`
4. `00-总览/系统能力地图.md`
5. `00-总览/自动化工作流总览.md`
6. `00-总览/Workflow命令映射表.md`
7. `00-总览/当前项目状态.md`

如果历史 memory 与本知识库冲突，以本知识库为准。

更新规则：

- 优先通过主项目 workflow 更新：`python3 run.py workflow ai_knowledge_base_update --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge`
- 只更新 `<!-- AUTO-GENERATED:START -->` 到 `<!-- AUTO-GENERATED:END -->` 之间的内容，除非用户明确要求修改人工区。
- 不随意新建目录，不改现有目录结构。
- 新增 workflow 后必须同步 `01-工作流/<workflow_id>.md`、总览文件、命令映射、当前状态，并运行校验。
- 校验命令：`cd /Users/dasheng/Desktop/电商Brain/02-运营店铺 && python3 scripts/validate_ai_knowledge_base.py`

禁止写入 Cookie、Token、Authorization、账号密码、客户隐私和真实订单敏感详情。
