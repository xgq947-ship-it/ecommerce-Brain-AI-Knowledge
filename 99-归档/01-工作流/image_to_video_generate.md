---
type: workflow
status: archived
updated: 2026-08-23
source: ai-updated
workflow_id: image_to_video_generate
cn_name: "Google视频生成 / 即梦视频生成"
platform: "google_flow, jimeng"
hermes_auto: false
dry_run_cmd: "python3 run.py Google视频生成 --prompt \\\"镜头缓慢推进\\\" --first-frame /path/to/image.png --duration 10 --aspect-ratio 9:16 --model \\\"Omni Flash\\\" --dry-run"
run_cmd: "需明确传入 --execute，真实生成会消耗额度"
triggers: ["image_to_video_generate", "google_flow_video_generate", "Google视频生成", "Flow视频生成", "Google Flow视频生成", "首帧生成视频", "jimeng_video_generate", "即梦视频生成", "即梦生成视频", "Seedance视频生成", "剪映即梦视频生成"]
---

# 图生视频（Image-to-Video）

<!-- AUTO-GENERATED:START -->

## 状态

archived

## 归档说明

2026-08-23 按用户要求整体下线「即梦 / Google Flow」相关的 AI 媒体生成能力，源项目已删除：

- 业务层 workflow `image_to_video_generate` 及中文入口「Google视频生成」「即梦视频生成」
- Ops-Cli 能力 `image-to-video`（provider `google-flow` / `jimeng`）与共享基座 `_google_flow_common.py`
- 相关测试与设计文档 `Ops-Cli/docs/media_generation_capabilities.md`
- CLAUDE.md / AGENTS.md 中「能力级 + 多 provider 同类能力」章节

下线前已确认外部消费者 ai画布 TwitCanva 不再依赖本能力：其 `runWithExecutionMode` 只保留
`http` 分支（`server/services/webhttp/`），已全部改走自建 HTTP provider，不再通过 Ops-Cli 调用。

如需恢复，见 git 历史。

<!-- AUTO-GENERATED:END -->
