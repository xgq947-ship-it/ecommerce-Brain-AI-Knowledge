# WORKFLOW_INDEX

workflow 清单和命令映射的唯一详细来源：

- `00-总览/自动化工作流总览.md`
- `00-总览/Workflow命令映射表.md`
- `01-工作流/<workflow_id>.md`

当前 workflow 数量以 `00-总览/知识库版本.md` 为准。

新增、修改或废弃 workflow 后，必须同步：

- `01-工作流/<workflow_id>.md`
- `00-总览/自动化工作流总览.md`
- `00-总览/Workflow命令映射表.md`
- `00-总览/当前项目状态.md`
- `00-总览/系统能力地图.md`
- `CHANGELOG.md`

同步后运行：

```bash
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺
python3 scripts/validate_ai_knowledge_base.py
```
