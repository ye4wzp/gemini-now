<p align="center"><img src="GeminiNow.png" width="144" alt="Gemini Now icon"></p>
<h1 align="center">Gemini Now</h1>
<p align="center">打开文件夹，点一下，1 秒启动 Antigravity CLI（<code>agy</code>）。</p>
<p align="center">Launch Antigravity CLI (<code>agy</code>) from any folder with one click. A lightweight macOS Finder toolbar launcher.</p>
<p align="center"><a href="https://github.com/ye4wzp/gemini-now/releases/latest">下载 macOS 应用</a> · <a href="#用起来有多方便">用起来有多方便</a> · <a href="#30-秒上手">30 秒上手</a> · <a href="#从源码构建">从源码构建</a> · <a href="https://github.com/ye4wzp/gemini-now/issues">反馈问题</a></p>

## 用起来有多方便

每天在多个项目之间来回切换，每次都要：

> 打开 Terminal → 找路径 → 输入 `cd "/Users/.../某个带空格的项目"` → 回车 → 输入 `agy` → 回车

用 **Gemini Now** 后，全过程缩短成**一步**：

> **在 Finder 打开项目文件夹 → 点一下顶部工具栏图标 → 直接开始对话。**

| 以前手动启动 | 用 Gemini Now |
| --- | --- |
| 打开终端、复制路径、敲 `cd`、敲 `agy` | 进入文件夹，点一下图标直接开工 |
| 路径带中文、空格、引号时还得手动转义 | 任意中文/空格/特殊符号路径即点即开 |
| 切换多个项目要在终端里反复 `cd` | 切到哪个 Finder 窗口，点一下就在哪个目录起新会话 |
| 担心图形启动器读不到代理或自定义环境 | 自动加载你的登录 `zsh`，`~/.zshrc` 里的代理函数、别名与登录态原样生效 |
| 怕装一堆常驻后台软件拖慢电脑 | 原生 AppleScript + Zsh，零常驻进程、零内存占用，用完即退 |

