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
- `Ops-Cli/src/ops_cli/platforms/jst/shared.py` → `surface_jst_login_if_needed(page)`：聚水潭通用登录检测。

启动参数（`Ops-Cli/sessionhub/browser/start_chrome_9222.sh`）保证后台静默但不被冻结（避免看起来像"挂起"）：

- 关闭 macOS App Nap：`defaults write com.google.Chrome NSAppSleepDisabled -bool YES`。
- Chrome 反节流参数：`--disable-background-timer-throttling`、`--disable-backgrounding-occluded-windows`、`--disable-renderer-backgrounding`、`--disable-features=CalculateNativeWinOcclusion`，后台/被遮挡时也不冻结定时器与渲染进程，保持随用随响应。

## Session 恢复流程

当平台 session 失效时自动触发：

1. 自动拉起 9222 专用浏览器（后台静默）
2. 等待手动登录一次（检测到登录页时自动切前台）
3. 登录后脚本按 scene 配置自动刷新页面 / 点击固定按钮
4. 捕获新 scene 后只重试原命令一次

### 恢复条件控制

| 条件 | 行为 |
|---|---|
| 有 TTY（交互终端） | 自动拉起浏览器恢复 |
| 无 TTY 但无人值守开关开启 | 仍允许从 9222 自愈（见下） |
| 无 TTY 且开关关闭 | 快速返回 `AUTH_REQUIRED`，不拉起浏览器 |
| `--dry-run` 或 `auth check` | 不触发恢复 |
| `recovery_policy="never"` 的能力 | 始终不恢复 |
| `--interactive-login` | 强制启用交互恢复 |
| `--no-interactive-login` | 强制禁用交互恢复（硬性意图，覆盖开关） |

## 无人值守登录恢复（OPS_UNATTENDED_LOGIN_RECOVERY）

定时任务 / 后台脚本以非 tty 方式运行，原本登录态失效会直接 `AUTH_REQUIRED` 中断。为让 workflow 无人值守自愈：

- **统一开关**：`clients/ops_cli_client.py` 的 `_run_command` 给每个 ops 子进程默认注入 `OPS_UNATTENDED_LOGIN_RECOVERY=1`（用 `setdefault`，可被环境里显式的值覆盖）。所有走桥接的 workflow（含后续新增）自动继承，无需逐个改。
- **唯一生效点**：Ops-Cli 的 `bind_capability_execution` 是所有能力的汇聚口。未显式指定 `--interactive-login/--no-interactive-login` 时，`tty 或 无人值守开关` 任一成立即允许恢复；失效时由 Ops-Cli 自行从 9222 浏览器重沉淀 scene 后重试。
- **安全边界不变**：`--dry-run` 始终不恢复；`recovery_policy="never"` 的能力始终不恢复；显式 `--no-interactive-login` 覆盖开关。
- **前提**：9222 专用浏览器需保持平台登录态。若它本身也登出，恢复时会把 9222 切前台等待真人登录，并使该次任务失败——此为唯一仍需人工的场景。
- **关闭方式**：`export OPS_UNATTENDED_LOGIN_RECOVERY=0`。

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

## 环境变量

```env
SESSIONHUB_ROOT=/Users/dasheng/Desktop/电商Brain/02-运营店铺/Ops-Cli/sessionhub
PRIMARY_CHROME_CDP_URL=             # 主浏览器 CDP，可选，不填用 9222
OPS_UNATTENDED_LOGIN_RECOVERY=1     # 非 tty 无人值守登录恢复开关，0 关闭
```

## 本地通知

| 通知方式 | 触发命令 | 用途 |
|---|---|---|
| 微信企业号 | `~/.hermes/scripts/send_wecom.py` | 揽收监控告警 |
| 飞书（预留） | - | 月利润播报 |
| `send_notification` | workflow 统一出口 | 各 workflow 通知 |

<!-- AUTO-GENERATED:END -->
