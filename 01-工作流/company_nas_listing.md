---
type: workflow
status: active
updated: 2026-08-20
source: auto-generated
workflow_id: company_nas_listing
cn_name: "公司网盘下载产品"
platform: "local/nas"
hermes_auto: true
dry_run_cmd: "python3 run.py workflow company_nas_listing --path 苏泊尔/按摩靠垫/K4 --dry-run"
run_cmd: "去掉 `--dry-run"
triggers: ["company_nas_listing", "公司网盘下载产品", "NAS产品资料下载", "下载产品资料并生成上架数据"]
---

# company_nas_listing — 公司网盘资料下载上架

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local/nas

## 中文名称

公司网盘下载产品

## 触发方式（触发词）

`company_nas_listing`, `公司网盘下载产品`, `NAS产品资料下载`, `下载产品资料并生成上架数据`

```bash
# dry-run（安全预览）
python3 run.py workflow company_nas_listing --path 苏泊尔/按摩靠垫/K4 --dry-run
```

中文兼容入口（`tasks/company_nas_listing.yaml` 直接映射本 workflow）：

```bash
python3 run.py "从公司网盘下载奥克斯足疗机AQA-JT-RFY06" --dry-run
python3 run.py company_nas_listing --brand 奥克斯 --category 足疗机 --models AQA-JT-RFY06 --dry-run
```

workflow 入口：

```bash
python3 run.py workflow company_nas_listing --dry-run
python3 run.py workflow company_nas_listing --path 苏泊尔/按摩靠垫/K4 --dry-run   # 显式路径引导（推荐）
python3 run.py workflow company_nas_listing --brand 奥克斯 --category 足疗机 --models AQA-JT-RFY06 --dry-run
python3 run.py workflow company_nas_listing --text "从公司网盘下载奥克斯足疗机AQA-JT-RFY06"   # 真实下载
```

支持参数（透传给复用逻辑）：`--text`（自然语言）、`--path`（显式 NAS 路径）、`--brand`、`--category`、`--models`、`--models-file`、`--target-root`、`--include-buyer-show`、`--keep-mounted`、`--no-replace`、`--dry-run`。

> 真实执行必须提供品牌 + 类目 + 型号，或直接给 `--path`。无这些时 dry-run 安全跳过并提示。
> ⚠️ 2026-08-20 起不再生成「上架数据.xlsx」：只负责从 NAS 下载素材到本地产品库。

## --path 显式路径引导（替代索引定位，2026-08-20 起）

`--path` 直接从 NAS 素材根定位源目录，**不再依赖本地索引**，支持两种写法自动识别：

- 短路径：`苏泊尔/按摩靠垫/K4` —— 品牌自动匹配目录（`苏泊尔` → `4.苏泊尔`），也支持 `4.苏泊尔/按摩靠垫/K4`。
- 完整路径：`产品资料（运营）/1.产品资料/4.苏泊尔/按摩靠垫/K4（K3、K4）` 或挂载点绝对路径。

型号目录带括号/别名（如实际目录 `K4（K3、K4)`）时写简写 `K4` 也能模糊命中（前缀优先、包含次之，全角/半角自动归一化）。

## 业务目标

_详见 `01-工作流/company_nas_listing.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数（含自然语言/`--path`）、校验品牌/类目/型号 | 缺参数时安全跳过 |
| `parse_listing_request` | 解析型号规格（`load_models`） | 只解析 |
| `search_nas_source` | 挂载 NAS + 路径定位源目录 + 实时选材计数（WebDAV 并发） | 只读预览 |
| `copy_product_assets` | 复制素材到目标目录（`copy_product`） | **跳过：不复制/移动任何文件** |
| `collect_artifacts` | 校验产出（素材合法性/买家秀）、收尾卸载 NAS | 卸载 + 汇总 |

## 依赖能力

_详见 `01-工作流/company_nas_listing.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/company_nas_listing/`
- `运营自动化工具/tasks/company_nas_listing.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow company_nas_listing
# 安全预览（不写入/不发送）
python3 run.py workflow company_nas_listing --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/company_nas_listing/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
