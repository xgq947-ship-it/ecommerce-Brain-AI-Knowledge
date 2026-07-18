---
type: workflow
status: active
updated: 2026-07-18
source: ai-updated
workflow_id: text_to_image_generate
cn_name: "生图"
platform: "google_flow"
hermes_auto: false
dry_run_cmd: "python3 run.py 生图 --prompt \"红裙站在红毯上，电影级打光\" --aspect-ratio 9:16 --count 4 --dry-run"
run_cmd: "需明确传入 --execute，真实生成会消耗额度"
triggers: ["text_to_image_generate", "生图", "文生图", "Google生图", "Flow生图", "Nano生图"]
---

# 文生图（Text-to-Image）

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

google_flow（provider：google-flow，Flow Image 模式 / Nano Banana 2；能力级 workflow，`--provider` 可扩展其它模型）

## 中文名称

生图

## 触发方式（触发词）

`生图`、`文生图`、`Google生图`、`Flow生图`、`Nano生图`

```bash
python3 run.py workflow text_to_image_generate \
  --provider google-flow \
  --prompt "红裙站在红毯上，电影级打光" \
  --aspect-ratio 9:16 \
  --count 4 \
  --model "Nano Banana 2" \
  --dry-run

python3 run.py 生图 \
  --prompt "红裙站在红毯上，电影级打光" \
  --count 4 \
  --execute
```

## 业务目标

能力级文生图 workflow：接收提示词、画幅、张数和模型，通过 `--provider` 选择底层模型
（默认 google-flow / Nano Banana 2），调用 Ops-Cli text-to-image 页面能力生成图片，并
登记每张图片与结果截图产物。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验 provider、提示词、画幅、张数、模型和安全开关 |
| `prepare_output_dir` | 仅在 `--execute` 时创建输出目录 |
| `generate_images` | 仅在 `--execute` 时调用 `ops --json text-to-image <provider> generate` |
| `collect_artifacts` | 登记每张图片与结果截图 |

## 依赖能力

- Ops-Cli `text-to-image google-flow generate`
- SessionHub 浏览器运行时
- 已登录 Google Flow 的浏览器会话

## 相关文件

- `Ops-Cli/src/ops_cli/platforms/text_to_image/`
- `Ops-Cli/src/ops_cli/platforms/_google_flow_common.py`
- `运营自动化工具/workflows/text_to_image_generate/`
- `运营自动化工具/tasks/text_to_image_generate.yaml`

## 输入

- `--provider`：`google-flow`（默认）
- `--prompt`
- `--aspect-ratio`：`16:9 / 4:3 / 1:1 / 3:4 / 9:16`
- `--count`：`1 / 2 / 3 / 4`
- `--model`：`Nano Banana 2`（默认）/ `Nano Banana Pro` / `Nano Banana 2 Lite`
- `--reference-image`：本地参考图路径，可传 0~N 张（可重复）
- `--output-dir`
- `--timeout-minutes`
- `--execute`
- `--dry-run`

## 输出

- `images`：`[{path, url}, ...]`，每张可直接下载时登记为 `Artifact(role=output)`
- `screenshot_path`：完成页面截图，登记为 `Artifact(role=proof_screenshot)`

## dry-run 规则

- dry-run 不调用 Ops-Cli，不打开页面、不点击生成、不消耗额度。
- 未传 `--execute` 只返回预览，不创建输出目录。
- 真实页面、登录检测、设置、生成和下载全部位于 Ops-Cli；业务 workflow 不保存平台登录态。

## Hermes

不可自动真实执行。先 dry-run 预览；真实生成会消耗额度，必须由用户确认提示词、张数、模型和 `--execute`。

## Codex

平台 URL、Selector、Playwright、CDP、登录检查和下载逻辑只能放在 Ops-Cli。workflow 只能通过 `clients/ops_cli_client.py` 调用统一 JSON 命令。新增 provider 在 Ops-Cli `platforms/text_to_image/providers/` 扩展，并加入 `steps.SUPPORTED_PROVIDERS`。

## 已知问题

真实执行依赖浏览器会话已登录 Google Flow；页面结构变化时需在 Ops-Cli 更新选择器。首次真实 `--execute` 尚未端到端验证，建议先 1x 小图验证。

## 下次优化

端到端验证真实生成；接入更多 text-to-image provider（gemini / gpt，各自 selector/scene）。

<!-- AUTO-GENERATED:END -->
