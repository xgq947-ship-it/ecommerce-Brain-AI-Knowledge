---
type: workflow
status: active
updated: 2026-09-04
source: ai-updated
workflow_id: pdd_goods_data_query
cn_name: "拼多多商品数据查询"
platform: pdd
hermes_auto: false
dry_run_cmd: "python3 run.py 拼多多商品数据查询 --goods-id 993378518512 --dry-run"
run_cmd: "python3 run.py 拼多多商品数据查询 --goods-id 993378518512"
triggers: ["pdd_goods_data_query", "拼多多商品数据查询", "拼多多商品数据", "拼多多商品ID查询", "拼多多商品经营数据", "拼多多查商品数据"]
---

# 拼多多商品数据查询

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

pdd

## 中文名称

拼多多商品数据查询

## 触发方式（触发词）

`拼多多商品数据查询`, `拼多多商品数据`, `拼多多商品ID查询`, `拼多多商品经营数据`, `拼多多查商品数据`

```bash
# dry-run：不访问平台、不写结果文件
python3 run.py 拼多多商品数据查询 --goods-id 993378518512 --dry-run

# 真实只读 HTTP：默认返回全部可用周期（日/周/月/自然周/自然月）
python3 run.py 拼多多商品数据查询 --goods-id 993378518512

# 指定粒度：day / week / month / calendar-week / calendar-month
python3 run.py workflow pdd_goods_data_query --goods-id 993378518512 --granularity month

# 自定义某一天（近 30 天内）
python3 run.py workflow pdd_goods_data_query --goods-id 993378518512 --granularity custom --date 2026-09-02
```

## 业务目标

按店铺商品 ID 查询该商品的经营数据，支持 日（昨日）/ 周（近 7 天）/ 月（近 30 天）/ 自然周 / 自然月 / 自定义某一天 粒度。底层一次调用拼多多商品数据后台（`mms.pinduoduo.com`）的 `queryGoodsStat` 接口即可拿到全部汇总周期与最近 30 天逐日明细，只读不写平台。

## 执行流程（Steps）

| Step | 说明 |
|---|---|
| `check_inputs` | 解析并校验 `--goods-id / --granularity / --date` 与 dry-run |
| `fetch_goods_stat` | 逐商品通过 Ops-Cli HTTP 读取商品数据 |
| `build_report` | 纯业务：按粒度挑选视图、生成可读预览 |
| `write_artifact` | 写 JSON 结果产物并登记 Artifact |
| `collect_outputs` | 汇总视图、HTTP 命令与安全标记 |

## 粒度说明

- `all`（默认）：返回全部有数据的周期。
- `day` → 昨日；`week` → 近 7 天；`month` → 近 30 天；`calendar-week` → 自然周；`calendar-month` → 自然月。
- `custom` + `--date`：从最近 30 天逐日明细中取指定某一天；超窗或平台无该日记入 `missing`，不报错。

## 依赖能力

- `clients/ops_cli_client.py`：业务层调用 Ops-Cli 的唯一桥接。
- `ops --json pdd goods stat`：商品数据后台 9222 动态登录态 / 敏感 HAR HTTP 查询。
- `WorkflowRunner` 与 `Artifact`：step 运行记录和 JSON 结果产物。

## HTTP 与安全边界

- 数据读取统一走 `clients/ops_cli_client.py -> ops --json pdd goods stat`。
- 商品数据后台在 `mms.pinduoduo.com`，与推广后台 `yingxiao.pinduoduo.com` 分属两套控制台，由 Ops-Cli 平台层的 host profile 处理；业务层不含任何平台 URL/Cookie/Token/Selector/Playwright/CDP。
- 登录态优先用 SessionHub 9222：全自动，无需先手动打开商品页；9222 落到已登录的商品数据页后直接在页面内 fetch `queryGoodsStat`（页面自动注入 anti-content），也可 `--session-har` 传敏感 HAR 回退。
- 只读能力，`platform_write_performed` 固定为 `false`。
- dry-run 不调用 Ops-Cli、不访问平台、不写结果文件。

## Artifact

真实模式写入 `runtime/artifacts/pdd_goods_data_query/goods_data_YYYYMMDD_HHMMSS.json`，登记 `type=json / role=goods_data / platform=pdd`。

## Hermes 调用建议

⚠️ 需确认（按需人工触发）

该 workflow 只读平台数据、无外部触达动作，但需人工提供具体商品 ID 与粒度，属按需查询而非定时任务，默认不进入 Hermes 自动调度白名单。

## 相关文件

- `运营自动化工具/workflows/pdd_goods_data_query/`
- `运营自动化工具/tasks/pdd_goods_data_query.yaml`
- `Ops-Cli/src/ops_cli/platforms/pdd/goods_data.py`

<!-- AUTO-GENERATED:END -->
