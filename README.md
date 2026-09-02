---
type: index
updated: 2026-09-02
source: auto-generated
---

# 电商运营 AI 知识库

本知识库从 `/Users/dasheng/Desktop/电商Brain/02-运营店铺` 自动生成，供 Hermes / Claude / GPT / Codex 读取和使用。

**不要手动修改 `<!-- AUTO-GENERATED -->` 区域内的内容**，其余内容可自由补充。

AI Agent 进入本目录时，先读 `AGENTS.md` 和 `KNOWLEDGE_INDEX.md`，再按 `00-总览/知识库版本.md` 的读取顺序继续。

## 目录结构

```
电商Brain-AI-Knowledge/
├── 00-总览/
│   ├── 知识库版本.md          ← 版本、最后更新、workflow 数量、校验状态
│   ├── Hermes读取入口.md      ← 必读顺序与任务决策树（唯一权威）
│   ├── 系统能力地图.md        ← 全系统能力概览
│   ├── 自动化工作流总览.md    ← 所有 workflow 命令速查
│   ├── Workflow命令映射表.md  ← 中文需求到命令的映射
│   └── 当前项目状态.md        ← 当前状态、最近变更、维护命令
├── 01-工作流/                 ← 每个 workflow 独立文档（41 个，不含 demo）
├── 02-平台能力/               ← Ops-Cli 平台命令文档
├── 03-SOP/                    ← 操作规程（新增 workflow / 新增平台能力 / Codex 交付）
├── 04-项目文档/               ← 架构说明、规范
├── 05-运行报告/               ← 运行产物报告（如小红书内容生成记录）
├── 06-需求池/                 ← 待开发功能列表
├── 07-提示词/                 ← Hermes/AI 使用的提示词模板
├── 08-决策记录/               ← 架构决策记录（ADR）
├── 99-归档/                   ← 已归档内容
├── AGENTS.md                  ← Codex / Claude / Hermes 共同入口
├── KNOWLEDGE_INDEX.md         ← 知识库统一索引（含项目上下文速览）
├── SYNC_RULES.md              ← 知识同步规则
├── CHANGELOG.md               ← 知识库变更摘要
└── logs/knowledge_sync.log    ← 同步日志
```

## AI 快速导航

| 场景 | 读取文件 |
|---|---|
| Agent 启动 | `AGENTS.md` → `KNOWLEDGE_INDEX.md` |
| 了解整体系统 | `00-总览/系统能力地图.md`（平台层能力 + 分层） |
| 路由 / 执行任务 | `00-总览/Workflow命令映射表.md`（派发表，中文需求→id→命令）→ `01-工作流/<id>.md` |
| 调用平台接口 | `02-平台能力/pdd拼多多.md`、`02-平台能力/jd京准通快车.md`、`02-平台能力/tmcs猫超.md` 或 `02-平台能力/jst聚水潭.md` |
| 新增功能开发 | `03-SOP/新增自动化工作流SOP.md` |
| 新增平台能力 | `03-SOP/新增平台能力SOP.md` |
| Codex 开发 | `03-SOP/Codex开发交付SOP.md` |
| 了解架构原理 | `04-项目文档/架构分层说明.md` |
| dry-run 规范 | `04-项目文档/干跑规范.md` |
| Hermes 运行提示词底稿 | `07-提示词/Hermes提示词底稿索引.md` |

## 源项目位置

- 项目根目录：`/Users/dasheng/Desktop/电商Brain/02-运营店铺/`
- 平台层：`/Users/dasheng/Desktop/电商Brain/02-运营店铺/Ops-Cli/`
- 业务层：`/Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具/`
- 主数据：`/Users/dasheng/Desktop/电商Brain/02-运营店铺/主数据/`

## 重新生成

重复运行知识库更新时，只会更新 `<!-- AUTO-GENERATED:START -->` 和 `<!-- AUTO-GENERATED:END -->` 之间的内容，不会覆盖手动添加的内容。

workflow 路由信息单源化（见 `08-决策记录/ADR003-工作流派发表单源生成决策.md`）：真相源是
`01-工作流/<id>.md` 的 frontmatter，全量派发表 `00-总览/Workflow命令映射表.md` 由
`scripts/gen_workflow_dispatch.py` 确定性生成，请勿手改其 AUTO 区。改 workflow 后：

```bash
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺
python3 scripts/gen_workflow_dispatch.py        # 重新生成派发表
python3 scripts/validate_ai_knowledge_base.py   # 校验（含新鲜度 + 分类闸门）
```

最后同步时间：2026-09-02
