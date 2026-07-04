---
type: workflow
status: active
updated: 2026-06-12
source: ai-updated
workflow_id: tmcs_fund_table_generate
cn_name: "猫超资金表生成"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超资金表生成 --month 2026-05 --dry-run"
run_cmd: "python3 run.py 猫超资金表生成 --month 2026-05"
triggers: ["tmcs_fund_table_generate", "猫超资金表生成", "天猫超市资金表生成", "生成猫超资金表", "猫超公司资金表生成"]
---

# tmcs_fund_table_generate — 猫超资金表生成

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超资金表生成

## 触发方式（触发词）

`猫超资金表生成`, `天猫超市资金表生成`, `生成猫超资金表`, `猫超公司资金表生成`

```bash
# dry-run（安全预览，生成新 Excel 和占位截图，不读取旧资金表）
python3 run.py workflow tmcs_fund_table_generate --month 2026-05 --dry-run
python3 run.py 猫超资金表生成 --month 2026-05 --dry-run
```

```bash
# 真实生成（默认输出到桌面；备用金余额写入 M2，银行卡余额写入 N2）
python3 run.py workflow tmcs_fund_table_generate --month 2026-05 --reserve-balance 123.45 --bank-card-balance 678.90
python3 run.py 猫超资金表生成 --month 2026-05 --reserve-balance 123.45 --bank-card-balance 678.90
```

## 业务目标

新建猫超资金表 Excel，写入待收货款、推广账户余额、备用金//微信余额、银行卡余额，并把两张页面截图凭证插入到数据区域下方。不读取旧资金表，不基于旧模板生成，不修改旧资金表。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析月份、输出目录、截图目录、备用金余额、银行卡余额 |
| `fetch_receivable_amount` | 调用 Ops-Cli 获取待收货款 |
| `fetch_promotion_balance` | 调用 Ops-Cli 获取推广账户余额 |
| `validate_amounts` | 校验金额与截图文件 |
| `generate_fund_table` | 新建 Excel，写入 A-S 表头、默认店铺行、M2/N2 手工余额、公式和截图 |
| `verify_generated_excel` | 校验 Q2、S2 仍是公式 |
| `collect_outputs` | 输出金额、Excel、截图目录和公式校验结果 |

## 参数

| 参数 | 说明 | 默认值 |
|---|---|---|
| `--month` | 资金表月份，格式 `YYYY-MM` | 上个月 |
| `--reserve-balance` | 备用金余额，写入 `备用金//微信余额`（M2） | `0` |
| `--bank-card-balance` | 银行卡余额，写入 `银行卡余额`（N2） | `0` |
| `--output-dir` | 输出目录 | 桌面 |
| `--output-file` | 指定输出 Excel 路径 | 自动生成 |
| `--screenshot-dir` | 指定截图目录 | 临时目录 |

## 依赖能力

- `ops --json tmcs fund receivable-bill sum --month <YYYY-MM> --screenshot-dir <dir>`
- `ops --json tmcs fund promotion-balance sum --screenshot-dir <dir>`
- `openpyxl` / `Pillow`

## 相关文件

- `运营自动化工具/workflows/tmcs_fund_table_generate/`
- `运营自动化工具/tasks/tmcs_fund_table_generate.yaml`
- `运营自动化工具/tasks/tmcs_fund_table_generate.yaml`
- `Ops-Cli/src/ops_cli/platforms/tmcs/fund.py`

## Hermes 调用建议

✅ 可自动调用

已加入 `HERMES_AUTO_SAFE` 白名单。默认可自动执行；真实执行会读取猫超页面并在桌面生成 Excel，截图凭证嵌入表格。备用金余额和银行卡余额如果未提供，会按 `0` 写入。

```bash
# 安全预览
python3 run.py workflow tmcs_fund_table_generate --month 2026-05 --reserve-balance 123.45 --bank-card-balance 678.90 --dry-run
```

## Codex 开发建议

- 页面读取、URL、Playwright、SessionHub、截图必须留在 Ops-Cli。
- workflow 层只消费 `ops --json` 返回数据并生成 Excel/Artifact。
- 不允许读取、修改旧资金表；Q2、S2 必须保持公式并校验。
- 手工输入余额只在 workflow 参数层校验并传入 Excel 生成器，不进入 Ops-Cli。

<!-- AUTO-GENERATED:END -->
