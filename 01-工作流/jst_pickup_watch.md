---
type: workflow
status: active
updated: 2026-07-04
source: auto-generated
workflow_id: jst_pickup_watch
cn_name: "聚水潭揽收监控"
platform: "jst"
hermes_auto: true
dry_run_cmd: "python3 run.py 聚水潭揽收监控 --dry-run"
run_cmd: "python3 run.py 聚水潭揽收监控 --notify"
triggers: ["jst_pickup_watch", "聚水潭揽收监控", "聚水潭订单揽收监控", "订单揽收异常提醒"]
---

# jst_pickup_watch — 聚水潭揽收监控

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

jst

## 中文名称

聚水潭揽收监控

## 触发方式（触发词）

`jst_pickup_watch`, `聚水潭揽收监控`, `聚水潭订单揽收监控`, `订单揽收异常提醒`

```bash
# dry-run（安全预览）
python3 run.py workflow jst_pickup_watch --dry-run
```

中文兼容入口（`tasks/jst_pickup_watch.yaml` 直接映射本 workflow）：

```bash
python3 run.py 聚水潭揽收监控 --dry-run
python3 run.py 聚水潭揽收监控 --hours 48 --dry-run
python3 run.py 聚水潭揽收监控 --notify
```

workflow 入口：

```bash
python3 run.py workflow jst_pickup_watch --dry-run
python3 run.py workflow jst_pickup_watch --hours 48 --dry-run
python3 run.py workflow jst_pickup_watch --notify        # 真实执行 + 有异常时发微信
```

支持参数（透传给复用逻辑）：`--hours N`、`--notify`、`--debug`、`--dry-run`。

## 业务目标

_详见 `01-工作流/jst_pickup_watch.md` 人工描述区域_

## 执行流程（Steps）

| step | 作用 | dry-run 行为 |
|------|------|--------------|
| `check_inputs` | 解析 `--hours/--notify/--debug/--dry-run` | 只解析 |
| `load_config` | 读取 `config/pickup_watch.json`，确定检查小时数 | 只读 |
| `fetch_pickup_watch_data` | 经 Ops-Cli 拉取近 N 小时付款订单与轨迹 | 透传 `--dry-run`，平台层用模拟订单，**不请求真实聚水潭** |
| `analyze_abnormal_orders` | 复用 `evaluate_orders` 计算风险并生成提醒文案 | 纯计算 |
| `notify_if_needed` | 有异常时按策略发送微信 | **只产出 preview，绝不发送真实微信** |
| `collect_outputs` | 汇总异常订单号、计数、通知结果到 outputs | 同左 |

## 依赖能力

_详见 `01-工作流/jst_pickup_watch.md` 人工描述区域_

## 相关文件

- `运营自动化工具/workflows/jst_pickup_watch/`
- `运营自动化工具/tasks/jst_pickup_watch.yaml`

## Hermes 调用建议

✅ 可自动调用

无参数即按 workflow 默认行为直接执行，无需追问参数。

```bash
# 直接执行（按默认参数）
python3 run.py workflow jst_pickup_watch
# 安全预览（不写入/不发送）
python3 run.py workflow jst_pickup_watch --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/jst_pickup_watch/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->
