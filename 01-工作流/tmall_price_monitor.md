---
type: workflow
status: active
updated: 2026-06-21
source: auto-generated
workflow_id: tmall_price_monitor
cn_name: "天猫商品价格监控"
platform: "tmcs"
hermes_auto: true
dry_run_cmd: "python3 run.py 天猫商品价格监控 --item-id 1006136614102 --dry-run"
run_cmd: "python3 run.py 天猫商品价格监控 --item-id 1006136614102"
triggers: ["tmall_price_monitor", "天猫商品价格监控", "天猫价格监控", "天猫控价监控", "商品控价监控"]
---

# 天猫商品价格监控 (`tmall_price_monitor`)

<!-- AUTO-GENERATED:START -->

## 状态

active

## 所属平台

tmcs

## 中文名称

天猫商品价格监控

## 触发方式（触发词）

`tmall_price_monitor`, `天猫商品价格监控`, `天猫价格监控`, `天猫控价监控`, `商品控价监控`

```bash
python3 run.py workflow tmall_price_monitor --item-id 1006136614102 --dry-run
python3 run.py 天猫商品价格监控 --item-id 1006136614102 --dry-run
```



## 业务目标

输入天猫商品ID或完整天猫商品链接，自动用猫超商品列表匹配条码，再用聚水潭商品资料匹配淘系控价；
调用 Ops-Cli 读取淘宝买家端到手价，与控价对比后产出 Excel/JSON。

实时价读取属于平台层能力：纯商品ID会先由 Ops-Cli 查询猫超商品列表 `searchItem`，读取该行 `mid` 并自动补成带 `mi_id` 的天猫详情链接；
输入本身是完整商品链接时原样保留 `mi_id` 等营销参数。没有完整链接时，Ops-Cli 再捕获
`mtop.taobao.detail.data.get` 的结构化到手价，失败时回退 PC 页面。PC 兜底优先解析
`领券后 / 领消费券后 / 平台加补后 / 加补后 / 到手价` 等文案，再回退 DOM 主价和文本正则。
workflow 只消费 `ops --json tmall price get` 的 rows。

`mi_id` 等活动上下文不能由商品ID稳定计算，必须来自猫超商品列表/API 的 `mid`、平台活动入口或完整商品链接。
如果自动补全失败且只抓到天猫超市裸价/普通价，Ops-Cli 会返回 `capture_status=price_context_missing`，
workflow 状态显示为「价格上下文缺失」，不会把该裸价判成“正常”。

## 执行流程（Steps）

| step | 说明 |
|---|---|
| `check_inputs` | 解析商品ID输入（单个/批量/CSV） |
| `resolve_control_prices` | 读猫超+聚水潭，匹配淘系控价（输出文件路径、各商品匹配状态、控价） |
| `fetch_realtime_prices` | 只对匹配到控价的商品调 `ops tmall price get` 抓实时价 |
| `compare_prices` | 控价对比、差价、状态判定 |
| `notify_login_if_needed` | 登录态失效/滑块验证时只记录异常商品，不发送通知 |
| `write_outputs` | 写出 Excel 与 JSON，记录 Artifact |
| `collect_outputs` | 汇总最终结果 |

## 依赖能力

- Ops-Cli：`ops --json tmall price get`
- 本地主数据：猫超商品列表、聚水潭商品资料

## 相关文件

- `运营自动化工具/workflows/tmall_price_monitor/`
- `运营自动化工具/tasks/tmall_price_monitor.yaml`
- `Ops-Cli/src/ops_cli/platforms/tmall/item_price.py`

## Hermes 调用建议

✅ 可自动调用

需要商品ID或完整商品链接；用户未提供时先追问。纯商品ID会自动尝试从猫超商品列表补全 `mi_id` 活动链接。
若返回「价格上下文缺失」，不要解释为价格正常，应要求用户复制完整链接后重跑。
dry-run 不访问天猫；真实模式若出现登录失效/滑块，只记录异常，不发送通知。

```bash
# 单品执行
python3 run.py workflow tmall_price_monitor --item-id 1006136614102
# 安全预览（不写入/不发送）
python3 run.py workflow tmall_price_monitor --item-id 1006136614102 --dry-run
```

## Codex 开发建议

- 新增功能时在 `workflows/tmall_price_monitor/steps.py` 中添加新 step
- 禁止在此 workflow 层直接请求平台 URL / Cookie / Token
- 必须支持 `--dry-run`，危险操作用 `if not ctx.dry_run:` 守卫

<!-- AUTO-GENERATED:END -->

---
_以下为人工补充区域，重复运行不会覆盖_
