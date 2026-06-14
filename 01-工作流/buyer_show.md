---
type: workflow
status: active
updated: 2026-06-07
source: ai-updated
workflow_id: buyer_show
cn_name: "买家秀自动化"
platform: "local"
hermes_auto: true
dry_run_cmd: "python3 run.py buyer_show --buyer-show-path XXX --model XXX --dry-run"
run_cmd: "去掉 `--dry-run"
triggers: ["buyer_show", "买家秀自动化", "买家秀打包", "生成买家秀评价", "评价图分组压缩"]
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

`buyer_show`、`买家秀自动化`、`买家秀打包`、`生成买家秀评价`、`评价图分组压缩`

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

> `--buyer-show-path` 为唯一硬性必填项。`--model` 缺省时会**自动推断**（见下）；无 `--buyer-show-path` 时 dry-run 会安全跳过（仅作占位预览）。

### 只给买家秀路径时：自动推断默认型号

当只传 `--buyer-show-path`、不带 `--model` 时，`check_inputs` 会从刷单登记表自动定位**第一条「买家秀是否自动生成」为空（尚未生成）且订单编号有值的订单**，取该行「名称」整串作为型号（例如「【奥克斯】按摩靠垫AQA-24D-820(蓝色)」），再交给 `read_matches` 做子串匹配，即**只获取同一型号**（同名称/规格/颜色）的全部待处理订单，其余流程与显式指定 `--model` 完全一致。

- 显式传了 `--model` 时不触发自动推断，以用户指定为准。
- 登记表缺「买家秀是否自动生成」列、或没有任何为空的待处理订单时给出清晰报错（dry-run 下安全跳过）。
- `check_inputs` 输出 `model`、`model_auto_detected` 便于核对推断结果。

## 业务目标

_详见 `01-工作流/buyer_show.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析参数、定位登记表、计算轮询 key；缺 `--model` 时自动推断默认型号 | 缺参数/路径时安全跳过 |
| `scan_buyer_show_sources` | 匹配型号订单、按日期分批（`read_matches`） | 只读 |
| `select_groups` | 规划分组与轮询游标（`select_group_batches`） | 只读；分组不足时记 `can_execute=False` |
| `build_zip_packages` | 打包买家秀 zip（`package_zip`/`verify_zip`） | **跳过，不打包、不复制图片** |
| `update_register` | 回写登记表 + 推进轮询游标 | **跳过，登记表与轮询状态零改写** |
| `collect_artifacts` | 汇总 zip、轮询信息 | 只汇总 |

## 依赖能力

_详见 `01-工作流/buyer_show.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/buyer_show/`
- `运营自动化工具/tasks/buyer_show.yaml`

## Hermes 调用建议

✅ 可自动调用

只给 `--buyer-show-path` 也能跑：型号会自动从登记表推断，无需追问 `--model`。

```bash
# 直接执行（按默认参数）
python3 run.py workflow buyer_show
# 只给路径，型号自动推断
python3 run.py workflow buyer_show --buyer-show-path "/绝对路径/买家秀"
# 安全预览（不写入/不发送）
python3 run.py workflow buyer_show --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/buyer_show/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
