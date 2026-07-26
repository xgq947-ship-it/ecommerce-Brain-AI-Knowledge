---
type: sop
status: active
updated: 2026-06-02
source: auto-generated
---

# 新增自动化工作流 SOP

<!-- AUTO-GENERATED:START -->

## 概述

本 SOP 描述如何在现有架构下新增一个自动化 workflow，保证符合架构规范、通过测试、不破坏旧入口。

## 前提判断

**需要新增平台能力时（先于业务）：**

1. 用主浏览器打开目标页面，完成复杂 UI 操作（登录/切店/筛选/弹窗）
2. 捕获关键请求，提取接口结构（由 Codex 辅助）
3. 在 `Ops-Cli/sessionhub` 沉淀 scene
4. 在 `Ops-Cli` 封装新的平台命令（capability）
5. 验证：`ops --json <platform> <command> --dry-run`

**仅新增业务逻辑时（跳过平台能力）：**

直接从步骤 4 开始。

## 步骤一：新增 workflow 目录

```
运营自动化工具/workflows/<workflow_id>/
  __init__.py       ← 空文件（Python 包标记）
  workflow.py       ← 导出 build_workflow() -> Workflow
  steps.py          ← step handler，编排同包业务模块
  <domain>.py       ← 纯业务逻辑模块（可选）
  README.md         ← 步骤、dry-run 行为、产物、边界说明
```

## 步骤二：workflow.py 规范

```python
from core.runtime import Workflow, Step

def build_workflow() -> Workflow:
    return Workflow(
        id="<workflow_id>",
        name="<业务名称>",
        steps=[
            Step("check_inputs", handler=check_inputs, required=True),
            Step("do_work", handler=do_work, required=True),
            Step("collect_artifacts", handler=collect_artifacts, required=False),
        ]
    )
```

## 步骤三：每个 step 必须满足

- [ ] 支持 `--dry-run`（危险动作必须跳过）
- [ ] 独立写 `StepRun` 状态到磁盘
- [ ] 失败返回 `failure_result(errors=...)`
- [ ] 文件产物用 `core.runtime.Artifact` 记录
- [ ] 危险写入有明确 `--execute` 或等价参数保护

### Artifact 字段

| 字段 | 说明 |
|---|---|
| `type` | `xlsx / csv / json` |
| `role` | `output / hdb_source / statement_list / import / failed` |
| `name` | 文件名 |
| `path` | 完整绝对路径 |
| `platform` | `tmcs / jst` |
| `month` | `2026-05` |

## 步骤四：dry-run 安全检查清单

| 禁止在 dry-run 执行的操作 | 替代方式 |
|---|---|
| 真实下载平台文件 | 透传 `--dry-run` 给 ops |
| 真实上传/导入聚水潭 | 不调用 `--execute` |
| 真实写 Excel 主数据 | `if not ctx.dry_run:` 守卫 |
| 真实发送微信/飞书通知 | workflow 只输出通知预览，由外层 watchdog 投递 |
| 真实修改平台订单/商品 | 不传 `--execute` |

## 步骤五：中文兼容入口（可选）

在 `tasks/<name>.yaml` 声明：

```yaml
name: "中文任务名"
workflow: "<workflow_id>"        # run.py 进程内直连该 workflow，无 wrapper 脚本
# workflow_args: ["--flag", "value"]   # 可选：固定注入的前置参数
aliases:
  - "触发词1"
  - "触发词2"
fuzzy_keywords:
  - "模糊匹配词"
```

## 步骤六：测试（必须全部通过）

```bash
cd 运营自动化工具

# 1. workflow 注册
python3 -c "from core.runtime.registry import discover_workflow; discover_workflow('<workflow_id>')"

# 2. workflow dry-run
python3 run.py workflow <workflow_id> --dry-run

# 3. 旧中文入口 dry-run（若有）
python3 run.py <中文名> --dry-run

# 4. 全量测试
python3 -m pytest -q
```

测试文件放 `运营自动化工具/tests/test_<workflow_id>.py`，至少覆盖：

- workflow 能注册
- dry-run 跑通
- Artifact 结构正确
- 危险动作在 dry-run 不执行（mock 验证）

## 步骤七：更新文档

- [ ] 更新 `运营自动化工具/README.md` 的 workflow 列表
- [ ] 更新本知识库 `00-总览/自动化工作流总览.md`（AUTO-GENERATED 区域）
- [ ] 在 `01-工作流/` 新增 `<workflow_id>.md`
- [ ] Git commit：`feat: add <workflow_id> workflow`

## 禁止事项

- ❌ 不新增散落的一次性脚本
- ❌ 不绕过 WorkflowRunner 直接执行
- ❌ 不在 `run.py` 或 `core/` 写业务逻辑
- ❌ 不在 `tasks/` 新增 Python 业务脚本或 wrapper
- ❌ workflow 层不写平台 URL/Cookie/Token/Playwright/CDP
- ❌ 不用 `requests/httpx` 直接请求平台

<!-- AUTO-GENERATED:END -->
