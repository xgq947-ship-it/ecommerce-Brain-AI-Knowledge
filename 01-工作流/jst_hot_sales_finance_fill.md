---
type: workflow
status: active
updated: 2026-09-22
source: ai-updated
workflow_id: jst_hot_sales_finance_fill
cn_name: "爆款财务数据自动填写"
platform: jst
hermes_auto: false
dry_run_cmd: "python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --dry-run"
run_cmd: "python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute"
triggers: ["jst_hot_sales_finance_fill", "爆款财务数据自动填写", "爆款数据登记表填写", "聚水潭商品利润填表", "昨日爆款财务数据填写"]
---

# 爆款财务数据自动填写

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 业务目标

接收 Hermes 根据飞书配置表生成的请求 JSON，按日期、店铺、工作簿 Key、子表和商品编码查询聚水潭商品维度利润。默认事务式更新一个或多个本地 xlsx；使用 `--execute --emit-only` 时不读写本地 xlsx，只输出供外层写入企业微信在线表格的 `grid_writes`。Hermes 负责读取飞书和写外部在线表格；workflow 不直连这些平台。

## 输入

- `--request-file`：Hermes 生成的 `schema_version: 1.0` 请求 JSON。
- 请求顶层：`request_date / config_fingerprint / source / requests`。
- 每个 request：`request_id / date / shop / workbook_key / targets`。
- 每个 target：`config_id / sheet_name / product_codes`。
- `--workbook-registry`：可选覆盖本地工作簿注册表。
- `--field-map`：可选覆盖字段映射。
- `--backup-dir`：仅为旧命令兼容而保留，现已忽略，不生成持久备份。
- `--emit-only`：必须与 `--execute` 同用；跳过本地模板读取和写入，只输出计算后的连续单元格片段。

工作簿 Key 在 `运营自动化工具/config/hot_sales_finance_workbooks.json` 注册。本地模式要求映射到桌面下的 `.xlsx`；emit-only 模式不读取 `filename`，注册表只作为 Key 白名单。一个店只能使用一个 Key，禁止别名，避免外层按拼错或分裂的 Key 创建错误在线文档。企业微信模板链接放在飞书配置表，不进入本仓库。

同一请求文件允许**多个 request 写同一工作簿的不同子表**（如同一本登记表由多家店铺分组写入：H11 腿机统计店铺切换至沃瑞数码后与 R4 按摩椅共用同一本簿）；同一子表在同一请求文件内只能出现一次，重复写同一子表会在校验期报错。

## 旧入口兼容

未传 `--request-file` 时继续支持 `--shop / --date / --workbook / --output`，默认查询 `suborpdd` 昨天数据和原有三个固定商品组。

## 触发方式

可通过 workflow id、中文主名或 frontmatter 中的别名调用。Hermes 推荐传入请求文件。

## 常用命令

```bash
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --dry-run
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute --emit-only
```

Hermes 定时任务每天先读取飞书配置并生成昨天日期的请求文件，再在业务目录执行第二条命令。调试只执行第一条命令。`run.py` 会自动切换到业务层 `.venv`。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验请求 schema、配置指纹、工作簿 Key 和字段映射；本地模式另校验子表、布局和日期行 |
| `fetch_profit_rows` | 按 request/target 经 Ops-Cli 查询商品利润；结构化可重试错误最多重试 3 次 |
| `prepare_write` | 剔除疑似幽灵行，按子表聚合接口返回行；人工严格取 `66010313`，缺失按 0 并生成提醒 |
| `write_workbook` | 本地模式先生成临时文件并复验，再原子替换；emit-only 模式输出 `grid_writes`，不写 xlsx |

## 写入与公式规则

当前只支持 2026-08-28 起的新版唯一布局，老版「实退数量 / 退货率」兼容已经删除。程序写 B（星期）、C/D/F/G/I/J/K/M/N/O/P/Q/R 数据列；E/H/L/S/T/U/V/X 是模板公式，W 日目标和 Y:AA 参数/产品评分区不写。目标日期行的标准公式缺失、含 `#REF!` 或出现 `==IF(...)` 双等号时会修复，其它已有公式不覆盖。M/O/P/Q 使用聚水潭实际值，覆盖模板费率公式。

