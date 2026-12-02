<p align="center">
  <a href="https://github.com/gal-agent/gal-release/releases/latest"><img src="https://img.shields.io/github/v/release/gal-agent/gal-release?sort=semver&style=flat-square&color=2f81f7" alt="最新版本"></a>
  <img src="https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20Windows-4c1?style=flat-square" alt="支持平台">
  <img src="https://img.shields.io/badge/front%20ends-CLI%20%7C%20GUI%20%7C%20IM-8957e5?style=flat-square" alt="三种形态">
  <img src="https://img.shields.io/badge/license-Apache--2.0-blue?style=flat-square" alt="许可证">
  <a href="https://github.com/gal-agent/gal-release/stargazers"><img src="https://img.shields.io/github/stars/gal-agent/gal-release?style=flat-square&color=gold" alt="Stars"></a>
  <a href="https://github.com/gal-agent/gal-release/releases"><img src="https://img.shields.io/github/downloads/gal-agent/gal-release/total?style=flat-square&color=success" alt="下载量"></a>
</p>

# GAL 发版仓库

[English](README.md) · [官网](https://agent-home.ai) · [全部版本](https://github.com/gal-agent/gal-release/releases)

**GAL —— General Agent Loop & Executor。可以放手干活的 LLM 智能体。** 你用大白话说要什么，它自己去读文件、改代码、跑命令、验证结果，一直做到完成为止。一个二进制，同时提供终端、桌面端和 IM 三种形态，覆盖 Linux、macOS、Windows。零安装，内核级沙箱默认开启。

## 下载一个文件就能用

下表中的文件名都是指向最新版本的直连下载。

| 你的机器 | 下载 | 然后 |
|---|---|---|
| **Windows** —— 桌面端 | [`galw-windows-amd64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-windows-amd64.zip) | 解压，双击 `galw.exe` |
| **macOS** —— 桌面端，Apple 芯片 | [`galw-darwin-arm64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-darwin-arm64.zip) | 解压，`bash galw-darwin-arm64/install.sh` |
| **macOS** —— 桌面端，Intel 芯片 | [`galw-darwin-amd64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-darwin-amd64.zip) | 解压，`bash galw-darwin-amd64/install.sh` |
| **Linux** —— 桌面端 | [`galw-linux-amd64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-linux-amd64.tar.gz) | `tar xzf galw-linux-amd64.tar.gz && ./galw` |
| **Linux** —— 终端 | [`gal-linux-amd64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-linux-amd64.tar.gz) | `tar xzf gal-linux-amd64.tar.gz && ./gal init && ./gal chat` |
| **macOS** —— 终端 | [`gal-darwin-arm64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-darwin-arm64.tar.gz) / [`gal-darwin-amd64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-darwin-amd64.tar.gz) | `tar xzf … && bash install.sh` |
| **Windows** —— 终端 | [`gal-windows-amd64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-windows-amd64.zip) | 解压，运行 `gal.exe` |
| **手机 / 团队群聊** | 不用下载 | 在一台电脑上运行 `gal serve`，接入飞书 / 钉钉 / Slack |

**不知道选哪个？** Windows 选 `galw-windows-amd64.zip`；2021 年之后的 Mac 选 `galw-darwin-arm64.zip`，更早的选 `galw-darwin-amd64.zip`；服务器走 SSH 选 `gal-linux-amd64.tar.gz`。要找旧版本 → [全部版本](https://github.com/gal-agent/gal-release/releases)。

**第一次运行。** `gal init`（桌面端是侧边栏的 **Management**）会问你主要拿 GAL 做什么，然后配置模型服务商 —— 请先准备好 API Key：内置 50 家厂商，任何 OpenAI 兼容或 Anthropic 兼容的接口也能用。之后 `gal chat` 打开终端智能体，`gal serve` 把同一个智能体接到手机上。没配 Key 会在一开始就明确告诉你，而不是做到一半才失败。

![GAL](image/gal-cli.png)

> ★ **如果 GAL 帮你省下了时间，欢迎[点个 Star](https://github.com/gal-agent/gal-release/stargazers)。** 更多人是通过 Star 找到它的。

---

## 一个二进制，三种形态

| 形态 | 程序 | 怎么启动 |
|---|---|---|
| 终端 / SSH | `gal` | 复制文件，直接运行 |
| 桌面应用 | `galw` | 复制文件，双击 |
| IM / HTTP 服务 | `gal serve` | 复制文件，填好 Token，运行 |

CLI、GUI 和 IM 跑的是同一个引擎，读写 `~/.gal/sessions/` 里同一批会话文件，遵守同一套沙箱策略 —— 在电脑前开工，路上用手机接着聊。

<p align="center"><img src="image/desktop.png" alt="GAL 桌面端界面" width="720"></p>

## 它凭什么不一样

### 敢在真机上跑的沙箱，不是玩具

内核级隔离，三个系统同一套安全模型：

- **Linux** —— 由二进制自己通过 `mount(2)` 建私有 mount 命名空间（`CLONE_NEWNS`）加 OverlayFS。不需要 `bwrap`、`unshare`，也不往宿主机装任何辅助程序。`$HOME` 以 overlay 方式挂载：`~/.aws/config` 照常读到，写入落在 tmpfs，永远碰不到磁盘。`PR_SET_NO_NEW_PRIVS` 挡住 setuid 提权。
- **macOS** —— 由同一份策略生成 Seatbelt 配置（`sandbox-exec`）。
- **Windows** —— 受限令牌（`CreateRestrictedToken` 加 `WRITE_RESTRICTED`）：写入限制在项目目录、会话临时目录和工具链缓存内，读取不受限，每个工具的读写和统计行为与 GAL 之外完全一致。

智能体在你的项目里照常干活，但既毁不掉这台机器，也带不走密钥。确实要装依赖、重启服务？`/sudo <消息>` 只放开一轮，之后自动收回。

### 跑很久也不失忆的上下文

保留还是压缩，由智能体自己判断，而不是固定的截断策略。一个会话里几万轮照跑，当前轮永远受保护，图片用过即卸载。

### 可以自己长本事

- **Skills** —— 把一个 `SKILL.md` 和脚本丢进目录，智能体就学会这个技能，脚本直接变成工具。
- **MCP** —— 接任意 MCP server，它的工具和资源自动出现，按需加载。

### 模型随便换

任何 OpenAI 兼容或 Anthropic 兼容的接口都能用 —— 内置选择器覆盖 50 家厂商，换模型、换厂商都不用重装。

---

## 压缩包里是什么

包内可执行文件是干净的名字（`gal` / `galw`），平台信息只体现在压缩包文件名上。

| 压缩包 | 内容 |
|---|---|
| `gal-linux-amd64.tar.gz` | `gal` |
| `gal-darwin-*.tar.gz` | `gal`、`install.sh`、`README.txt` |
| `gal-windows-amd64.zip` | `gal.exe` |
| `galw-linux-amd64.tar.gz` | `galw` |
| `galw-darwin-*.zip` | `galw-darwin-<arch>/GAL.app`、`install.command`、`install.sh`、`README.txt` |
| `galw-windows-amd64.zip` | `galw.exe` |

### macOS 首次启动

GAL 没有经过 Apple 公证，因此 macOS 会给每个下载文件打上隔离标记。根据系统版本，你会看到两种弹窗之一：

- **"无法打开，因为无法验证开发者"** —— 右键点文件，选 **打开**，再点一次 **打开**，这个授权会被记住。
- **"已损坏，打不开"** —— 右键没用；它还是那个隔离标记，不是文件坏了。在终端里清掉即可：终端版 `xattr -cr gal`，桌面版 `xattr -cr GAL.app`，或者直接运行包里的 `install.sh` / `install.command`。

如果 Finder 连 `install.command` 都不让运行，就在终端里执行 `bash install.sh` —— Finder 的限制在那里不生效。

### 运行要求

| 平台 | 需要什么 |
|---|---|
| Linux（终端） | 什么都不需要 —— 静态链接，容器里、SSH 下都能直接跑 |
| Linux（桌面端） | 原生窗口需要 WebKitGTK 4.1（`libwebkit2gtk-4.1-0`）和 GTK 3；没有就自动用浏览器打开同一个界面 |
| macOS | macOS 12 及以上；原生窗口需要 macOS 14 及以上，12–13 上同一个界面用浏览器打开 |
| Windows | 桌面端需要 Windows 10 1803+（WebView2 随系统提供）；终端版什么都不需要 |

### 校验你下载的文件

每个版本都带一个 `checksums.txt`，列出全部压缩包：

```bash
sha256sum -c checksums.txt --ignore-missing          # Linux
shasum -a 256 -c checksums.txt --ignore-missing      # macOS
```

---

## 反馈

- 🐛 **报 Bug** —— [提 issue](https://github.com/gal-agent/gal-release/issues/new?labels=bug)
- ✨ **要功能** —— [提 issue](https://github.com/gal-agent/gal-release/issues/new?labels=enhancement)
- 💬 **官网表单** —— [agent-home.ai/feedback.html](https://agent-home.ai/feedback.html)
- 📖 **怎么用？** —— [Discussions](https://github.com/gal-agent/gal-release/discussions)

## 交流群

扫码加入用户反馈群（飞书）：

<p align="center"><img src="image/feishu.png" alt="用户反馈群二维码" width="220"></p>

## 相关链接

- [官网](https://agent-home.ai) —— 文档、下载、反馈
- [最新版本](https://github.com/gal-agent/gal-release/releases/latest) —— 最新的构建
- [全部版本](https://github.com/gal-agent/gal-release/releases) —— 完整版本历史

## 许可证

GAL 以 Apache License 2.0 发布 —— 本仓库的二进制文件同样遵循该许可。第三方组件及其声明列在源码分发包的 `NOTICE` 文件中。
