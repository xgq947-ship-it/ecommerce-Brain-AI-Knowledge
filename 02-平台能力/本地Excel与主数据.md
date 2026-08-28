---
type: platform
status: active
updated: 2026-08-29
source: ai-updated
platform: local
---

# 本地 Excel 与主数据

<!-- AUTO-GENERATED:START -->

## 主数据文件

| 文件 | 路径 | 说明 |
|---|---|---|
| 猫超商品列表 | `主数据/猫超商品列表导出 (最新）.xlsx` | 由 `tmall_product_list` workflow 更新 |
| 聚水潭商品资料 | `主数据/聚水潭商品资料（最新）.xlsx` | 由 `jst_product_sync` workflow 更新 |
| 按摩椅资料表 | `主数据/按摩椅资料表.xlsx` | 手动维护，供 `jst_massage_chair_order_remark` 使用 |
| 爆款数据登记表 | 桌面注册工作簿或外部在线表格 | `jst_hot_sales_finance_fill` 可直接更新本地 xlsx，或用 `--emit-only` 输出落格片段供外层写在线表格 |

## 爆款财务工作簿

`jst_hot_sales_finance_fill` 通过 `config/hot_sales_finance_workbooks.json` 管理稳定的 `workbook_key`。本地模式用 Key 映射桌面 `.xlsx`；`--emit-only` 模式不读取 `filename`，注册表只作为 Key 白名单。一个店只允许一个 Key，企业微信模板链接由飞书配置维护，同 Key 必须一致。

Hermes 从飞书读取日期、店铺、工作簿 Key、子表和商品编码后生成请求 JSON；workflow 只消费本地请求文件，不直接访问飞书。

## 主数据更新流程

```bash
python3 run.py workflow jst_product_sync
python3 run.py workflow tmall_product_list
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --dry-run
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute
python3 run.py workflow jst_hot_sales_finance_fill --request-file <config.json> --execute --emit-only
```

## Excel 操作注意事项

### 爆款财务登记表

- 字段映射默认读取仓库内 `运营自动化工具/config/字段对应关系_最终版.md`，不再依赖会被清理的 Downloads。
- 只支持当前新版唯一列布局；含「实退数量 / 退货率」的老版布局已废弃，表头不匹配时在写前硬失败。
- 真实执行对全部工作簿先生成临时文件并复验，再原子替换；中途失败使用执行期间的瞬时副本回滚，结束后自动删除，不保留持久备份。
- 程序写 B/C/D/F/G/I/J/K/M/N/O/P/Q/R；E/H/L/S/T/U/V/X 是模板公式，W 日目标与 Y:AA 参数/评分区不写。目标行标准公式缺失、含 `#REF!` 或出现 `==IF(...)` 时修复，其它已有公式不覆盖。
- 接口缺少映射字段或商品组无正常返回行时写 0；疑似幽灵行先剔除，全部剔除后同样写 0。
- 人工字段只取 `66010313商品级-人工成本（除直播间人工外的）`；缺失或为空时写 0，并在 workflow 输出和 Artifact metadata 记录提醒，禁止使用“订单费用-人工维护”等粗口径兜底。
- 每个工作簿只登记 `output` Artifact；请求快照记录配置与执行指纹，不再登记 `backup` Artifact。
- `--dry-run` 不访问平台、不写 Excel；真实写入必须显式 `--execute`。
- `--execute --emit-only` 不读写本地 xlsx，只输出已跳过公式列的 `grid_writes.segments`；企业微信复制、写入和复验由外层 Hermes/wecom-cli 负责。

### ZIP/XML 局部补丁

部分 Excel 文件含有图片（DISPIMG / cellimages），必须用 ZIP/XML 局部补丁方式修改：

- 修改 `sheet1.xml` / `styles.xml`
- 不能用 openpyxl 整本覆盖（会破坏图片结构）
- 影响文件：刷单登记明细表、买家秀登记表

### ROI 测算 Excel 链路

```text
猫超商品列表.SKU编码 → 条码
条码 = 聚水潭商品资料.商品编码
→ 淘系控价 + 成本价
→ config/tmcs_sku_roi.json 费率参数
→ 计算保本/安全/理想 ROI
```

## 配置文件

| 配置 | 路径 | 说明 |
|---|---|---|
| 本机路径覆盖 | `运营自动化工具/config/paths.local.yaml` | 可选；默认由锚点和 `Path.home()` 推导 |
| 爆款工作簿注册表 | `运营自动化工具/config/hot_sales_finance_workbooks.json` | Key 白名单；本地模式同时映射桌面 xlsx，emit-only 不读取文件名 |
| 揽收监控 | `运营自动化工具/config/pickup_watch.json` | 时效规则、仓库班次、通知配置 |
| ROI 费率 | `运营自动化工具/config/tmcs_sku_roi.json` | 供货价系数、费率、利润率等 |

## 数据安全原则

- 主数据只在真实执行（非 dry-run）时写入。
- 所有写操作都在 workflow 层有 `not dry_run` 或显式 `--execute` 守卫。
- 月度刷单登记表含图片结构，用 ZIP/XML 补丁保护。
- 爆款财务登记表直接更新，不生成持久备份；多工作簿失败时必须通过瞬时副本回滚并清理副本。

<!-- AUTO-GENERATED:END -->