还可以和 [Codex Now](https://github.com/ye4wzp/codex-now)、[Claude Code Now](https://github.com/orange2ai/claude-code-now) 并排固定在 Finder 顶部工具栏——进到任意文件夹，想用哪个 AI CLI 就点哪个，随手切换。

> 为什么叫 **Gemini Now** 但启动的是 `agy`？当前 Gemini 终端开发体验已统一由 Antigravity CLI（`agy`）承载，应用沿用 **Now** 系列命名习惯，底层直接启动你的 `agy` 环境。

这是独立社区工具，非 Google 官方产品，也不是 Antigravity CLI 或 Gemini 桌面应用的替代品。

## 30 秒上手

### 1. 确认已安装 Antigravity CLI (`agy`)

先确认你在终端能正常运行 `agy`：

```sh
agy --version
agy
```

如果已安装但命令尚未加入 `PATH`，可先运行 `agy install`。Gemini Now 不包含 Antigravity CLI，也不提供模型额度。

### 2. 下载并拖到 Finder 工具栏

1. 前往 [最新 Release](https://github.com/ye4wzp/gemini-now/releases/latest) 下载 `Gemini.Now.v1.0.0.macOS.zip`。
2. 解压后，将 **Gemini Now.app** 拖进 **应用程序（Applications）**。
3. **按住 ⌘ Command**，把 **Gemini Now.app** 拖到 Finder 顶部工具栏的空位上，松开鼠标再松开 ⌘。
4. 以后进入任意项目文件夹，**点一下工具栏图标**，Terminal 会立即在当前目录启动 `agy`。

首次启动时，macOS 可能会提示允许应用控制 **Terminal** 和访问 **Finder**（仅用于读取当前打开的文件夹路径）。

发布包使用本地 ad-hoc 签名，**尚未经过 Apple Developer ID 签名或公证**。如果首次打开被 macOS 拦截，确认来源后可按系统提示在“系统设置 → 隐私与安全性”中允许打开，或直接在本地从源码构建。

## 三种随手可用的方式

除了放在 Finder 顶部工具栏，还有两种顺手用法：

### 1. 固定在 Finder 工具栏（最推荐）

一次拖上去，整个电脑的任意目录都能一键启动，不用每个项目单独折腾。

### 2. 把图标直接放进常用项目文件夹

把 `Gemini Now.app` 本体复制一份放进某个高频项目目录，以后双击它就在该目录直接启动。可以复制多份，不需要连带源码一起复制。

**请复制 `.app` 本体，不要创建替身。** 替身仍指向原应用位置，无法通过替身所在目录定位工作目录。

### 3. 直接把文件夹拖到图标上

看到哪个文件夹想让 AI 处理，直接把它拖到 Gemini Now 图标上松手即可（一次拖入一个文件夹；拖入文件或多个文件夹会收到提示，避免误开多个会话）。

### 工作目录规则

| 启动方式 | `agy` 的工作目录 |
| --- | --- |
| 文件夹拖到应用图标上 | 拖入的文件夹 |
| 应用本体放在普通文件夹中，双击 | 应用所在文件夹 |
| 应用位于 `/Applications` 或 `~/Applications` | Finder 最前方窗口的目录 |
| 应用位于“应用程序”，且无法取得 Finder 目录 | 用户主目录 |

Finder 的“最近使用”等虚拟视图不一定对应真实文件夹；建议先打开具体项目目录。Dock 和工具栏快捷入口均指向应用本体，目录选择仍遵循上表。

## 环境兼容与安全边界

启动器通过交互式登录 `zsh` 加载你的终端环境（包括 `~/.zprofile` 和 `~/.zshrc`），在目标目录执行：

```sh
cd -- "目标文件夹"
agy
```

- **完全沿用你的现有终端配置**：你在 `~/.zshrc` 中为 `agy` 写的代理包装函数、自定义别名、环境变量和账号登录态全部自动继承，点图标的效果和你手动开终端敲 `agy` 一致。
- **不擅自放宽权限**：不指定模型，不附加 `--dangerously-skip-permissions` 等跳过确认或关闭沙箱的参数，不改写 Antigravity CLI 的配置与历史。
- **自动兜底常见安装路径**：即使还没手动改 `PATH`，也会自动补充查找 `~/.local/bin`、`/Applications/Gemini.app/Contents/Helpers`、`~/.antigravity/antigravity/bin` 等常见路径。
- **零联网、零遥测**：启动器本身仅做目录定位和打开终端，不包含任何遥测或额外联网逻辑。

当前仅支持 **macOS + Terminal**。Finder 目录切换、真实 `agy` 与 shell 函数/别名兼容，以及含中文、空格、引号和 `$` 的目录，已在开发机验证。其他 macOS 版本和 Intel Mac 尚未逐一实机验证。

## 从源码构建

需要 macOS、Python 3，以及系统自带的 `osacompile` 和 `codesign`。无需第三方 Python 包。

```sh
git clone https://github.com/ye4wzp/gemini-now.git
cd gemini-now
python3 build.py
```

生成应用位于 `dist/Gemini Now.app`。也可以指定输出位置：

```sh
python3 build.py "$HOME/Desktop/Gemini Now.app"
```

构建脚本拒绝覆盖已有应用；重新构建请使用新的输出路径，或先移走原产物。

验证构建结果：

```sh
zsh -n launch.zsh
codesign --verify --deep --strict "dist/Gemini Now.app"
plutil -lint "dist/Gemini Now.app/Contents/Info.plist"
```

| 文件 | 用途 |
| --- | --- |
| `launcher.applescript` | 处理点击、文件夹拖入、Finder 目录和终端启动 |
| `launch.zsh` | 检查目录、查找并执行 Antigravity CLI (`agy`) |
| `build.py` | 编译应用、写入元数据、嵌入图标并本地签名 |
| `GeminiNow.png` / `GeminiNow.icns` | 独立制作的图标及 macOS 图标资源 |

## 常见问题

**点击后显示找不到 Antigravity CLI (`agy`)？**

先在 Terminal 执行 `whence -v agy` 和 `agy --version`。启动器会加载 `zsh` 环境，并补充常见用户安装与 Gemini 桌面端内置路径。自定义安装需要将 `agy` 加入 shell 的 `PATH`。

**提示无法控制 Terminal 或 Finder？**

检查“系统设置 → 隐私与安全性 → 自动化”中的 Gemini Now 权限，再重试。

**工具栏中没有图标？**

需要手动按住 ⌘ 拖入。应用不会自动修改 Finder 工具栏。

**怎样卸载？**

将 `Gemini Now.app` 移到废纸篓；若固定了工具栏入口，按住 ⌘ 将图标拖出。启动器不创建专用配置或后台服务，Antigravity CLI 本身及其数据不受影响。

## 致谢与许可

使用体验受 [Claude Code Now](https://github.com/orange2ai/claude-code-now) 与 [Codex Now](https://github.com/ye4wzp/codex-now) 启发。本项目独立实现面向 Antigravity CLI（`agy`）的启动逻辑，使用独立制作的图标。

代码以 [MIT License](LICENSE) 发布。Gemini / Antigravity / Google 等名称属于相应权利人，不表示官方背书。
