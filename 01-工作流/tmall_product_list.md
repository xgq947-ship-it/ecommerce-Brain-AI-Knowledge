---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: tmall_product_list
cn_name: "更新猫超商品列表"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 更新猫超商品列表 --dry-run"
run_cmd: "python3 run.py 更新猫超商品列表"
triggers: ["tmall_product_list", "更新猫超商品列表"]
---

# tmall_product_list — 猫超商品列表更新

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

更新猫超商品列表

## 触发方式（触发词）

`update_maochao_goods`, `更新猫超商品列表`

```bash
# dry-run（安全预览）
python3 run.py workflow tmall_product_list --dry-run
```

中文兼容入口（`tasks/tmall_product_list/task.yaml` 直接映射本 workflow）：

```bash
python3 run.py 更新猫超商品列表 --dry-run
python3 run.py 更新猫超商品列表 --dry-run --skip-auto-download
```

workflow 入口：

```bash
python3 run.py workflow tmall_product_list --dry-run
python3 run.py workflow tmall_product_list --dry-run --skip-auto-download
python3 run.py workflow tmall_product_list            # 真实同步并写主表
```

支持参数（透传给复用逻辑）：`--skip-auto-download`（→ ops `--use-local-only`）、`--force-refresh`、`--dry-run`。

## 业务目标

_详见 `01-工作流/tmall_product_list.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数 | 只解析 |
| `check_local_source` | 检查本地导入表是否存在 | 只读 |
| `download_tmcs_products` | 经 Ops-Cli 同步猫超商品（`tmcs product sync`） | 透传 `--dry-run`，仅预览 |
| `validate_products` | 汇报同步摘要 | 只读 |
| `update_master_data` | 写主表/最新表（含上下架状态回写） | **跳过：Ops-Cli `--dry-run` 不写主表** |
| `collect_artifacts` | 汇总产物 | 只汇总 |

## 依赖能力

_详见 `01-工作流/tmall_product_list.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmall_product_list/`
- `运营自动化工具/tasks/tmall_product_list/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmall_product_list
# 安全预览（不写入/不发送）
python3 run.py workflow tmall_product_list --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmall_product_list/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
