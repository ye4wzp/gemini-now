<p align="center"><img src="GeminiNow.png" width="144" alt="Gemini Now icon"></p>
<h1 align="center">Gemini Now</h1>
<p align="center">打开文件夹，点一下，开始用 Antigravity CLI。</p>
<p align="center">A lightweight macOS launcher for Antigravity CLI (<code>agy</code>). Launch from Finder’s toolbar, a project folder, or a dropped folder.</p>
<p align="center"><a href="https://github.com/ye4wzp/gemini-now/releases/latest">下载 macOS 应用</a> · <a href="#使用方法">使用方法</a> · <a href="#从源码构建">从源码构建</a> · <a href="https://github.com/ye4wzp/gemini-now/issues">反馈问题</a></p>

## 它能做什么

不必每次打开终端、输入 `cd`、再输入 `agy`。把 **Gemini Now** 固定在 Finder 工具栏，进入项目文件夹后点一下，即可在该目录启动 Antigravity CLI（`agy`）。

> 为什么叫 **Gemini Now** 但启动的是 `agy`？当前 Gemini 终端开发体验已统一由 Antigravity CLI（`agy`）承载，应用沿用 **Now** 系列命名习惯，底层直接启动你的 `agy` 环境。

- **Finder 工具栏启动**：应用放在“应用程序”，按住 ⌘ 拖到 Finder 顶部。
- **随处放置**：把应用本体复制到项目文件夹，双击即在该文件夹启动。
- **拖入文件夹**：把一个文件夹拖到应用图标上，在指定目录启动。
- **完整沿用现有环境**：在交互式登录 `zsh` 中启动，复用你的 `agy` 安装、登录状态、配置，以及 `~/.zshrc` 中的自定义函数、别名和代理配置。
- **轻量本地应用**：AppleScript + Zsh，无常驻后台，无额外运行时依赖，使用 macOS 自带 Terminal。

这是独立社区工具，非 Google 官方产品，也不是 Antigravity CLI 或 Gemini 桌面应用的替代品。

## 安装

### 1. 准备 Antigravity CLI (`agy`)

先确认已在终端安装并登录 Antigravity CLI（`agy`），可在终端运行以下两条命令检查：

```sh
agy --version
agy
```

如果已安装 `agy` 但命令尚未写入 `PATH`，可运行 `agy install` 配置环境路径。Gemini Now 不包含 Antigravity CLI，也不提供模型额度。

### 2. 下载启动器

从 [最新 Release](https://github.com/ye4wzp/gemini-now/releases/latest) 下载 `Gemini.Now.v1.0.0.macOS.zip`，解压后将 **Gemini Now.app** 拖到“应用程序”。

首次启动可能需要允许应用控制 **Terminal**；从“应用程序”或 Finder 工具栏启动时，还可能需要允许访问 **Finder**，用于读取当前文件夹。

发布包使用本地 ad-hoc 签名，**尚未经过 Apple Developer ID 签名或公证**。macOS 可能阻止首次打开；确认来源后可按系统提示在“系统设置 → 隐私与安全性”处理，或从源码自行构建。

## 使用方法

### 推荐：放进 Finder 顶部工具栏

1. 在 Finder 的“应用程序”中找到 **Gemini Now.app**。
2. **按住 ⌘ Command**，将图标拖到 Finder 顶部工具栏的空位。
3. 松开鼠标，再松开 ⌘。
4. 进入任意项目文件夹，点击工具栏上的 Gemini Now。

Terminal 会打开一个会话，并在当前文件夹启动 `agy`。

### 在每个项目里放一个图标

把应用本体复制到项目文件夹后双击。可以复制多份，不需要把源码、图标文件一起复制。

**请复制 `.app` 本体，不要创建替身。** 替身仍指向原应用，无法用替身所在目录决定工作目录。

### 把文件夹拖到图标上

一次拖入一个文件夹。文件和多个文件夹会得到提示，不会启动多个会话。

### 工作目录规则

| 启动方式 | `agy` 的工作目录 |
| --- | --- |
| 文件夹拖到应用图标上 | 拖入的文件夹 |
| 应用本体放在普通文件夹中，双击 | 应用所在文件夹 |
| 应用位于 `/Applications` 或 `~/Applications` | Finder 最前方窗口的目录 |
| 应用位于“应用程序”，且无法取得 Finder 目录 | 用户主目录 |

Finder 的“最近使用”等虚拟视图不一定对应真实文件夹；建议先打开具体项目目录。Dock 和工具栏快捷入口均指向应用本体，目录选择仍遵循上表。

## 配置与权限

启动器通过交互式登录 `zsh` 加载你的终端环境（包括 `~/.zprofile` 和 `~/.zshrc`），在目标目录执行：

```sh
cd -- "目标文件夹"
agy
```

它**不指定模型**，**不添加跳过确认（如 `--dangerously-skip-permissions`）或关闭沙箱的参数**，也不改写 Antigravity CLI 的账号、配置和历史。实际权限与代理设置完全由现有 `agy` 及 shell 配置决定：

- 如果你在 `~/.zshrc` 中为 `agy` 定义了自定义函数或别名（例如代理封装），Gemini Now 会直接沿用，与你在终端中手动输入 `agy` 的行为保持一致。
- 如果尚未将 `agy` 写入 `PATH`，启动器会自动补充查找 `~/.local/bin`、`/Applications/Gemini.app/Contents/Helpers`、`~/.antigravity/antigravity/bin` 等常见路径。

启动器本身不添加遥测或联网逻辑；Antigravity CLI 及 shell 启动配置仍按各自设置运行。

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
