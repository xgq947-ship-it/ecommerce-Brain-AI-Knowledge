---
type: overview
status: active
platform: all
updated: 2026-08-29
source: ai-updated
---

# Hermes 读取入口

> 本文件是 Hermes / Claude / GPT / Codex 执行任务前的**导航文件**。
> 每次执行任务时，优先读取本文件确定阅读顺序和决策路径。

<!-- AUTO-GENERATED:START -->

## 强制重读规则

Hermes 在执行任何以下任务前，必须重新读取 AI Knowledge Base，不得只依赖历史 memory：

- 电商Brain
- 运营店铺
- 猫超
- 聚水潭
- 自动化 workflow
- 小红书内容生成
- Codex 开发交付
- Hermes 调度任务

如果 Hermes memory 与 AI Knowledge Base 内容冲突，以 AI Knowledge Base 为准。

## 必须优先读取顺序

1. `00-总览/知识库版本.md`
2. `00-总览/Hermes读取入口.md`
3. `00-总览/系统能力地图.md`
4. `00-总览/自动化工作流总览.md`
5. `00-总览/Workflow命令映射表.md`
6. `00-总览/当前项目状态.md`

## 任务决策树

```text
收到中文需求
    │
    ▼
先读取 知识库版本.md
    │
    ▼
再读取 Hermes读取入口.md
    │
    ▼
若任务属于电商Brain / 运营店铺 / 猫超 / 聚水潭 / 自动化 workflow / 小红书内容生成 / Codex 开发交付 / Hermes 调度
    │
    └─ 强制继续读取 系统能力地图 / 工作流总览 / Workflow命令映射表 / 当前项目状态
            │
            ├─ 已有 workflow → 读取 01-工作流/<id>.md
            └─ 无现成 workflow → 进入相应 SOP
```

## 执行前必知规则

- 有平台写入、主数据写入、通知发送风险的任务必须先 dry-run
- 知识库更新优先走 `ai_knowledge_base_update`
- `scripts/sync_ai_knowledge_base.py` 只作为 legacy / fallback
- 不要只凭历史 memory 直接执行旧命令
- 如果 memory 与知识库冲突，以知识库为准
- 涉及爆款财务在线表格时，先读 `01-工作流/jst_hot_sales_finance_fill.md` 与 `07-提示词/Hermes提示词底稿索引.md`；外层只搬运 workflow 输出，不重算业务列

## 知识库维护

```bash
# 主更新入口
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具
python3 run.py workflow ai_knowledge_base_update --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge

# 只刷新版本文件并复核校验
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺
python3 scripts/finalize_ai_knowledge_base.py

# 校验
python3 scripts/validate_ai_knowledge_base.py
```

<!-- AUTO-GENERATED:END -->
