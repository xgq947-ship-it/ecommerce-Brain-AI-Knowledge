---
type: platform-capability
status: active
platform: local
updated: 2026-06-16
source: auto-generated
---

# 本地 Excel 与主数据

<!-- AUTO-GENERATED:START -->

## 主数据文件

| 文件 | 路径 | 说明 |
|---|---|---|
| 猫超商品列表 | `主数据/猫超商品列表导出 (最新）.xlsx` | 由 `tmall_product_list` workflow 更新 |
| 聚水潭商品资料 | `主数据/聚水潭商品资料（最新）.xlsx` | 由 `jst_product_sync` workflow 更新 |
| 按摩椅资料表 | `主数据/按摩椅资料表.xlsx` | 手动维护，配置键 `massage_chair_mapping_file`，供 `jst_massage_chair_order_remark` 使用 |

## 主数据更新流程

```bash
# 更新聚水潭商品资料
python3 run.py workflow jst_product_sync

# 更新猫超商品列表
python3 run.py workflow tmall_product_list
```

## Excel 操作注意事项

### ZIP/XML 局部补丁

部分 Excel 文件含有图片（DISPIMG / cellimages），必须用 ZIP/XML 局部补丁方式修改：

- 修改 `sheet1.xml` / `styles.xml`
- **不能**用 openpyxl 整本覆盖（会破坏图片结构）
- 影响文件：刷单登记明细表、买家秀登记表

### ROI 测算 Excel 链路

```
猫超商品列表.SKU编码 → 条码
条码 = 聚水潭商品资料.商品编码
→ 淘系控价 + 成本价
→ config/tmcs_sku_roi.json 费率参数
→ 计算保本/安全/理想 ROI
```

## 配置文件

| 配置 | 路径 | 说明 |
|---|---|---|
| 本机路径覆盖 | `运营自动化工具/config/paths.local.yaml` | 可选；路径默认由 `core/config_loader.py` 从仓库位置 + `Path.home()` 自动推导，仅 NAS 等无法推导的项需覆盖；与旧 `paths.yaml` 均 gitignore |
| 揽收监控 | `运营自动化工具/config/pickup_watch.json` | 时效规则、仓库班次、通知配置 |
| ROI 费率 | `运营自动化工具/config/tmcs_sku_roi.json` | 供货价系数、费率、利润率等 |

> 路径配置：换机 / 他人 clone 默认零配置（主数据、刷单数据、`~/Desktop`、`~/Downloads`、微信目录均自动推导/探测）。首次可跑 `python3 run.py setup` 体检并生成 `paths.local.yaml`。

## 数据安全原则

- 主数据只在真实执行（非 dry-run）时写入
- 所有写操作都在 workflow 层有 `not dry_run` 守卫
- 月度刷单登记表含图片结构，用 ZIP/XML 补丁保护

<!-- AUTO-GENERATED:END -->
