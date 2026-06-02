---
type: platform-capability
status: active
platform: browser
updated: 2026-06-02
source: auto-generated
---

# 浏览器与 SessionHub

<!-- AUTO-GENERATED:START -->

## 双浏览器架构

| 浏览器 | 用途 | 地址 |
|---|---|---|
| **主浏览器**（日常 Chrome） | 真实页面观察、学习新接口、操作复杂 UI | 本机日常使用的 Chrome |
| **9222 专用浏览器**（SessionHub） | 稳定执行、scene 沉淀、长期复用 | `localhost:9222` CDP |

### 主浏览器职责

- 由用户先手动打开目标页面
- 完成登录、店铺切换、筛选、弹窗等容易误判的 UI
- 捕获真实请求并提取接口结构
- 学习期临时用，不用于正式业务执行

### 9222 专用浏览器职责

- 稳定执行正式业务（scene 回放）
- 长期沉淀 scene 资产
- 会话校验与恢复

## 命令

```bash
# 检查 9222 端口
ops --json browser check --port 9222

# 学习 JST 店铺商品导入 scene
ops --json jst browser learn --scene shop-goods-import

# 确保猫超/聚水潭登录
ops --json tmcs auth ensure
ops --json jst auth ensure
```

## SessionHub 资产目录

```
Ops-Cli/sessionhub/
  scene/    ← scene 学习资产
  browser/  ← 浏览器 profile
  config/   ← SessionHub 配置
```

注：Cookie、session 日志、浏览器 profile 永久排除于 git 版本控制。

## Session 恢复流程

当平台 session 失效时，交互终端（有 TTY）自动触发：

1. 自动拉起 9222 专用浏览器
2. 等待手动登录一次
3. 登录后脚本按 scene 配置自动刷新页面 / 点击固定按钮
4. 捕获新 scene 后只重试原命令一次

### 恢复条件控制

| 条件 | 行为 |
|---|---|
| 有 TTY（交互终端） | 自动拉起浏览器恢复 |
| 无 TTY（定时任务/自动化） | 快速返回 `AUTH_REQUIRED`，不拉起浏览器 |
| `--dry-run` 或 `auth check` | 不触发恢复 |
| `--interactive-login` | 强制启用交互恢复 |
| `--no-interactive-login` | 强制禁用交互恢复 |

## 环境变量

```env
SESSIONHUB_ROOT=/Users/dasheng/Desktop/电商Brain/02-运营店铺/Ops-Cli/sessionhub
PRIMARY_CHROME_CDP_URL=   # 主浏览器 CDP，可选，不填 9222
```

## 本地通知

| 通知方式 | 触发命令 | 用途 |
|---|---|---|
| 微信企业号 | `~/.hermes/scripts/send_wecom.py` | 揽收监控告警 |
| 飞书（预留） | - | 月利润播报 |
| `send_notification` | workflow 统一出口 | 各 workflow 通知 |

<!-- AUTO-GENERATED:END -->
