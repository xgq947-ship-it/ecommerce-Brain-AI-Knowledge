# SYNC_RULES

AI Knowledge Base 更新以主项目 workflow 为主：

```bash
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具
python3 run.py workflow ai_knowledge_base_update \
  --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 \
  --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge
```

同步原则：

- 当前 AI 会话负责理解项目变化并生成知识库内容。
- workflow 负责生成更新请求包、应用 `updates.json`、刷新版本、执行校验。
- `scripts/sync_ai_knowledge_base.py` 只作为 legacy / fallback。
- 只更新 AUTO-GENERATED 区域，人工区除非用户明确要求不改。
- 新增 workflow 后必须新增 `01-工作流/<workflow_id>.md` 并更新所有总览索引。
- 删除或废弃 workflow 时，优先归档到 `99-归档/`，不得静默保留 active 状态。
- 总览表里的 Hermes 可自动调用分类必须以 `scripts/sync_ai_knowledge_base.py` 的 `HERMES_AUTO_SAFE` 白名单为唯一真相源。
- 更新后必须运行 `python3 scripts/validate_ai_knowledge_base.py`。

禁止：

- 随意新增目录或改变 `00-总览` 到 `08-决策记录` 的结构。
- 写入 Cookie、Token、Authorization、账号密码、客户隐私。
- 编造不存在的 workflow、CLI 命令或平台能力。
- 让 README、系统能力地图、当前项目状态出现不同 workflow 数量。
