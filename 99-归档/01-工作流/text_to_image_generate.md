---
type: workflow
status: archived
updated: 2026-08-23
source: ai-updated
workflow_id: text_to_image_generate
cn_name: "生图"
platform: google_flow
hermes_auto: false
dry_run_cmd: "python3 run.py 生图 --prompt \\\"红裙站在红毯上，电影级打光\\\" --aspect-ratio 9:16 --count 4 --dry-run"
run_cmd: "需明确传入 --execute，真实生成会消耗额度"
triggers: ["text_to_image_generate", "生图", "文生图", "Google生图", "Flow生图", "Nano生图"]
---

# 文生图（Text-to-Image）

<!-- AUTO-GENERATED:START -->

## 状态

archived

## 归档说明

2026-08-23 按用户要求整体下线「即梦 / Google Flow」相关的 AI 媒体生成能力，源项目已删除：

- 业务层 workflow `text_to_image_generate` 及中文入口「生图」
- Ops-Cli 能力 `text-to-image`（provider `google-flow` / Nano Banana 2）与共享基座 `_google_flow_common.py`
- 相关测试与设计文档 `Ops-Cli/docs/media_generation_capabilities.md`
- CLAUDE.md / AGENTS.md 中「能力级 + 多 provider 同类能力」章节

下线前已确认外部消费者 ai画布 TwitCanva 不再依赖本能力，已全部改走自建 HTTP provider。

如需恢复，见 git 历史。

<!-- AUTO-GENERATED:END -->
