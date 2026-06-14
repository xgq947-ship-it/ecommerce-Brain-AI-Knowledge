---
type: workflow
status: active
updated: 2026-06-06
source: ai-updated
workflow_id: organize_buyer_show
cn_name: "买家秀文件整理"
platform: "local"
hermes_auto: false
dry_run_cmd: "python3 run.py workflow organize_buyer_show --path XXX --dry-run"
run_cmd: "python3 run.py 买家秀文件整理 --path XXX --execute"
triggers: ["organize_buyer_show", "买家秀文件整理", "整理买家秀文件", "买家秀整理", "整理买家秀"]
---

# 买家秀文件整理（删低质 + 去 SKU 层级平铺）

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local

## 中文名称

买家秀文件整理（删低质 + 去 SKU 层级平铺）

## 触发方式（触发词）

`买家秀文件整理`、`整理买家秀文件`、`买家秀整理`、`整理买家秀`

```bash
# 预览（安全，只扫描分类，绝不删除/移动）
python3 run.py workflow organize_buyer_show --path "/绝对路径/买家秀" --dry-run

# 真正执行（删除不可逆，必须显式 --execute）
python3 run.py workflow organize_buyer_show --path "/绝对路径/买家秀" --execute

# 旧中文命令（走 tasks/organize_buyer_show.py 薄 wrapper）
python3 run.py 买家秀文件整理 --path "/绝对路径/买家秀" --execute
```

## 业务目标

把 Hermes skill `organize-buyer-show` 升级为 step 化流程，对买家秀数据包做两步整理：

1. **删低质**：删除图片 ≤N 张的低质量买家秀（默认 N=3）。
2. **去层级**：把所有买家秀从 SKU 子目录平铺到根目录，并清理空目录。

递归定位「含图片、无子目录」的买家秀叶子目录，支持多层嵌套。纯本地文件操作，不涉及任何平台调用。与既有 `buyer_show`（自动分组/压缩/登记表回写）是两个独立功能。

## 执行流程

| step | 作用 | dry-run / 无 --execute 行为 |
|------|------|------------------------------|
| `check_inputs` | 解析参数、校验路径存在 | 缺 `--path`/路径不存在时安全跳过 |
| `scan_preview` | 递归扫描买家秀叶子目录、按阈值分类 | 只读，照常执行 |
| `delete_low_quality` | `shutil.rmtree` 删除 ≤阈值 的买家秀 | **跳过**，只报 would_delete |
| `flatten_sku` | 移买家秀到根目录 + `os.rmdir` 清空目录 | **跳过**，不移动任何文件 |
| `verify_collect` | 列出最终买家秀与图片数 | 只读汇总 |

## 安全策略

1. **删除不可逆，双重保护**：破坏性动作只在 `非 --dry-run` **且** 带 `--execute` 时执行，两个条件缺一即只预览。
2. **dry-run 零改写**：`delete_low_quality` / `flatten_sku` 全部跳过，不删除、不移动、不清目录。
3. **重名冲突中止**：平铺前检查根目录重名，有冲突立即 `failure_result` 中止，未移动任何文件。
4. **空目录才清**：用 `os.rmdir`，非空目录自动跳过，杜绝误删未识别内容。

## 依赖能力

- 纯本地文件操作（Python `shutil` / `os`），无平台依赖
- 无猫超 / 聚水潭 / 浏览器 / Cookie / Token 调用

## 相关文件

- `运营自动化工具/workflows/organize_buyer_show/`
- `运营自动化工具/tasks/organize_buyer_show.py`
- `运营自动化工具/tasks/organize_buyer_show.yaml`

## 输入

- `--path`：买家秀目标根目录（真实执行必填）
- `--min-images`：删除阈值，图片数 ≤ 该值视为低质（默认 `3`）
- `--no-flatten`：只删低质，不去 SKU 层级
- `--execute`：真正执行删除/平铺（破坏性动作显式开关）
- `--dry-run`：只预览，不做任何改动

## 输出

- 删除的低质买家秀列表（would_delete / deleted）
- 平铺移动结果与清理的空目录
- 最终买家秀清单与各自图片数

## Hermes

破坏性删除/移动，**不在自动安全白名单**（⚠️ 需确认）：先 dry-run 预览分类，确认 `--path`、`--min-images` 后再带 `--execute`。

## Codex

纯本地文件操作，禁止在本 workflow 引入平台 URL / Cookie / Token；破坏性动作必须 `if not ctx.dry_run and execute:` 双守卫。

## 已知问题

买家秀叶子目录依赖「含图片、无子目录」判定；非常规嵌套结构可能识别不到。

## 下次优化

支持自定义图片后缀白名单、平铺重名自动改名策略。

<!-- AUTO-GENERATED:END -->
