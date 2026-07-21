---
type: workflow
status: active
updated: 2026-07-21
source: ai-updated
workflow_id: image_to_video_generate
cn_name: "Google视频生成 / 即梦视频生成"
platform: "google_flow, jimeng"
hermes_auto: false
dry_run_cmd: "python3 run.py Google视频生成 --prompt \"镜头缓慢推进\" --first-frame /path/to/image.png --duration 10 --aspect-ratio 9:16 --model \"Omni Flash\" --dry-run"
run_cmd: "需明确传入 --execute，真实生成会消耗额度"
triggers: ["image_to_video_generate", "google_flow_video_generate", "Google视频生成", "Flow视频生成", "Google Flow视频生成", "首帧生成视频", "jimeng_video_generate", "即梦视频生成", "即梦生成视频", "Seedance视频生成", "剪映即梦视频生成"]
---

# 图生视频（Image-to-Video）

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

google_flow、jimeng（能力级 workflow，`--provider` 选择底层模型，默认 google-flow）

## 中文名称

Google视频生成（`--provider google-flow`）、即梦视频生成（`--provider jimeng`）

## 触发方式（触发词）

`Google视频生成`、`Flow视频生成`、`Google Flow视频生成`、`首帧生成视频`、
`即梦视频生成`、`即梦生成视频`、`Seedance视频生成`、`剪映即梦视频生成`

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

# 即梦（可纯文字生成，参考素材可选）
python3 run.py 即梦视频生成 \
  --prompt "白底棚拍产品展示：按摩椅缓慢水平旋转，柔光" \
  --duration 5 \
  --aspect-ratio 9:16 \
  --resolution 720P \
  --dry-run
