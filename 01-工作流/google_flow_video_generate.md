---
type: workflow
status: active
updated: 2026-07-18
source: ai-updated
workflow_id: google_flow_video_generate
cn_name: "Google视频生成"
platform: "google_flow"
hermes_auto: false
dry_run_cmd: "python3 run.py Google视频生成 --prompt \"镜头缓慢推进\" --first-frame /path/to/image.png --duration 10 --aspect-ratio 9:16 --model \"Omni Flash\" --dry-run"
run_cmd: "需明确传入 --execute，真实生成会消耗 Google Flow credits"
triggers: ["google_flow_video_generate", "Google视频生成", "Flow视频生成", "Google Flow视频生成", "首帧生成视频"]
---

# Google Flow 视频生成

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

google_flow

## 中文名称

Google视频生成

## 触发方式（触发词）

`Google视频生成`、`Flow视频生成`、`Google Flow视频生成`、`首帧生成视频`

```bash
python3 run.py workflow google_flow_video_generate \
  --prompt "镜头缓慢推进" \
  --first-frame /path/to/image.png \
  --duration 10 \
  --aspect-ratio 9:16 \
  --model "Omni Flash" \
  --dry-run

python3 run.py Google视频生成 \
  --prompt "镜头缓慢推进" \
  --first-frame /path/to/image.png \
  --execute
```

## 业务目标

接收提示词、首帧图片、时长、画幅和模型，通过 Ops-Cli 的 Google Flow 页面能力生成视频，并登记视频与结果截图产物。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验提示词、首帧路径、时长、比例、模型和安全开关 |
| `prepare_output_dir` | 仅在 `--execute` 时创建输出目录 |
| `generate_video` | 仅在 `--execute` 时调用 `ops --json google-flow video generate` |
| `collect_artifacts` | 登记视频、结果截图并透出视频链接 |

## 依赖能力

- Ops-Cli `google-flow video generate`
- SessionHub 浏览器运行时
- 已登录 Google Flow 的浏览器会话

## 相关文件

- `Ops-Cli/src/ops_cli/platforms/google_flow/`
- `运营自动化工具/workflows/google_flow_video_generate/`
- `运营自动化工具/tasks/google_flow_video_generate.yaml`

## 输入

- `--prompt`
- `--first-frame`
- `--duration`：`4 / 6 / 8 / 10`
- `--aspect-ratio`：`9:16 / 16:9`
- `--model`
- `--output-dir`
- `--timeout-minutes`
- `--execute`
- `--dry-run`

## 输出

- `video_path`：可直接下载时登记为 `Artifact(role=output)`
- `video_url`：页面返回的生成结果链接
- `screenshot_path`：完成页面截图，登记为 `Artifact(role=proof_screenshot)`

## dry-run 规则

- dry-run 不调用 Ops-Cli，不打开页面、不上传图片、不点击生成、不消耗 credits。
- 未传 `--execute` 只返回预览，不创建输出目录。
- 真实页面、登录检测、上传、设置和下载全部位于 Ops-Cli；业务 workflow 不保存 Google 登录态。

## Hermes

不可自动真实执行。先 dry-run 预览；真实生成会消耗 credits，必须由用户确认提示词、首帧、模型和 `--execute`。

## Codex

平台 URL、Selector、Playwright、CDP、登录检查和下载逻辑只能放在 Ops-Cli。workflow 只能通过 `clients/ops_cli_client.py` 调用统一 JSON 命令。

## 已知问题

真实执行依赖浏览器会话已登录 Google Flow；Google 页面结构变化时需在 Ops-Cli 更新页面能力。

## 下次优化

在不消耗 credits 的前提下补充页面结构回归检查，并根据 Google Flow 页面变化更新 Ops-Cli 选择器。

<!-- AUTO-GENERATED:END -->
