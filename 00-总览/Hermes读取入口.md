---
type: overview
status: active
platform: all
updated: 2026-06-03
source: ai-updated
---

# Hermes 读取入口

> 本文件是 Hermes / Claude / GPT / Codex 执行任务前的**导航文件**。
> 每次执行任务时，优先读取本文件确定阅读顺序和决策路径。

<!-- AUTO-GENERATED:START -->

## 优先读取顺序

1. **本文件** `00-总览/Hermes读取入口.md`
2. `00-总览/Workflow命令映射表.md`
3. `00-总览/系统能力地图.md`
4. `01-工作流/<workflow_id>.md`
5. `03-SOP/Hermes调用项目知识库SOP.md`

## 任务决策树

```text
收到中文需求
    │
    ▼
查 Workflow命令映射表.md
    │
    ├─ 已有 workflow？
    │       ├─ YES → 读取 01-工作流/<id>.md → 按触发方式执行
    │       └─ NO  → 进入 03-SOP/新增自动化工作流SOP.md 或 03-SOP/新增平台能力SOP.md
    │
    ├─ 需求涉及知识库更新？→ 优先走 ai_knowledge_base_update
    ├─ 需求涉及猫超商品销售 CSV 分析？→ 走 jst_tmcs_shop_product_sales_analysis
    ├─ 需求涉及猫超？→ 先读 02-平台能力/tmcs猫超.md
    ├─ 需求涉及聚水潭？→ 先读 02-平台能力/jst聚水潭.md
    ├─ 需求涉及 Excel/主数据？→ 先读 02-平台能力/本地Excel与主数据.md
    └─ 需求涉及浏览器/Session？→ 先读 02-平台能力/浏览器与SessionHub.md
```

## 执行前必知规则

- 涉及平台写入、主数据写入、通知发送时先 dry-run
- 知识库更新不再默认走 `scripts/sync_ai_knowledge_base.py`
- 需要知识库刷新时，优先运行 `ai_knowledge_base_update`
- 无法确认命令或状态时，明确写“待确认”

## 关键 workflow 补充

| 需求关键词 | 对应 workflow | 参考文件 |
|---|---|---|
| 知识库同步、AI知识库、更新知识库 | `ai_knowledge_base_update` | `01-工作流/ai_knowledge_base_update.md` |
| 猫超店铺商品销售分析、商品销售情况分析 | `jst_tmcs_shop_product_sales_analysis` | `01-工作流/jst_tmcs_shop_product_sales_analysis.md` |

## 知识库维护

```bash
# 主更新入口
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具
python3 run.py workflow ai_knowledge_base_update --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge

# legacy / fallback
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺
python scripts/sync_ai_knowledge_base.py

# 校验
python scripts/validate_ai_knowledge_base.py
```

<!-- AUTO-GENERATED:END -->
