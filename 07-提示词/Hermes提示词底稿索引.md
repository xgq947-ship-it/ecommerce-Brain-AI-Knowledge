---
type: prompt
status: active
updated: 2026-08-29
source: ai-updated
platform: all
---

# Hermes 提示词底稿索引

<!-- AUTO-GENERATED:START -->

## 定位

源项目 `运营自动化工具/docs/hermes/` 保存 Hermes 定时任务或一次性操作的版本化提示词底稿。底稿用于审查 workflow 输出契约与外层平台写入是否同步，但不是 Hermes 的运行时配置；修改底稿后，必须显式同步到实际任务。

## 当前底稿

| 源文件 | 用途 | 风险边界 |
|---|---|---|
| `docs/hermes/爆款财务数据填写_企业微信在线表格.md` | 每日读取飞书配置，运行 `jst_hot_sales_finance_fill --execute --emit-only`，再把 `grid_writes` 写入企业微信在线表格 | 外层不得重算列号；复制、分段写入、写后复验、通知均需按阶段失败 |
| `docs/hermes/飞书配置表迁移_一次性.md` | 给飞书配置表补「企业微信模板链接」列并停用指定旧配置 | 必须先输出变更计划，人工确认后才执行写入 |

## 共同规则

- 不在底稿中写 Cookie、Token、API Key、账号密码或固定敏感链接。
- workflow 只做业务计算；飞书与企业微信写入由外层 CLI 完成。
- 表格 range 写入是覆盖语义，只写 workflow 输出的连续片段，不扩大范围。
- 所有外部写入都要写后回读复验；失败需明确阶段，禁止静默继续。
- 在线填表的模板链接来自飞书配置的「企业微信模板链接」列，不写死在仓库。

## 相关文档

- `01-工作流/jst_hot_sales_finance_fill.md`
- `02-平台能力/本地Excel与主数据.md`
- 源项目 `运营自动化工具/docs/hermes/README.md`

<!-- AUTO-GENERATED:END -->
