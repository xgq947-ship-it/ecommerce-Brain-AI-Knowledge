---
type: platform
status: active
updated: 2026-08-27
source: ai-updated
platform: jd
---

# jd京准通快车

<!-- AUTO-GENERATED:START -->

## 定位

`Ops-Cli/src/ops_cli/platforms/jd/` 封装京准通快车的平台能力。业务层只通过 `ops --json jd ...` 调用，不接触平台 URL、Cookie、签名或浏览器控制。

## 已落地命令

```bash
ops --json jd auth check
ops --json jd kuaiche plan list --name-prefix AUTO_
ops --json jd kuaiche plan orders --plan-id <ID>
ops --json jd kuaiche plan create --sku-id <SKU> --plan-name <AUTO_名称> --budget <日预算> --target-cpa <成交成本>
ops --json jd kuaiche plan create --sku-id <SKU> --plan-name <AUTO_名称> --budget <日预算> --target-cpa <成交成本> --auto-enable --execute
ops --json jd kuaiche plan enable --plan-id <ID> --expected-plan-name <AUTO_名称> --execute
ops --json jd kuaiche plan disable --plan-id <ID> --expected-plan-name <AUTO_名称> --execute
ops --json jd kuaiche plan delete --plan-id <ID> --expected-plan-name <AUTO_名称> --execute
```

所有命令支持 `--dry-run`。create、enable、disable、delete 默认不写平台，真实写入必须显式传 `--execute`。

## 9222 与签名边界

- 登录态只来自 SessionHub 9222 中已登录的京准通页面。
- 需要风控签名的请求在当前页面内走 XMLHttpRequest，由线上前端 `JztHttpHook` 现场生成短时签名。
- Cookie、签名和一次性票据不离开浏览器，不进入 Python、日志、runtime context 或知识库。
- 只读接口失败可按错误类型恢复；创建和删除写请求永不自动重试。

## 创建方式

生产创建以当前官方表单为请求体来源：选择 SKU，设置日预算、目标成交成本和计划名，在路由层截获并终止官方创建请求；平台此时没有收到写入。Ops-Cli 校验捕获 body 后，在同一页面生成新签名并单次重放创建，再按需启用。

官方表单选品后会自动加入关键词、定向商品和定向类目。Ops-Cli 截获官方请求体后、真正 HTTP 提交前，固定将 `adGroupCreateCommand.keywordList` 与 `commodityDeliveryList` 清空，等价于页面分别执行两次“清空已选”并确认；单 SKU 与批量 workflow 无需新增配置。创建提交前强制核对计划名、预算、目标成交成本、SKU、两个数组均为空以及必需策略票据。

## 状态与删除保护

启停和删除均先按计划 ID 回读并核对精确名称。删除额外要求名称以 `AUTO_` 开头，单次只允许一个计划 ID；写入前保存完整指标，写入后再次查询确认计划不存在。

## 指标口径

计划列表固定使用点击口径、15 天归因窗口。金额统一为 float，计数统一为 int。出单判定固定使用 `metrics.total_order_cnt >= 1`，平台层只输出数据，不决定是否轮换。

## 结构化错误

登录、SKU、签名、准备链、创建、启停、名称冲突、名称不一致、非工具计划、计划不存在和平台请求异常均返回明确 `error_code / retryable / recovery_hint`。签名过期发生在写请求时不可重试。

## 已验证

2026-08-26 已完成真实创建、自动启用、状态与预算回读、零指标订单读取、安全删除及删除后精确查无残留。2026-08-27 已用真实 SKU 完成无写入 HTTP 预览，确认待提交请求中的关键词、定向商品和定向类目数量均为 0。具体接口契约见主仓库 `Ops-Cli/docs/jd_kuaiche_http.md`。

<!-- AUTO-GENERATED:END -->
