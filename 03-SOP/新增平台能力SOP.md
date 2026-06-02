---
type: sop
status: active
updated: 2026-06-02
source: auto-generated
---

# 新增平台能力 SOP（Ops-Cli）

<!-- AUTO-GENERATED:START -->

## 概述

当需要让自动化工具访问新的平台页面或接口时，必须先在 `Ops-Cli` 中封装平台能力。

## 适用场景

- 需要读取/操作猫超后台新页面
- 需要调用聚水潭新接口
- 需要在浏览器中执行新的 UI 流程

## 步骤一：双浏览器学习

### 主浏览器（学习阶段）

1. 打开目标页面（由用户手动完成，避免 Codex 长时间试错）
2. 完成登录、切店铺、复杂筛选等 UI 操作
3. 打开 Chrome DevTools → Network 面板
4. 执行关键业务动作（点击导出/查询等）
5. 捕获关键请求信息：
   - 请求 URL
   - 请求方法（GET/POST）
   - 关键 Headers（x-token, Authorization 等，**只记录字段名，不记录值**）
   - 请求 Body 结构
   - 响应 JSON 结构

### 9222 浏览器（沉淀阶段）

1. 在 `Ops-Cli/sessionhub/scene/` 保存 scene 配置
2. 写 Playwright 脚本，用 scene 中的 session 信息重放请求

## 步骤二：封装 Ops-Cli 命令

### 命令文件位置

```
Ops-Cli/src/ops_cli/platforms/<platform>/
  <feature>.py      ← 核心实现
  platform.py       ← 注册命令入口（调用 register()）
```

### 命令规范

```python
@app.command("feature-name")
def cmd_feature(
    ctx: typer.Context,
    dry_run: bool = typer.Option(False, "--dry-run"),
):
    """命令说明"""
    result = _execute(ctx, "platform.feature.name", dry_run=dry_run)
    output_json(result)
```

### 输出规范

```python
# 成功
{
    "success": True,
    "platform": "tmcs",
    "command": "feature name",
    "data": {
        "capability_id": "tmcs.feature.name",
        "artifacts": [],
        # ... 业务字段
    }
}

# dry-run
{
    "success": True,
    "data": {
        "simulated": True,
        "skipped": True,
        "reason": "dry-run 跳过"
    }
}

# 失败
{
    "success": False,
    "error_code": "FEATURE_NOT_FOUND",
    "retryable": False,
    "recovery_hint": "..."
}
```

### 安全规则

- stdout 只允许一个 JSON 文档
- 登录提示、浏览器操作全写 stderr
- `--dry-run` 不访问真实页面
- 不在 Ops-Cli 做业务判断（只输出原始数值）
- 不把平台 URL、Cookie、Token 写入 README 或文档示例中

## 步骤三：注册与测试

```bash
cd Ops-Cli
source .venv/bin/activate

# 验证命令注册
ops --help

# dry-run 验证
ops --json <platform> <command> --dry-run

# 真实验证
ops --json <platform> <command>

# 单元测试
python3 -m pytest tests/test_<platform>_<feature>.py -q
```

## 步骤四：更新文档

- [ ] 更新 `Ops-Cli/docs/platform_capabilities.md`
- [ ] 更新本知识库 `02-平台能力/<platform>.md`
- [ ] 如果有 SessionHub scene，更新 `Ops-Cli/sessionhub/scene/README`

## 禁止事项

- ❌ 在 Ops-Cli 中做业务逻辑（Excel 汇总/指标判断/预警）
- ❌ 把 Cookie/Token 明文写入任何文档
- ❌ 在 Ops-Cli 之外操作浏览器
- ❌ 在 Ops-Cli 之外写平台 URL

<!-- AUTO-GENERATED:END -->
