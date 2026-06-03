---
type: platform
status: active
platform: multi
updated: 2026-06-03
source: ai-updated
---

# 浏览器与 SessionHub

<!-- AUTO-GENERATED:START -->

## 双浏览器架构

| 浏览器 | 用途 | 地址 |
|---|---|---|
| **主浏览器**（日常 Chrome） | 真实页面观察、学习新接口、操作复杂 UI | 本机日常使用的 Chrome |
| **9222 专用浏览器**（SessionHub） | 稳定执行、scene 沉淀、长期复用 | `localhost:9222` CDP |

> 主浏览器与 9222 专用浏览器是相互独立的应用实例，互不抢占焦点。

### 主浏览器职责

- 由用户先手动打开目标页面
- 完成登录、店铺切换、筛选、弹窗等容易误判的 UI
- 捕获真实请求并提取接口结构
- 学习期临时用，不用于正式业务执行

### 9222 专用浏览器职责

- 稳定执行正式业务（scene 回放）
- 长期沉淀 scene 资产
- 会话校验与恢复

## 9222 静默运行策略

> 原则：9222 专用浏览器默认 **静默后台运行**，不抢占前台焦点；**仅当检测到登录页** 时才主动切到前台，让用户手动登录。

| 场景 | 行为 |
|---|---|
| 启动 9222（冷启动） | `open -g` 后台启动 + 压回后台，不弹窗 |
| 9222 已在运行 | 非登录场景也压回后台，避免上次残留前台窗口持续打扰 |
| 检测到登录页 | 切到前台让用户手动登录，并抛出 `*_LOGIN_REQUIRED` 中断当前命令 |
| dry-run / 无风险 | 不触发任何弹窗 |

统一出口：

- `Ops-Cli/sessionhub/scene/chrome_cdp.py` → `surface_for_login(reason)`：切前台 + 抛错，是 9222 唯一允许主动弹窗的出口。
- `Ops-Cli/src/ops_cli/platforms/jst/shared.py` → `surface_jst_login_if_needed(page)`：聚水潭通用登录检测（URL 命中 `/login`，或正文同时出现「登录」+「密码/账号」）。

覆盖的 9222 自动化流程：

- 猫超（tmcs）：`fulfillment` / `xp_workorder` / `zdx` / `inventory`（库存为原生 CDP 抓包路径，单独做了登录检测）
- 聚水潭（jst）：`profit` / `stats` / `order` / `report` / `shop_goods`

> 主浏览器是独立的另一个应用，AppleScript 的 `hide` / `activate` 只作用于 9222 专用 Chrome，不会影响日常浏览窗口。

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

1. 自动拉起 9222 专用浏览器（后台静默）
2. 等待手动登录一次（检测到登录页时自动切前台）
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
