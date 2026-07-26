---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: company_nas_index
cn_name: "更新公司网盘索引"
platform: "local/nas"
hermes_auto: true
dry_run_cmd: "python3 run.py 更新公司网盘索引 --dry-run"
run_cmd: "python3 run.py 更新公司网盘索引"
triggers: ["company_nas_index", "扫描公司网盘目录", "更新公司网盘索引", "建立NAS目录索引", "公司网盘目录层级记录", "搜索公司网盘文件"]
---

# 更新公司网盘索引 (`company_nas_index`)

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

local/nas

## 中文名称

更新公司网盘索引

## 触发方式（触发词）

`company_nas_index`, `扫描公司网盘目录`, `更新公司网盘索引`, `建立NAS目录索引`, `公司网盘目录层级记录`

```bash
# dry-run（安全预览）
python3 run.py workflow company_nas_index --dry-run
```

中文兼容入口（`tasks/company_nas_index.yaml` 直接映射本 workflow）：

```bash
python3 run.py 更新公司网盘索引 --dry-run
python3 run.py 更新公司网盘索引                # 真实写索引
python3 run.py 更新公司网盘索引 奥克斯          # 搜索关键词
```

workflow 入口：

```bash
python3 run.py workflow company_nas_index --dry-run
python3 run.py workflow company_nas_index                  # 真实写索引
python3 run.py workflow company_nas_index 奥克斯 --dry-run  # 搜索（只读现有索引）
```

支持参数（透传给复用逻辑）：位置 `query`（搜索关键词）、`--root`、`--max-depth`、`--include-files`、`--keep-mounted`、`--limit`、`--dry-run`。

## 业务目标

_详见 `01-工作流/company_nas_index.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、判定 build/search 模式 | 只解析 |
| `scan_nas` | 挂载 NAS + 只读扫描目录（或 search 模式查现有索引） | 只读扫描；失败安全降级 |
| `build_index` | 汇总品牌/类目/文件统计 | 纯计算 |
| `save_index` | 写 JSON/MD/CSV 索引 | **跳过：不写正式索引文件** |
| `collect_artifacts` | 汇总产物、收尾卸载 NAS | 汇总 + 卸载 |

## 依赖能力

_详见 `01-工作流/company_nas_index.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/company_nas_index/`
- `运营自动化工具/tasks/company_nas_index.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow company_nas_index
# 安全预览（不写入/不发送）
python3 run.py workflow company_nas_index --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/company_nas_index/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
