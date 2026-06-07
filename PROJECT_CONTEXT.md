# PROJECT_CONTEXT

项目根目录：`/Users/dasheng/Desktop/电商Brain/02-运营店铺`

知识库目录：`/Users/dasheng/Desktop/电商Brain-AI-Knowledge`

项目分两层：

- `Ops-Cli/`：平台能力层，负责猫超、聚水潭、SessionHub、浏览器、平台查询和统一 JSON 输出。
- `运营自动化工具/`：业务编排层，负责 `run.py`、中文任务入口、workflow、Excel、本地主数据、运行记录。

核心规则：

- 业务层只能通过 `ops --json ...` 调平台。
- workflow 层不写平台 URL、Cookie、Token、Selector、Playwright、CDP。
- 新增长期功能优先放 `运营自动化工具/workflows/<workflow_id>/`。
- 旧中文入口只做兼容，不能承载新增主业务逻辑。
- 有写入风险的任务先 dry-run。
- 新增 workflow 或入口变化后，必须更新 AI Knowledge Base 并通过校验。

继续阅读：

- 项目状态：`00-总览/当前项目状态.md`
- 能力地图：`00-总览/系统能力地图.md`
- 架构说明：`04-项目文档/架构分层说明.md`
- 主项目规范：`/Users/dasheng/Desktop/电商Brain/02-运营店铺/CLAUDE.md`
- 业务层规范：`/Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具/AGENTS.md`
