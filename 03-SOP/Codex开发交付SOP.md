---
type: sop
status: active
updated: 2026-06-02
source: auto-generated
---

# Codex 开发交付 SOP

<!-- AUTO-GENERATED:START -->

## 概述

Codex（Claude Code / AI 编程助手）在本项目中协助开发新功能。本 SOP 规定了 Codex 在本项目的工作流程和交付标准。

## 开始前必读

1. 阅读 `CLAUDE.md`（架构规范、全局红线）
2. 阅读本知识库 `00-总览/系统能力地图.md`
3. 确认任务属于哪个层（Ops-Cli 平台层 vs 运营自动化工具 业务层）

## 新增平台能力（Ops-Cli）

### 双浏览器学习流程

1. **告知用户**：请打开目标页面，完成登录、切店等 UI 操作
2. 观察当前页面 DOM 结构（不要在主浏览器中长时间试错）
3. 触发关键请求（由用户点击，Codex 捕获请求格式）
4. 提取接口结构（URL、Headers、Body、Response 格式）
5. 在 `Ops-Cli/sessionhub` 保存 scene 资产
6. 在 `Ops-Cli/platforms/<platform>/` 封装命令
7. 验证：`ops --json <platform> <command> --dry-run`

### 平台命令必须

- 统一 `ops --json` 接口
- stdout 只允许一个 JSON 文档
- 登录提示、浏览器操作只写 stderr
- 支持 `--dry-run`（返回 `simulated=true`）
- 不在 Ops-Cli 做业务判断（只输出原始数值）

## 新增业务 Workflow

参考 `03-SOP/新增自动化工作流SOP.md`。

### 业务层调用平台的唯一方式

```python
from clients.ops_cli_client import run_ops_json

result = run_ops_json(["jst", "product", "sync", "--dry-run"])
if result["success"]:
    data = result["data"]
```

### 业务层禁止事项

```python
# ❌ 禁止
import requests
requests.post("https://www.erp321.com/...")

# ❌ 禁止
from sessionhub import ...

# ❌ 禁止
import playwright

# ✅ 正确
from clients.ops_cli_client import run_ops_json
result = run_ops_json(["jst", "order", "label", "--input", path, "--execute"])
```

## 验证交付标准

在提交前必须通过：

```bash
# 项目根目录
cd /Users/dasheng/Desktop/电商Brain/02-运营店铺

# 业务层测试
cd 运营自动化工具 && python3 -m pytest -q

# dry-run 验证
python3 run.py workflow <new_workflow_id> --dry-run

# 平台层测试（若修改了 Ops-Cli）
cd ../Ops-Cli && python3 -m pytest -q
ops --json <platform> <command> --dry-run
```

## Git 规范

```bash
# 修改前
git status
git diff --stat

# 提交
git add <具体文件>
git commit -m "feat: add <feature_name>"

# 不提交
# runtime/runs/, logs/, *session*, *cookie*, *token*, output/
```

## 常见错误避免

| 错误 | 说明 |
|---|---|
| 在 workflow 里写平台 URL | 违反架构分层 |
| 用 openpyxl 覆盖含图片的 Excel | 破坏图片结构，用 ZIP/XML 补丁 |
| dry-run 下静默跳过不返回输出 | 必须返回 `success_result(outputs={"skipped": True, "reason": "..."})` |
| 新功能不写测试 | 必须至少覆盖注册 + dry-run + Artifact |
| 旧中文入口改名 | 会影响现有使用习惯，禁止 |
| 引入 sqlite/redis/docker | 无需审批，直接拒绝 |

## 本机路径规范

```
项目根目录：/Users/dasheng/Desktop/电商Brain/02-运营店铺/
Ops-Cli：   /Users/dasheng/Desktop/电商Brain/02-运营店铺/Ops-Cli/
业务层：    /Users/dasheng/Desktop/电商Brain/02-运营店铺/运营自动化工具/
主数据：    /Users/dasheng/Desktop/电商Brain/02-运营店铺/主数据/
下载目录：  /Users/dasheng/Downloads/
```

<!-- AUTO-GENERATED:END -->
