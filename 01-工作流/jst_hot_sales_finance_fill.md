---
type: workflow
status: active
updated: 2026-08-24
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

接收 Hermes 根据飞书配置表生成的请求 JSON，按日期、店铺、工作簿 Key、子表和商品编码查询聚水潭商品维度利润，并一次填写一个或多个桌面爆款财务工作簿。Hermes 负责读取飞书；workflow 不直连飞书。

## 输入

- `--request-file`：Hermes 生成的 `schema_version: 1.0` 请求 JSON。
- 请求顶层：`request_date / config_fingerprint / source / requests`。
- 每个 request：`request_id / date / shop / workbook_key / targets`。
- 每个 target：`config_id / sheet_name / product_codes`。
- `--workbook-registry`：可选覆盖本地工作簿注册表。
- `--field-map`：可选覆盖字段映射。
- `--backup-dir`：仅为旧命令兼容而保留，现已忽略，不生成持久备份。

工作簿 Key 在 `运营自动化工具/config/hot_sales_finance_workbooks.json` 注册，只允许映射到桌面下的 `.xlsx` 文件。以后新增店铺工作簿只登记 Key 和文件名，无需修改 workflow。

## 旧入口兼容

未传 `--request-file` 时继续支持 `--shop / --date / --workbook / --output`，默认查询 `suborpdd` 昨天数据和原有三个固定商品组。

## 触发方式

可通过 workflow id、中文主名或 frontmatter 中的别名调用。Hermes 推荐传入请求文件。

## 常用命令

```bash
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --dry-run
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute
```

Hermes 定时任务每天先读取飞书配置并生成昨天日期的请求文件，再在业务目录执行第二条命令。调试只执行第一条命令。`run.py` 会自动切换到业务层 `.venv`。

## 执行流程

| Step | 说明 |
|---|---|
| `check_inputs` | 校验请求 schema、配置指纹、工作簿 Key、字段映射、子表和日期行 |
| `fetch_profit_rows` | 按 request/target 经 Ops-Cli 查询商品利润；结构化可重试错误最多重试 3 次 |
| `prepare_write` | 剔除疑似幽灵行，按子表聚合接口返回行；缺失字段或无正常返回行按 0 |
| `write_workbook` | 全部工作簿先生成临时文件并复验，再原子替换；中途失败使用瞬时回滚副本恢复 |

## 写入与公式规则

只写星期以及 C/D/F/H/J/K/L/N/O/P/Q/R/S 数据列。E/G/I/M/T/U/V/W/Y 若在目标日期行缺少公式或公式含 `#REF!`，会按标准行公式自动修复；其它已有公式不覆盖。多商品编码或多行结果按源字段求和。接口缺少映射字段或商品组无正常返回行时按 0；疑似幽灵行先剔除，全部被剔除时按 0。人工成本优先读取字段映射原字段，缺失时兼容聚水潭现字段“订单费用-人工维护”。

## 输出

请求快照登记 `config_snapshot` Artifact；每个工作簿只登记 `output` Artifact，并记录 request、日期、店铺、工作簿 Key、配置指纹和执行指纹。不再登记或保留 `backup` Artifact。

## 安全边界

- `--dry-run` 不访问聚水潭、不写 Excel，只校验请求和本地结构。
- 真实查询与写表必须显式传 `--execute`。
- workflow 不含平台 URL、Cookie、Token、浏览器或飞书访问逻辑。
- 工作簿 Key 未注册或子表不存在时整体失败；缺失数据按 0，不因无返回行或缺少映射字段中断。
- 聚水潭只在返回结构化 `retryable=true` 错误时重试，最多 3 次，间隔 5 秒、10 秒。
- 多工作簿写入采用准备、复验、瞬时回滚副本、原子替换、失败恢复；瞬时副本在成功或失败后都会删除，不形成持久备份。

## 依赖能力

依赖 Ops-Cli 的 `jst report product-profit query`，业务层仅消费统一 JSON。字段口径来自“字段对应关系_最终版.md”。

## 相关文件

- `运营自动化工具/workflows/jst_hot_sales_finance_fill/`
- `运营自动化工具/config/hot_sales_finance_workbooks.json`
- `运营自动化工具/tasks/jst_hot_sales_finance_fill/task.yaml`
- `运营自动化工具/tests/test_jst_hot_sales_finance_fill_workflow.py`

## 验证状态

2026-08-24 已用 Hermes 配置真实补录 2026-08-01 至 2026-08-23：2 个店铺、2 个工作簿、6 个财务子表、23 个日期全部成功，共写 1,932 个输入单元格。6 个子表的目标区间输入项与公式均无缺失，历史 `#REF!` 公式已按标准行修复，渲染复验通过；无持久备份或回滚残留。业务层全量 581 项测试通过。

## 已知问题

模板目标日期行的缺失公式与 `#REF!` 公式会自动修复；其它非目标日期历史内容不修改。

## 下次优化

新增工作簿时只维护注册表和飞书配置，不修改 workflow。

## Hermes

该 workflow 不在 `HERMES_AUTO_SAFE` 白名单。Hermes 可生成请求并先运行 dry-run；定时任务获得用户授权后以 `--execute` 直接更新工作簿。应检查 stdout JSON 的 `status`：成功时读取 `outputs.workbooks` 和 `output` Artifact，失败时读取 `errors`，不要无条件重试。

## Codex

修改后需验证注册、dry-run、危险动作守卫、Artifact、多工作簿事务写入、真实工作簿渲染和全量测试，并同步 AI Knowledge Base。

<!-- AUTO-GENERATED:END -->
