---
type: workflow
status: active
updated: 2026-06-06
source: ai-updated
workflow_id: ai_knowledge_base_update
cn_name: "AI知识库同步更新"
platform: "all"
hermes_auto: true
dry_run_cmd: "python3 run.py workflow ai_knowledge_base_update --source-root ... --kb-root ..."
run_cmd: "提供 `updates.json` 后再次运行"
triggers: ["ai_knowledge_base_update", "AI知识库同步更新", "知识库同步更新", "更新AI Knowledge Base", "更新AI知识库", "知识库同步", "AI知识库", "更新知识库"]
---

# AI知识库同步更新

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

all

## 中文名称

AI知识库同步更新

## 触发方式（触发词）

`AI知识库同步更新`、`知识库同步更新`、`更新AI Knowledge Base`、`更新AI知识库`

```bash
python3 run.py workflow ai_knowledge_base_update \
  --source-root /Users/dasheng/Desktop/电商Brain/02-运营店铺 \
  --kb-root /Users/dasheng/Desktop/电商Brain-AI-Knowledge
```

## 业务目标

读取固定提示词、扫描最新项目、把更新请求包交给当前 AI 会话理解，然后按 `updates.json` 回写 AI Knowledge Base，最后调用校验脚本确认知识库完整性。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验 `--source-root`、`--kb-root`、`--prompt-file`、`--updates-file` |
| `collect_context` | 扫描 workflow、task、README、docs、scripts、CLI、配置和现有知识库 |
| `build_update_bundle` | 生成固定提示词、目标文档清单、差异提示、源项目摘要 |
| `apply_updates` | 按当前 AI 会话产出的 `updates.json` 只更新 `AUTO-GENERATED` 区域；落盘文档 `updated` 取当天日期 |
| `validate_knowledge_base` | 调用 `scripts/validate_ai_knowledge_base.py` 校验 |
| `collect_outputs` | 汇总 bundle 路径、更新结果、校验结果 |

## 分类真相源

总览表（`Workflow命令映射表.md` / `当前项目状态.md` / `自动化工作流总览.md`）中每个 workflow 的「✅ 可自动调用 / ⚠️ 需确认」必须严格按 `scripts/sync_ai_knowledge_base.py` 的 `HERMES_AUTO_SAFE` 白名单派生——白名单内写 ✅，否则写 ⚠️，不得自行判断或保留旧值。校验脚本对此做兜底检查，防止 Hermes 分类漂移。

## 依赖能力

- 当前 AI 会话负责理解和生成更新内容
- `scripts/validate_ai_knowledge_base.py` 负责结构校验与分类兜底
- `scripts/sync_ai_knowledge_base.py` 仅作为 legacy / fallback，同时提供 `HERMES_AUTO_SAFE` 白名单

## 相关文件

- `运营自动化工具/workflows/ai_knowledge_base_update/`
- `运营自动化工具/tasks/ai_knowledge_base_update.yaml`
- `运营自动化工具/tasks/ai_knowledge_base_update.yaml`
- `运营自动化工具/runtime/ai_knowledge_base_update/`

## 输入

- `--source-root`：源项目目录
- `--kb-root`：AI Knowledge Base 目录
- `--prompt-file`：固定提示词模板，默认 `workflows/ai_knowledge_base_update/prompt_template.md`
- `--updates-file`：当前 AI 会话产出的更新包 JSON

## 输出

- `latest_update_request.md`
- `latest_source_manifest.json`
- `latest_targets.json`
- 应用结果和校验结果

## Hermes

本 workflow 已加入 `HERMES_AUTO_SAFE`，**Hermes 可自动调用**（只改 KB 文档、不碰平台、不打款）。Hermes 先运行生成更新请求包，再把请求包交给当前 AI 会话产出 `updates.json` 回写；Hermes 自己不直接生成知识库内容。

## Codex

Codex 开发收尾时，应优先运行本 workflow，而不是直接依赖规则脚本刷新知识库。

## 已知问题

当前 workflow 不内嵌某个固定模型客户端；必须由当前 AI 会话负责真正的知识理解。

## 下次优化

增加 `updates.json` 差异摘要、归档记录和知识库变更报告。

<!-- AUTO-GENERATED:END -->
