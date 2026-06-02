---
type: workflow
status: active
platform: local
updated: 2026-06-02
source: auto-generated
workflow_id: buyer_show
---

# buyer_show — 买家秀打包

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

买家秀自动分组压缩登记

## 触发方式（触发词）

`buyer_show`, `买家秀自动化`, `买家秀打包`, `生成买家秀评价`, `评价图分组压缩`

```bash
# dry-run（安全预览）
python3 run.py workflow buyer_show --dry-run
```

旧命令（不变，走 `tasks/buyer_show.py`）：

```bash
python3 run.py buyer_show --buyer-show-path "/绝对路径/买家秀" --model "AQA-12D-838" --dry-run
python3 run.py buyer_show --buyer-show-path "/绝对路径/买家秀" --model "AQA-12D-838" --reset-rotation
```

新 workflow 入口：

```bash
python3 run.py workflow buyer_show --dry-run
python3 run.py workflow buyer_show --buyer-show-path "/绝对路径/买家秀" --model "AQA-12D-838" --dry-run
python3 run.py workflow buyer_show --buyer-show-path "/绝对路径/买家秀" --model "AQA-12D-838"   # 真实打包+回写
```

支持参数（透传给复用逻辑）：`--buyer-show-path`、`--model`、`--workbook`、`--groups`、`--batch`、`--images-per-group`、`--allow-total-shortage`、`--desktop`、`--reset-rotation`、`--rotation-key`、`--dry-run`。

> `--buyer-show-path` 与 `--model` 为真实执行必填；无这两个参数时 dry-run 会安全跳过（仅作占位预览）。

## 业务目标

_详见 `01-工作流/buyer_show.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、定位登记表、计算轮询 key | 缺参数/路径时安全跳过 |
| `scan_buyer_show_sources` | 匹配型号订单、按日期分批（`read_matches`） | 只读 |
| `select_groups` | 规划分组与轮询游标（`select_group_batches`） | 只读；分组不足时记 `can_execute=False` |
| `build_zip_packages` | 打包买家秀 zip（`package_zip`/`verify_zip`） | **跳过，不打包、不复制图片** |
| `update_register` | 备份 + 回写登记表 + 推进轮询游标 | **跳过，登记表与轮询状态零改写** |
| `collect_artifacts` | 汇总 zip、备份、轮询信息 | 只汇总 |

## 依赖能力

_详见 `01-工作流/buyer_show.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/buyer_show/`
- `运营自动化工具/tasks/buyer_show.yaml`

## Hermes 调用建议

⚠️ 需确认

```bash
# 推荐调用方式
python3 run.py workflow buyer_show --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/buyer_show/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
