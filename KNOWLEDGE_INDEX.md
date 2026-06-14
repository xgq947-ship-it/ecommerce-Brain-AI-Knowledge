# KNOWLEDGE_INDEX

本文件是知识库统一索引。Agent 不确定读什么时，从这里开始。

核心读取顺序与任务决策树以 **`00-总览/Hermes读取入口.md`** 为唯一权威来源（避免多处副本漂移）。先读它，按其中的顺序读取 00-总览 下的版本、能力地图、工作流总览、命令映射、当前状态。

## 项目上下文（速览）

- 项目根：`/Users/dasheng/Desktop/电商Brain/02-运营店铺`；知识库：`/Users/dasheng/Desktop/电商Brain-AI-Knowledge`。
- 分两层：`Ops-Cli/`（平台能力层，猫超/聚水潭/SessionHub/浏览器，统一 `ops --json` 输出）、`运营自动化工具/`（业务编排层，`run.py`/中文入口/workflow/Excel/主数据/运行记录）。
- 核心规则：业务层只经 `ops --json ...` 调平台；workflow 不写平台 URL/Cookie/Token/Selector/Playwright/CDP；新增长期功能放 `运营自动化工具/workflows/<id>/`；有写入风险先 dry-run；改 workflow 后须更新知识库并过校验。
- 主项目规范：`电商Brain/02-运营店铺/CLAUDE.md`、`运营自动化工具/AGENTS.md`。

按任务继续读取：

- 具体 workflow：`01-工作流/<workflow_id>.md`
- 平台能力：`02-平台能力/`
- 新增 workflow：`03-SOP/新增自动化工作流SOP.md`
- 新增平台能力：`03-SOP/新增平台能力SOP.md`
- Codex 开发交付：`03-SOP/Codex开发交付SOP.md`
- Hermes 调度：`03-SOP/Hermes调用项目知识库SOP.md`
- 架构边界：`04-项目文档/架构分层说明.md`
- dry-run 规则：`04-项目文档/干跑规范.md`
- 变更摘要：`CHANGELOG.md`

维护规则：

- 结构与同步规则见 `SYNC_RULES.md`。
- workflow 路由单源化 + 派发表生成见 `08-决策记录/ADR003-工作流派发表单源生成决策.md`。
- 当前状态详情见 `00-总览/当前项目状态.md`；版本与校验状态见 `00-总览/知识库版本.md`。
