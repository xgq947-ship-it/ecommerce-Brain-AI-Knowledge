---
type: workflow
status: active
updated: 2026-07-18
source: ai-updated
workflow_id: image_to_video_generate
cn_name: "Google视频生成"
platform: "google_flow"
hermes_auto: false
dry_run_cmd: "python3 run.py Google视频生成 --prompt \"镜头缓慢推进\" --first-frame /path/to/image.png --duration 10 --aspect-ratio 9:16 --model \"Omni Flash\" --dry-run"
run_cmd: "需明确传入 --execute，真实生成会消耗额度"
triggers: ["image_to_video_generate", "google_flow_video_generate", "Google视频生成", "Flow视频生成", "Google Flow视频生成", "首帧生成视频"]
---

# 图生视频（Image-to-Video）

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

google_flow（provider：google-flow；能力级 workflow，`--provider` 可扩展其它模型）

## 中文名称

Google视频生成

## 触发方式（触发词）

`Google视频生成`、`Flow视频生成`、`Google Flow视频生成`、`首帧生成视频`

```bash
python3 run.py workflow image_to_video_generate \
  --provider google-flow \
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

能力级图生视频 workflow：接收提示词、图片、时长、画幅和模型，通过 `--provider`
选择底层模型（默认 google-flow），调用 Ops-Cli image-to-video 页面能力生成视频，并登记
视频与结果截图产物。

### 输入模式（二选一）

- **首帧 Frames**：`--first-frame <path>`，单张首帧（Google Flow 视频 Frames 子模式）。
- **多参考图 Ingredients**：`--reference-image <path>`（可重复），喂多张参考图合成视频
  （Google Flow 视频 Ingredients 子模式，composer 逐张 Add to Prompt）。传了
  `--reference-image` 即走 Ingredients，此时**不接受** `--first-frame`（二者互斥）；两者至少给其一。
  前端 TwitCanva Omni Flash 节点连 1 张图走首帧、连 ≥2 张自动走 Ingredients。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验 provider、提示词、输入模式（首帧 XOR 多参考图）、时长、比例、模型和安全开关 |
| `prepare_output_dir` | 仅在 `--execute` 时创建输出目录 |
| `generate_video` | 仅在 `--execute` 时调用 `ops --json image-to-video <provider> generate` |
| `collect_artifacts` | 登记视频、结果截图并透出视频链接 |

## 依赖能力

- Ops-Cli `image-to-video google-flow generate`
- SessionHub 浏览器运行时
- 已登录 Google Flow 的浏览器会话

## 相关文件

- `Ops-Cli/src/ops_cli/platforms/image_to_video/`
- `运营自动化工具/workflows/image_to_video_generate/`
- `运营自动化工具/tasks/google_flow_video_generate.yaml`

## 输入

- `--provider`：`google-flow`（默认）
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

- dry-run 不调用 Ops-Cli，不打开页面、不上传图片、不点击生成、不消耗额度。
- 未传 `--execute` 只返回预览，不创建输出目录。
- 真实页面、登录检测、上传、设置和下载全部位于 Ops-Cli；业务 workflow 不保存平台登录态。

## Hermes

不可自动真实执行。先 dry-run 预览；真实生成会消耗额度，必须由用户确认提示词、首帧、模型和 `--execute`。

## Codex

平台 URL、Selector、Playwright、CDP、登录检查和下载逻辑只能放在 Ops-Cli。workflow 只能通过 `clients/ops_cli_client.py` 调用统一 JSON 命令。新增 provider 在 Ops-Cli `platforms/image_to_video/providers/` 扩展，并加入 `steps.SUPPORTED_PROVIDERS`。

## 已知问题

真实执行依赖浏览器会话已登录对应 provider 站点；页面结构变化时需在 Ops-Cli 更新页面能力。

## 下次优化

在不消耗额度的前提下补充页面结构回归检查；接入更多 image-to-video provider（各自 selector/scene）。

<!-- AUTO-GENERATED:END -->
