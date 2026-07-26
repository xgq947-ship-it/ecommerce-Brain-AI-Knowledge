---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: jst_product_sync
cn_name: "更新聚水潭商品资料"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py 更新聚水潭资料 --dry-run"
run_cmd: "python3 run.py 更新聚水潭资料"
triggers: ["jst_product_sync", "更新聚水潭资料"]
---

# jst_product_sync — 聚水潭商品资料更新

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

更新聚水潭商品资料

## 触发方式（触发词）

`update_jst_products`, `更新聚水潭商品资料`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_product_sync --dry-run
```

中文兼容入口（`tasks/jst_product_sync/task.yaml` 直接映射本 workflow）：

```bash
python3 run.py 更新聚水潭资料 --dry-run
python3 run.py 更新聚水潭资料 --dry-run --use-local-only
python3 run.py 更新聚水潭资料 --keep-brands 奥克斯 苏泊尔
```

workflow 入口：

```bash
python3 run.py workflow jst_product_sync --dry-run
python3 run.py workflow jst_product_sync --dry-run --use-local-only
python3 run.py workflow jst_product_sync            # 真实同步并写主数据
```

支持参数（透传给复用逻辑）：`--use-local-only`、`--keep-brands B1 B2`、`--no-filter`、`--dry-run`。

## 业务目标

_详见 `01-工作流/jst_product_sync.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数 | 只解析 |
| `check_local_source` | 检查本地源文件是否存在 | 只读 |
| `download_jst_products` | 经 Ops-Cli 同步（`jst product sync`） | 透传 `--dry-run`，仅预览 |
| `validate_products` | 汇报同步目标 | 只读 |
| `update_master_data` | 写主数据 | **跳过：Ops-Cli `--dry-run` 不覆盖主数据** |
| `collect_artifacts` | 汇总产物 | 只汇总 |

## 依赖能力

_详见 `01-工作流/jst_product_sync.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_product_sync/`
- `运营自动化工具/tasks/jst_product_sync/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow jst_product_sync
# 安全预览（不写入/不发送）
python3 run.py workflow jst_product_sync --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_product_sync/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