emit-only 按子表输出 Excel 1 基 `row`、在线 API 0 基 `start_row` 和若干 `segments`。分段会自动跳过 E/H/L 等公式列，外层不得自行重算列号。多商品编码或多行结果按源字段求和；缺少映射字段或商品组无正常返回行时按 0；疑似幽灵行先剔除。人工只读取 `66010313商品级-人工成本（除直播间人工外的）`，缺失按 0 并产生结构化提醒，不读取粗口径字段。

## 输出

请求快照登记 `config_snapshot` Artifact。本地模式每个工作簿登记 `output` Artifact；emit-only 不产生 xlsx 输出 Artifact，在 `outputs.workbooks[].requests[].grid_writes` 返回已算好的落格片段，并标记 `emit_only=true / workbook_written=false`。两种模式都记录 request、日期、店铺、工作簿 Key、配置指纹、执行指纹和严格人工来源提醒；不登记 `backup` Artifact。

## 安全边界

- `--dry-run` 不访问聚水潭、不写 Excel；本地模式校验请求和本地结构，emit-only 模式不要求本地工作簿存在。
- 真实查询与写表必须显式传 `--execute`。
- workflow 不含平台 URL、Cookie、Token、浏览器或飞书访问逻辑。
- 工作簿 Key 未注册或子表不存在时整体失败；缺失数据按 0，不因无返回行或缺少映射字段中断。
- 人工字段禁止跨口径兜底；`66010313` 缺失只允许写 0 并记录提醒。
- 聚水潭只在返回结构化 `retryable=true` 错误时重试，最多 3 次，间隔 5 秒、10 秒。
- 多工作簿写入采用准备、复验、瞬时回滚副本、原子替换、失败恢复；瞬时副本在成功或失败后都会删除，不形成持久备份。
- 同一工作簿被多个 request 分组写入时：emit-only 直接输出各自的 `grid_writes`；本地模式按输出路径合并为**一次**加载与替换，避免二次替换覆盖前一次的子表改动。
- emit-only 不得由 workflow 自行写企业微信；复制模板、按 `segments` 写格和写后复验由外层 Hermes/wecom-cli 完成。

## 依赖能力

依赖 Ops-Cli 的 `jst report product-profit query`，业务层仅消费统一 JSON。字段口径来自“字段对应关系_最终版.md”。

## 相关文件

- `运营自动化工具/workflows/jst_hot_sales_finance_fill/`
- `运营自动化工具/config/hot_sales_finance_workbooks.json`
- `运营自动化工具/tasks/jst_hot_sales_finance_fill/task.yaml`
- `运营自动化工具/tests/test_jst_hot_sales_finance_fill_workflow.py`

## 验证状态

2026-08-28 已收敛为新版唯一列布局，并新增 `--emit-only` 在线表格输出契约；工作簿注册表在该模式下只保留 Key 白名单作用。严格人工口径继续保持：粗口径存在时仍不使用，`66010313` 缺失时写 0 并输出提醒。此前 2026-08-01 至 2026-08-23 的真实补录不会自动回改。2026-09-22 起支持多店铺分组共写同一工作簿（校验放宽至子表级 + 本地合并写入），新增 4 个回归测试，全量 698 通过。

## 已知问题

老版登记表布局已废弃，仍使用老表头的本地工作簿会在写前硬失败。模板目标日期行的缺失、`#REF!` 或双等号公式会自动修复；其它历史内容不修改。严格人工口径不会自动回改此前日期。

## 下次优化

新增本地工作簿时维护注册表和飞书配置；新增在线目标时必须复用唯一 Key，并在飞书配置维护同 Key 一致的企业微信模板链接，不修改 workflow。

## Hermes

该 workflow 不在 `HERMES_AUTO_SAFE` 白名单。Hermes 可生成请求并先运行 dry-run；获得授权后，本地表格用 `--execute`，在线表格用 `--execute --emit-only`。在线模式必须直接消费 `grid_writes`，不得自行推算列号；还要复制模板、逐段写入、写后复验并检查 `warning_count / warnings / warning_message`。失败只读取结构化 `errors`，不要无条件重试。

## Codex

修改后需验证注册、dry-run、危险动作守卫、Artifact、多工作簿事务写入、真实工作簿渲染和全量测试，并同步 AI Knowledge Base。

<!-- AUTO-GENERATED:END -->
