---
type: workflow
status: active
updated: 2026-07-01
source: ai-updated
workflow_id: tmcs_sync_jst_shop_goods
cn_name: "猫超商品信息同步聚水潭"
platform: "multi"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超商品同步聚水潭 --item-ids XXX --dry-run"
run_cmd: "python3 run.py 猫超商品同步聚水潭 --item-ids XXX --import-jst --import-mode cover"
triggers: ["tmcs_sync_jst_shop_goods", "聚水潭商品信息同步猫超", "猫超商品信息同步聚水潭", "平台商品ID同步聚水潭", "猫超商品同步聚水潭", "猫超推广商品同步聚水潭", "猫超推广商品信息同步聚水潭", "猫超开推广商品同步聚水潭", "推广商品同步聚水潭"]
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

日常同步：`tmcs_sync_jst_shop_goods`、`聚水潭商品信息同步猫超`、`猫超商品信息同步聚水潭`、`平台商品ID同步聚水潭`、`猫超商品同步聚水潭`

推广同步：`猫超推广商品同步聚水潭`、`猫超推广商品信息同步聚水潭`、`猫超开推广商品同步聚水潭`、`推广商品同步聚水潭`

```bash
# dry-run（安全预览）
python3 run.py workflow tmcs_sync_jst_shop_goods --dry-run
python3 run.py workflow tmcs_sync_jst_shop_goods --item-ids 1052305450766 --dry-run
```

中文入口：

```bash
python3 run.py 猫超商品同步聚水潭 --item-ids 1052305450766
python3 run.py 猫超商品同步聚水潭 --item-ids 1052305450766 --import-jst --import-mode cover
python3 run.py 猫超推广商品同步聚水潭 --item-ids 1052305450766
python3 run.py 猫超推广商品同步聚水潭 --item-ids 1052305450766 --import-jst --import-mode cover
```

> `猫超推广商品同步聚水潭` 由 `task.yaml` 注入 `--sync-mode promotion`，直接执行同一个 workflow。

支持参数：`--item-ids`、`--input-file`、`--warehouse-code`、`--shop-name`、`--sync-mode {normal,promotion}`、`--import-mode {ignore,cover}`、`--import-jst`、`--dry-run`。

## 业务目标

按商品ID查询猫超库存，生成聚水潭店铺商品导入 Excel，并可显式导入聚水潭；同时在桌面同步生成「猫超商品对应关系导入表」。日常同步默认把 `线上款式编码 / 平台店铺款式编码` 固定写 `2211424511313`；推广同步使用猫超返回的 `platform_item_id` 保留原推广商品款式编码。

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数 | 只解析 |
| `load_tmcs_goods` | 解析/去重商品ID（`input_loader`） | 只解析，无平台调用 |
| `query_tmcs_stock` | 经 Ops-Cli 查询猫超库存（只读） | **跳过，不查询真实平台** |
| `build_jst_import_excel` | 生成聚水潭导入 Excel **+ 桌面「猫超商品对应关系导入表」**（`excel_builder`） | **跳过，不生成 Excel** |
| `import_jst_shop_goods` | 经 Ops-Cli 导入聚水潭店铺商品 | **跳过，不导入** |
| `collect_artifacts` | 汇总产物与结果 | 只汇总 |

## 产物

- 聚水潭导入 Excel：`role=import`（成功表）、`role=failed`（失败表，若有），`platform=jst`，落 skill `output/`。
- 聚水潭导入表字段规则：
  - 日常同步（默认 `--sync-mode normal`）：`线上款式编码 = 平台店铺款式编码 = 2211424511313`。
  - 推广同步（`--sync-mode promotion` 或中文触发词 `猫超推广商品同步聚水潭`）：`线上款式编码 = 平台店铺款式编码 = platform_item_id`。
  - 其他字段保持原规则：`线上商品编码 = merchant_goods_code`、`平台店铺商品编码 = supplier_goods_id`、`原始商品编码 = merchant_goods_code`、`商品标识 = Retail`，`线上国标码 / 线上商品名称 / 线上颜色规格` 留空。
- **猫超商品对应关系导入表**：`role=correspondence`，落**桌面**（`desktop_dir`），固定文件名 `猫超商品对应关系导入表.xlsx`（每次覆盖）。列对齐用户模板：`平台店铺款式编码 / 平台店铺商品编码 / 线上商品名称 / 线上颜色规格 / 线上款式编码 / 线上商品编码 / 对应商品编码`。
  - `对应商品编码` = `线上商品编码` 经**条码规则**得出：归一化（去 `.0`、转大写）后到《聚水潭商品资料（最新）.xlsx》的「商品编码」池做精确 / 唯一模糊（互为子串）匹配；命中取聚水潭编码，多义/未命中保留归一化原值（与「更新猫超商品列表」的【条码】一致）。
  - `线上商品名称 / 线上颜色规格` 当前猫超库存接口未返回，留空。
  - 对应表生成失败不阻断主同步，错误记入该 step 的 `correspondence_error`。
  - 聚水潭主数据来自 `config/paths.yaml` 的 `jst_product_file`，桌面路径来自 `desktop_dir`。

## dry-run 安全策略

1. **零平台调用**：不查询猫超库存、不导入聚水潭。
2. **不写 Excel**：不生成导入表与桌面对应表。
3. 只解析并回显将处理的商品ID数量、仓库、店铺、导入模式。
4. 真实执行才查询库存、生成 Excel；**导入聚水潭仍必须显式 `--import-jst`**。

## 依赖能力

- `ops --json tmcs stock query`（猫超一盘货库存查询，只读）
- `ops --json jst shop-goods import`（聚水潭店铺商品导入）
- workflow 同包模块 `input_loader / excel_builder / cli_client / sync_config`
- 《聚水潭商品资料（最新）.xlsx》（`config/paths.yaml` 的 `jst_product_file`，供对应表条码匹配）

## 相关文件

- `运营自动化工具/workflows/tmcs_sync_jst_shop_goods/`
- `运营自动化工具/tasks/tmcs_sync_jst_shop_goods/task.yaml`
- `运营自动化工具/tasks/tmcs_promotion_sync_jst_shop_goods/task.yaml`
- `运营自动化工具/tasks/tmcs_promotion_sync_jst_shop_goods/task.yaml`

## Hermes 调用建议

日常同步优先使用 `猫超商品同步聚水潭`；推广商品同步使用 `猫超推广商品同步聚水潭`，不要再额外手写 `--sync-mode promotion`。真正写聚水潭前确认 `--import-jst` 与 `--import-mode`。

## Codex 开发建议

- 新增功能在 `workflows/tmcs_sync_jst_shop_goods/steps.py` 加 step。
- 新增中文触发词在 `tasks/<name>/task.yaml` 声明；固定差异用 `workflow_args` 注入，业务逻辑仍在同一个 workflow 内。
- 禁止在 workflow 层直接请求平台 URL / Cookie / Token；平台动作走 `clients/ops_cli_client.py`。
- 复用 workflow 同包的 `input_loader / excel_builder / cli_client / sync_config`，不重写业务算法。
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫。

<!-- AUTO-GENERATED:END -->
