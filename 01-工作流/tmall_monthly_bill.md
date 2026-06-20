---
type: workflow
status: active
updated: 2026-06-20
source: auto-generated
workflow_id: tmall_monthly_bill
cn_name: "猫超账单整理"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 猫超账单整理 --dry-run"
run_cmd: "python3 run.py 猫超账单整理"
triggers: ["tmall_monthly_bill", "猫超账单整理"]
---

# tmall_monthly_bill — 猫超月账单整理

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

猫超月账单整理

## 触发方式（触发词）

`process_maochao_bills`, `运行猫超账单整理`, `整理猫超账单`, `猫超账单整理`, `处理猫超月账单数据`

```bash
# dry-run（安全预览）
python3 run.py workflow tmall_monthly_bill --dry-run
```



## 业务目标

_详见 `01-工作流/tmall_monthly_bill.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析并校验 HDB 目录、工作区、商品表/聚水潭资料路径 | 正常校验（只读） |
| `check_local_sources` | 加载处理模块，列出本地 HDB 与匹配的对账单列表 | 正常（只读，无文件不报错） |
| `download_tmcs_bill` | 缺源时经 Ops-Cli 下载 HDB 与对账单列表 | 跳过，不触发真实下载 |
| `download_promotion_bill` | 经 Ops-Cli 下载万象台/智多星推广账单 | 跳过 |
| `validate_sources` | 合并行、映射、构建各表、校验开票金额 | 本地无源则跳过 |
| `process_excel` | 组装并写出 `猫超{month}月账单数据表格.xlsx` | 跳过写文件，仅给出计划输出路径 |
| `collect_artifacts` | 汇总 HDB/对账单/推广账单/最终表为 Artifact | 记录可见产物 |

## 依赖能力

_详见 `01-工作流/tmall_monthly_bill.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/tmall_monthly_bill/`
- `运营自动化工具/tasks/tmall_monthly_bill/task.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow tmall_monthly_bill
# 安全预览（不写入/不发送）
python3 run.py workflow tmall_monthly_bill --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmall_monthly_bill/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