```

## 业务目标

能力级图生视频 workflow：接收提示词、图片、时长、画幅和模型，通过 `--provider`
选择底层模型（默认 google-flow），调用 Ops-Cli image-to-video 页面能力生成视频，并登记
视频与结果截图产物。

### 输入模式

- **首帧 Frames**：`--first-frame <path>`，单张首帧（Google Flow 视频 Frames 子模式，仅 google-flow）。
- **多参考图 Ingredients**：`--reference-image <path>`（可重复），喂多张参考图合成视频
  （Google Flow 视频 Ingredients 子模式，composer 逐张 Add to Prompt）。传了
  `--reference-image` 即走 Ingredients，此时**不接受** `--first-frame`（二者互斥）；两者至少给其一。
  前端 TwitCanva Omni Flash 节点连 1 张图走首帧、连 ≥2 张自动走 Ingredients。
- **纯文字 text**：两者都不给。只有 `requires_image=False` 的 provider 支持（即梦）；
  google-flow 仍必须给图。

### provider 能力差异（`steps.PROVIDER_RULES`）

| provider | 时长 | 比例 | 分辨率 | 一次条数 | 需要图 | 默认模型 | 默认输出目录 |
|---|---|---|---|---|---|---|---|
| `google-flow`（默认） | 4/6/8/10 | 9:16、16:9 | 不支持 | 1 | 是 | `Omni Flash` | `~/Desktop/GoogleFlow视频生成` |
| `jimeng` | 1-15 | 21:9、16:9、4:3、1:1、3:4、9:16 | 720P/1080P/4K | 1-4（>1 需 VIP 档模型） | 否 | `即梦 Seedance 2.0 VIP` | `~/Desktop/即梦视频生成` |

共享 workflow 按 `--provider` 查表校验，**不把某个 provider 的限制放宽给全体**。
即梦最多 12 个参考素材；`--count > 1` 只有 VIP 档模型的页面才提供「选择生成数量」。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 按 `PROVIDER_RULES` 校验 provider、提示词、输入模式（首帧 / 参考素材 / 纯文字）、时长、比例、分辨率、条数、模型和安全开关，并回填该 provider 默认值 |
| `prepare_output_dir` | 仅在 `--execute` 时创建输出目录 |
| `generate_video` | 仅在 `--execute` 时调用 `ops --json image-to-video <provider> generate` |
| `collect_artifacts` | 登记视频、结果截图并透出视频链接 |

## 依赖能力

- Ops-Cli `image-to-video google-flow generate` / `image-to-video jimeng generate`
- SessionHub 浏览器运行时（9222）
- 已登录对应站点的浏览器会话（Google Flow / jimeng.jianying.com）

## 相关文件

- `Ops-Cli/src/ops_cli/platforms/image_to_video/`
- `运营自动化工具/workflows/image_to_video_generate/`
- `运营自动化工具/tasks/google_flow_video_generate.yaml`
- `运营自动化工具/tasks/jimeng_video_generate.yaml`

## 输入

- `--provider`：`google-flow`（默认）/ `jimeng`
- `--prompt`
- `--first-frame`（仅 google-flow）
- `--reference-image`（可重复；即梦最多 12 个）
- `--reference-name`（仅即梦，可重复，与 `--reference-image` 一一对应；即页面素材名 = 提示词里 @ 的名字）
- `--duration`：google-flow `4 / 6 / 8 / 10`；即梦 `1-15`
- `--aspect-ratio`：google-flow `9:16 / 16:9`；即梦 `21:9 / 16:9 / 4:3 / 1:1 / 3:4 / 9:16`
- `--resolution`：仅即梦，`720P / 1080P / 4K`
- `--count`：仅即梦，`1-4`（>1 需 VIP 档模型）
- `--model`
- `--output-dir`
- `--timeout-minutes`
- `--execute`
- `--dry-run`

## 输出

- `video_path`：可直接下载时登记为 `Artifact(role=output)`；多条产出时指向第一条
- `video_url`：页面返回的生成结果链接（多条时为第一条）
- `videos`：`[{path, url}, ...]`，多条产出完整列表（即梦 `--count > 1`），每条各登记一个 `Artifact(role=output)`
- `screenshot_path`：完成页面截图，登记为 `Artifact(role=proof_screenshot)`

## dry-run 规则

- dry-run 不调用 Ops-Cli，不打开页面、不上传图片、不点击生成、不消耗额度。
- 未传 `--execute` 只返回预览，不创建输出目录。
- 真实页面、登录检测、上传、设置和下载全部位于 Ops-Cli；业务 workflow 不保存平台登录态。

## Hermes

不可自动真实执行。先 dry-run 预览；真实生成会消耗额度，必须由用户确认提示词、首帧、模型和 `--execute`。

## Codex

平台 URL、Selector、Playwright、CDP、登录检查和下载逻辑只能放在 Ops-Cli。workflow 只能通过 `clients/ops_cli_client.py` 调用统一 JSON 命令。新增 provider 在 Ops-Cli `platforms/image_to_video/providers/` 扩展，并在 `steps.PROVIDER_RULES` 加一行 + tasks 层加中文别名注入 `--provider`。`CapabilitySpec.platform` 必须是 provider 自身（登录身份键），不是能力名。

## 已知问题

- 真实执行依赖浏览器会话已登录对应 provider 站点；页面结构变化时需在 Ops-Cli 更新页面能力。
- 即梦「生成中」占位卡片里挂着一个真实的 loading 动画 mp4，等待循环必须排掉
  （`vlabstatic.com` / `/static/`），否则会秒判成功并下载一段动画。已修复并有回归测试。
- **参考素材命名 = 提示词里 @ 的名字**：即梦页面用**上传文件名**当素材标签（实测上传
  `房间.png` → 编辑器 @ 候选就叫「房间」）。`--reference-name` 与 `--reference-image`
  一一对应，provider 按名字重命名后逐个上传，提交前打开 @ 浮层核对「名字 + 顺序」，
  不一致报 `REFERENCE_NAME_MISMATCH` 并中止（不消耗积分）。不传则回落 `图片1/图片2/…`。
  ai画布把节点面板上显示的素材名（素材库名或 参考图N）原样传下来，所以画布上看到什么名字，
  提示词里就 @ 什么名字。
- **即梦 `--count > 1` 尚未真实验证**：只跑通过 `--count 1`。结果列表是虚拟滚动
  （`record-virtual-list`），等待循环要求 N 条新结果**同时**在 DOM 里；若虚拟化把早出的
  结果卸载掉，多条任务可能空等到 `GENERATION_TIMEOUT`。依赖多条产出前先实测一次。
- 即梦若以**登录弹窗**（URL 不跳转）形式掉登录，`_ensure_composer` 会报
  `EDITOR_NOT_READY` 而不是 `AUTH_REQUIRED`——方向是安全的（宁可判冷启动也不误报掉登录，
  见 google-flow 早高峰误判先例），但文案会误导；只有 URL 跳到 login/passport 才判 AUTH_REQUIRED。
- 即梦非 VIP 通道高峰期排队可达数小时（实测 7010/283042 位、预计 4 小时以上），
  因此默认模型走 VIP 通道；超时报错会带上排队位次，任务已提交、结果可在即梦历史会话取回。

## 下次优化

在不消耗额度的前提下补充页面结构回归检查；接入更多 image-to-video provider（各自 selector/scene）。

<!-- AUTO-GENERATED:END -->
