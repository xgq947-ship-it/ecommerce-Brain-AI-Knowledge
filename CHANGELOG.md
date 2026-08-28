# CHANGELOG

> 知识库变更摘要，最新在上。workflow 完整清单以 `00-总览/当前项目状态.md` 为准。

## 2026-08-29

- 同步 `jst_hot_sales_finance_fill` 的新版唯一列布局；老版「实退数量 / 退货率」兼容已删除。
- 同步 `--execute --emit-only`：不读写本地 xlsx，只输出已跳过公式列的 `grid_writes`，由外层 Hermes/wecom-cli 写企业微信在线表格并回读复验。
- 明确工作簿注册表在 emit-only 下只作为 Key 白名单；企业微信模板链接由飞书配置维护，同 Key 必须一致。
- 新增 Hermes 提示词底稿索引、在线填表提示词说明和飞书配置迁移说明。
- 项目 README/runtime 文档取消不完整的重复 workflow 清单，统一指向 `run.py --list` 与确定性派发表。

## 2026-06-18

- 新增 `revenue_query` 通用营业额查询 workflow，默认查询今天、默认店铺 `qiming`，支持 `--date` 与 `--shop` 切换。
- `revenue_query` 已纳入 Hermes 可自动调用白名单，小时销售自动化统一调用 workflow，不再直接拼 `ops jst order stats ...`。
- 修复并记录 `jst order stats --date today` 的日期替换链路，避免继续使用 learn 阶段模板里的硬编码日期。

## 2026-06-14

- **架构（ADR-003）：workflow 路由信息单源化 + 派发表确定性生成。**
  - 26 个 `01-工作流/<id>.md` frontmatter 补齐机读字段（cn_name / platform / triggers / hermes_auto / dry_run_cmd / run_cmd），成为路由唯一真相源。
  - 新增 `scripts/gen_workflow_dispatch.py`：从 frontmatter 确定性生成 `Workflow命令映射表.md`（全量派发表 + 触发词反查），幂等。
  - 4 张重复 workflow 表合 1：系统能力地图回归平台层能力，自动化工作流总览 / 当前项目状态去全量表改指针。
  - 校验器新增 `dispatch/fresh`（派发表过期即 ERROR）、`frontmatter_hermes`（hermes_auto 与白名单不符即 ERROR）。
  - 生成器接入 `ai_knowledge_base_update` workflow（新增 `regenerate_dispatch` 步骤，落盘后、校验前自动重建）与 `finalize_ai_knowledge_base.py`；prompt 改为让 AI 维护 workflow frontmatter，不再手写派发表。
- 修复「系统能力地图」漏列 `tmcs_marketing_risk_warning`（此前列表只有 25 行却声称 26 个）。
- 收敛重复的「必读顺序」清单：以 `00-总览/Hermes读取入口.md` 为唯一权威，`AGENTS.md`、`KNOWLEDGE_INDEX.md` 改为指针。
- 校验器把派发表的 workflow 覆盖检查从 WARN 升级为 ERROR，杜绝"数量对得上但表里缺行"的漂移。
- `99-归档/` 增加 `.gitkeep`，避免空目录被 git 丢弃后校验缺目录。
- 清理冗余薄指针文件：删除 `CURRENT_STATE.md` / `WORKFLOW_INDEX.md` / `PROJECT_CONTEXT.md`，项目上下文速览并入 `KNOWLEDGE_INDEX.md`，校验器 `REQUIRED_FILES` 同步移除。

## 2026-06-13

- 新增 `tmcs_marketing_risk_warning`（猫超营销端风险预警）。
- 新增 `organize_buyer_show`（买家秀文件整理：删低质 + 去 SKU 层级平铺，纯本地、破坏性动作需 `--execute`）。
- 新增 `jst_order_logistics`（聚水潭订单物流轨迹查询，平台读取经 Ops-Cli，dry-run 不发起真实查询）。
- 新增 `tmcs_priority_promotion_plan_create`（按优先推广清单批量调用智多星建计划）。
- 新增 `ai_knowledge_base_update`，把知识库更新从规则脚本切到固定提示词 + 当前 AI 会话理解；`scripts/sync_ai_knowledge_base.py` 降级为 legacy / fallback。
- `scripts/validate_ai_knowledge_base.py` 增加总览覆盖、Hermes SOP、特殊文档检查。

## 2026-06-12

- 新增 `tmcs_fund_table_generate` 猫超资金表生成 workflow。
- 新增 Ops-Cli 资金读取能力：`tmcs fund receivable-bill sum`、`tmcs fund promotion-balance sum`。

## 2026-06-07

- 新增知识库根目录 Agent 入口：`AGENTS.md`。
- 新增统一索引和薄入口：`KNOWLEDGE_INDEX.md`、`PROJECT_CONTEXT.md`、`CURRENT_STATE.md`、`WORKFLOW_INDEX.md`。
- 新增同步规则：`SYNC_RULES.md`。
- 修正知识库 README 和系统能力地图中的 workflow 数量漂移。
- 加强主项目知识库同步收尾规则和校验规则。
