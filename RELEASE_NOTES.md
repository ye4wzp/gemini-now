# Gemini Now v1.0.0

首个公开版本：在 macOS 上，通过一个图标在指定文件夹启动 Antigravity CLI（`agy`）。

## 使用

1. 先安装并登录 Antigravity CLI（`agy`）。
2. 下载 `Gemini.Now.v1.0.0.macOS.zip`，解压后拖到“应用程序”。
3. 按住 ⌘，把 Gemini Now 拖到 Finder 顶部工具栏。
4. 打开项目文件夹，点击图标即可启动。

也可以把应用本体复制到任意项目文件夹后双击，或将单个文件夹拖到应用图标上。

## 此版本包含

- Finder 当前目录启动，以及无可用 Finder 目录时的主目录回退。
- 可移动、可复制的独立应用包。
- 文件夹拖入启动。
- 在交互式登录 `zsh` 中启动 `agy`，自动复用已有登录、配置以及 `~/.zshrc` 中的自定义函数/别名/代理，不添加权限绕过参数。
- 白色圆角四色 Gemini 四角星搭配深色启动箭头的独立图标。

## 验证与限制

已在开发机验证脚本语法、真实 `agy` 与自定义函数/别名兼容、特殊字符路径、应用签名和包结构。

仅支持 macOS 自带 Terminal。其他 macOS 版本及 Intel Mac 尚未逐一实机验证。应用使用 ad-hoc 本地签名，尚未经过 Apple Developer ID 签名或公证，首次打开可能受到 macOS 安全提示拦截。

`SHA256SUMS.txt` 提供 ZIP 文件的校验值。下载两个文件后，可在相同目录运行 `shasum -a 256 -c SHA256SUMS.txt` 验证。

独立社区工具，非 Google 官方产品。完整说明及源码见项目首页。
