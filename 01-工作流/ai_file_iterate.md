---
type: workflow
status: active
updated: 2026-06-27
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

两个 AI（Claude / Codex）轮流打磨同一份文件：第 1 轮 Claude 改、第 2 轮 Codex 改、交替……直到收敛或到达最大轮数。产出 `<原名>.final.<ext>`，原文件不动。

## 收敛判定（为什么不会“2 轮就停”）

一轮判收敛提前停，必须**文件确实稳定下来**——本轮前后相似度 ≥ `convergence_ratio`（默认 0.985，即改动 <1.5%）。AI 在输出里打印的 `OPTIMIZE_CONVERGED` / `已收敛` 标记**只在本轮改动已很小（相似度 ≥ `marker_min_ratio`，默认 0.95）时才采信**；只要文件还在实质打磨（相似度 < 0.95），即使 AI 自报“已收敛”也不算数，继续下一轮。这避免了第二个 AI 一边大改一边自报收敛、刚跑一个来回就停。可在 `config/ai_iterate.json` 调 `convergence_ratio` / `marker_min_ratio` / `max_rounds`。

## 健壮性（失败轮不污染产物）

迭代是在同一份 `work` 上就地反复改的，为避免「某一轮把文件改坏、坏内容传给下一个 AI 甚至变成最终成品」：

- **失败/超时轮自动回滚**：一轮判 `failed`（超时被杀、限流且无改动、非零退出且无改动等）时，`work` 会被还原成上一份成功轮产物（`last_good`），该轮的任何改动（含半成品/截断）一律丢弃，并在该轮记录里标 `rolled_back=true`。因此最终 `.final` 恒为某一份成功态，绝不会是半成品。
- **震荡检测**：跑满一个完整 ping-pong 后，若当前稳定态与上上个成功态相似度 ≥ `convergence_ratio`，说明两个 AI 在来回拉锯、已无实质进展，提前停（`stop_reason=oscillation_or_stable`），不空跑到 `max_rounds`。
- **单 agent 全程失败告警**：只有「连续」失败到 `min_consecutive_fail_abort` 才会中止；「claude 一直 401、codex 一直正常」这种交替不会触发连续中止，于是 `status.agent_stats` 汇总每个 agent 的 edited/converged/failed，全程失败的 agent 会进 `status.warnings` 并透传到 step 输出，不再被默默吞掉。
- **未知 agent 兜底**：`order` 里写了 `agents` 中不存在的名字时，该轮判失败并给出清晰 hint，不会 `TypeError` 崩掉整个迭代。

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
| `iterate` | 两个 AI 轮流打磨（dry-run 下只离线校验、不调 AI、不写文件）；产出成品并记 Artifact，输出含 `warnings` / `agent_stats` |
| `collect_outputs` | 汇总成品路径、轮数、停止原因、`agent_stats`、`warnings` |

## NotchFlow 进度显示

迭代很慢（每轮上限 40 分钟），除了 run.py 在首尾推的 `running / success`，本 workflow 还会**逐轮**上报 NotchFlow：每轮开始推「第 X/N 轮 · agent 打磨中…」，每轮结束推「第 X/N 轮 · agent 已修改/已收敛/本轮失败」，进度条按 `轮次/上限` 推进。NotchFlow App 没开时上报自身静默 no-op；dry-run / check-agents 不进迭代，无逐轮上报。

## dry-run 行为

`--dry-run` 不真实调用付费 AI、不写文件，只离线校验命令是否可用与目标是否就绪。真实验证 AI 调用用 `--check-agents`。

## 产物

成品 `<原名>.final.<ext>`（原文件不动，除非配置 `in_place`；失败轮已回滚，成品恒为某份成功态、非半成品）。Artifact：`type=<ext>, role=output`，metadata 含每轮 outcome / 相似度 / stop_reason。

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
- 收敛判定在 `run_round`（相似度 vs `convergence_ratio`/`marker_min_ratio`）；失败轮回滚、震荡检测、agent 失败汇总在 `run_iteration`（`last_good` / `content_history` / `agent_stats`）。逐轮进度走 `on_progress` 回调 → `core.notchflow_reporter`。
- 禁止在此 workflow 写平台 URL / Cookie / Token。
- 危险动作（真实调用付费 AI、写文件）必须在 dry-run 下用 `if not ctx.dry_run:` 守卫。

<!-- AUTO-GENERATED:END -->
