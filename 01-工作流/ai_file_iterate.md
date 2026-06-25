---
type: workflow
status: active
updated: 2026-06-25
source: ai-updated
workflow_id: ai_file_iterate
cn_name: "AI 文件迭代优化"
platform: local
hermes_auto: true
dry_run_cmd: "python3 run.py workflow ai_file_iterate --dry-run"
run_cmd: "python3 run.py 文件优化 --request \"优化这个文件 <路径>\""
triggers: ["ai_file_iterate", "文件优化", "优化文件", "润色文件", "打磨文件", "AI互改", "双AI优化", "AI迭代优化"]
---

# AI 文件迭代优化

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local（不碰平台、不调 Ops-Cli，纯本地编排 claude/codex CLI）

## 中文名称

AI 文件迭代优化

## 业务目标

两个 AI（Claude / Codex）轮流打磨同一份文件：第 1 轮 Claude 改、第 2 轮 Codex 改、交替……直到收敛（前后相似度≥0.985 或 AI 打印 `OPTIMIZE_CONVERGED`）或到达最大轮数。产出 `<原名>.final.<ext>`，原文件不动。

## 触发方式（触发词）

`文件优化`, `优化文件`, `润色文件`, `打磨文件`, `AI互改`, `双AI优化`

Hermes 用法（把用户原话整句塞进 --request，自动抽路径+标准）：

```bash
python3 run.py 文件优化 --request "给我优化一下这个文件 /Users/xxx/某文案.md"
python3 run.py 文件优化 --target /path/file.md --goal "改得更口语化、加emoji"
python3 run.py 文件优化 --check-agents   # 体检两个 AI 能否被调用
```

## 执行流程（Steps）

| step | 说明 |
|---|---|
| `check_inputs` | 解析 `--request/--target/--goal/--max-rounds`，定位目标文件与优化标准 |
| `iterate` | 两个 AI 轮流打磨（dry-run 下只离线校验、不调 AI、不写文件）；产出成品并记 Artifact |
| `collect_outputs` | 汇总成品路径、轮数、停止原因 |

## dry-run 行为

`--dry-run` 不真实调用付费 AI、不写文件，只离线校验命令是否可用与目标是否就绪。真实验证 AI 调用用 `--check-agents`。

## 产物

成品 `<原名>.final.<ext>`（原文件不动，除非配置 `in_place`）。Artifact：`type=<ext>, role=output`，metadata 含每轮 outcome / 相似度 / stop_reason。

## 依赖能力

- 本机 `claude` 与 `codex` CLI；Claude 无头需长期 token（`claude setup-token` → `config/ai_iterate.secret.env`，gitignore）。
- 运行态落 `运营自动化工具/runtime/ai_iterate/`（gitignore）。

## 相关文件

- `运营自动化工具/workflows/ai_file_iterate/`
- `运营自动化工具/tasks/ai_file_iterate.yaml`

## Hermes 调用建议

✅ 可自动调用（不碰平台/不打款，原文件不动）。

**需要一个文件路径参数**：把用户原话整句放进 `--request`，系统自动抽出路径与优化标准。

```bash
python3 run.py 文件优化 --request "<用户原话，含文件路径>"
```

## Codex 开发建议

- 迭代核心在 `workflows/ai_file_iterate/engine.py`；新增能力优先扩展 engine 或 steps。
- 禁止在此 workflow 写平台 URL / Cookie / Token。
- 危险动作（真实调用付费 AI、写文件）必须在 dry-run 下用 `if not ctx.dry_run:` 守卫。

<!-- AUTO-GENERATED:END -->
