---
type: platform
status: active
updated: 2026-08-23
source: ai-updated
platform: pdd
---

# pdd拼多多

<!-- AUTO-GENERATED:START -->

## 定位

`Ops-Cli/src/ops_cli/platforms/pdd/` 封装拼多多推广平台能力。业务层只通过 `ops --json pdd ...` 调用，不接触平台 URL、Cookie、Token 或浏览器控制。

## 9222 动态 HTTP 模式

- 9222 浏览器只提供当前已登录页面与动态反爬参数。
- Ops-Cli 捕获对应接口的短时请求模板后，在同一已登录页面内用 HTTP `fetch` 发起真实请求。
- 查询和预算写入均不依赖 DOM 点击或页面表单提交。
- Cookie 保留在浏览器中，不复制进项目、日志或知识库。

## 已落地命令

```bash
ops --json pdd promotion list
ops --json pdd promotion search --keyword <关键词>
ops --json pdd promotion detail --promotion-id <推广ID>
ops --json pdd promotion stats --promotion-id <推广ID> --start YYYY-MM-DD --end YYYY-MM-DD --compare none
ops --json pdd promotion history --promotion-id <推广ID>
```

预算修改默认预览，显式执行前校验旧值，执行后重新读取详情确认目标值：

```bash
ops --json pdd promotion update-budget --promotion-id <推广ID> --expected-old-budget 300 --new-budget 301
ops --json pdd promotion update-budget --promotion-id <推广ID> --expected-old-budget 300 --new-budget 301 --execute
```

## 写入安全

- 未传 `--execute` 不写平台。
- 必须提供 `--expected-old-budget`，旧值不一致即拒绝。
- HTTP 成功后再次读取推广详情；未观察到精确目标值即返回拒绝错误，不自动重试。
- 每日趋势 workflow 只生成建议，不调用任何写接口。

## 登录恢复

9222 登录有效时命令直接运行。登录失效时返回明确恢复提示；仅在需要人工登录时显示 9222 浏览器，避免破坏现有标签页与登录状态。

## 业务层入口

`pdd_daily_trend_recommendation` 使用推广详情、列表和逐日统计 HTTP 能力，输出建议与 JSON Artifact，平台写入标记固定为 `false`。

<!-- AUTO-GENERATED:END -->
