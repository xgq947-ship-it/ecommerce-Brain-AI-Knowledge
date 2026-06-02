---
type: workflow
status: active
platform: multi
updated: 2026-06-02
source: auto-generated
workflow_id: tmcs_sync_jst_shop_goods
---

# tmcs_sync_jst_shop_goods — 猫超商品信息同步聚水潭

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

multi

## 中文名称

猫超商品信息同步聚水潭

## 触发方式（触发词）

`tmcs_sync_jst_shop_goods`, `聚水潭商品信息同步猫超`, `猫超商品信息同步聚水潭`, `平台商品ID同步聚水潭`, `猫超商品同步聚水潭`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_sync_jst_shop_goods --dry-run
```

旧命令（不变，走 `tasks/tmcs_sync_jst_shop_goods/main.py` → skill）：

```bash
python3 run.py 聚水潭商品信息同步猫超 --item-ids 1052305450766
python3 run.py 聚水潭商品信息同步猫超 --item-ids 1052305450766 --import-jst --import-mode cover
```

> 注意：旧 skill **不支持 `--dry-run`**（传了会被 argparse 拒绝，这是迁移前就有的行为，本次不改动）。

新 workflow 入口：

```bash
python3 run.py workflow tmcs_sync_jst_shop_goods --dry-run
python3 run.py workflow tmcs_sync_jst_shop_goods --item-ids 1052305450766 --dry-run
python3 run.py workflow tmcs_sync_jst_shop_goods --item-ids 1052305450766 --import-jst --import-mode cover
```

支持参数（透传给 skill 实现）：`--item-ids`、`--input-file`、`--warehouse-code`、`--shop-name`、`--import-mode {ignore,cover}`、`--import-jst`、`--dry-run`。

## 业务目标

_详见 `01-工作流/tmcs_sync_jst_shop_goods.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数 | 只解析 |
| `load_tmcs_goods` | 解析/去重商品ID（`input_loader`） | 只解析，无平台调用 |
| `query_tmcs_stock` | 经 Ops-Cli 查询猫超库存（只读） | **跳过，不查询真实平台** |
| `build_jst_import_excel` | 生成聚水潭导入 Excel（`excel_builder`） | **跳过，不生成 Excel** |
| `import_jst_shop_goods` | 经 Ops-Cli 导入聚水潭店铺商品 | **跳过，不导入** |
| `collect_artifacts` | 汇总产物与结果 | 只汇总 |

## 依赖能力

_详见 `01-工作流/tmcs_sync_jst_shop_goods.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmcs_sync_jst_shop_goods/`
- `运营自动化工具/tasks/tmcs_sync_jst_shop_goods/task.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow tmcs_sync_jst_shop_goods --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmcs_sync_jst_shop_goods/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
