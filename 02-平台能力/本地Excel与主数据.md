---
type: platform
status: active
updated: 2026-08-24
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
| 爆款数据登记表 | `~/Desktop/（拼多多）苏泊尔按摩器材旗舰店（何铭杰）爆款数据登记表.xlsx` | 由 `jst_hot_sales_finance_fill` 查询昨日商品利润后更新三个财务子表 |

## 主数据更新流程

```bash
python3 run.py workflow jst_product_sync
python3 run.py workflow tmall_product_list
python3 run.py workflow jst_hot_sales_finance_fill --dry-run
python3 run.py workflow jst_hot_sales_finance_fill --execute
```

## Excel 操作注意事项

### 爆款财务登记表

- 字段映射默认读取 `~/Downloads/字段对应关系_最终版.md`。
- 真实执行先写临时文件并复验，再备份原文件并原子替换。
- 只写源数据列和星期，保留模板既有公式、样式、日目标与参数区。
- `--dry-run` 不访问平台、不写 Excel；真实写入必须显式 `--execute`。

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
| 揽收监控 | `运营自动化工具/config/pickup_watch.json` | 时效规则、仓库班次、通知配置 |
| ROI 费率 | `运营自动化工具/config/tmcs_sku_roi.json` | 供货价系数、费率、利润率等 |

## 数据安全原则

- 主数据只在真实执行（非 dry-run）时写入。
- 所有写操作都在 workflow 层有 `not dry_run` 或显式 `--execute` 守卫。
- 月度刷单登记表含图片结构，用 ZIP/XML 补丁保护。
- 爆款财务登记表原位更新前必须生成备份。

<!-- AUTO-GENERATED:END -->
