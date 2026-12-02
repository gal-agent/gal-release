<p align="center">
  <a href="https://github.com/gal-agent/gal-release/releases/latest"><img src="https://img.shields.io/github/v/release/gal-agent/gal-release?sort=semver&style=flat-square&color=2f81f7" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20Windows-4c1?style=flat-square" alt="Platforms">
  <img src="https://img.shields.io/badge/front%20ends-CLI%20%7C%20GUI%20%7C%20IM-8957e5?style=flat-square" alt="Front ends">
  <img src="https://img.shields.io/badge/license-Apache--2.0-blue?style=flat-square" alt="License">
  <a href="https://github.com/gal-agent/gal-release/stargazers"><img src="https://img.shields.io/github/stars/gal-agent/gal-release?style=flat-square&color=gold" alt="Stars"></a>
  <a href="https://github.com/gal-agent/gal-release/releases"><img src="https://img.shields.io/github/downloads/gal-agent/gal-release/total?style=flat-square&color=success" alt="Downloads"></a>
</p>

# GAL

[中文文档](README_CN.md) · [Website](https://agent-home.ai) · [All releases](https://github.com/gal-agent/gal-release/releases)

**GAL — General Agent Loop & Executor.** You say what you want in plain language, it reads your files, edits them, runs commands and checks its own work — then keeps going until the job is done. One binary: a terminal app, a desktop app and an IM bot, on Linux, macOS and Windows. Nothing to install, and a kernel-enforced sandbox that is on by default.

## Download one file

Every name below is a direct link to the current release.

| Your machine | Download | Then |
|---|---|---|
| **Windows** — desktop app | [`galw-windows-amd64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-windows-amd64.zip) | unzip, double-click `galw.exe` |
| **macOS** — desktop app, Apple Silicon | [`galw-darwin-arm64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-darwin-arm64.zip) | unzip, `bash galw-darwin-arm64/install.sh` |
| **macOS** — desktop app, Intel | [`galw-darwin-amd64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-darwin-amd64.zip) | unzip, `bash galw-darwin-amd64/install.sh` |
| **Linux** — desktop app | [`galw-linux-amd64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/galw-linux-amd64.tar.gz) | `tar xzf galw-linux-amd64.tar.gz && ./galw` |
| **Linux** — terminal | [`gal-linux-amd64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-linux-amd64.tar.gz) | `tar xzf gal-linux-amd64.tar.gz && ./gal init && ./gal chat` |
| **macOS** — terminal | [`gal-darwin-arm64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-darwin-arm64.tar.gz) / [`gal-darwin-amd64.tar.gz`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-darwin-amd64.tar.gz) | `tar xzf … && bash install.sh` |
| **Windows** — terminal | [`gal-windows-amd64.zip`](https://github.com/gal-agent/gal-release/releases/latest/download/gal-windows-amd64.zip) | unzip, run `gal.exe` |
| **Phone / team chat** | nothing to download | run `gal serve` on one computer, connect Feishu / DingTalk / Slack |

**No idea which?** Windows → `galw-windows-amd64.zip`. Mac from 2021 on → `galw-darwin-arm64.zip`, older Mac → `galw-darwin-amd64.zip`. A server over SSH → `gal-linux-amd64.tar.gz`. Need an older version → [all releases](https://github.com/gal-agent/gal-release/releases).

**First run.** `gal init` (or **Management** in the desktop app) asks what you will use GAL for, then sets up your model provider — have an API key ready: 50 vendors are built in, and any OpenAI-compatible or Anthropic endpoint also works. Then `gal chat` opens the terminal agent, `gal serve` puts the same agent on your phone. A missing key is reported before anything else happens, not in the middle of a task.

![GAL](image/gal-cli.png)

> ★ **If GAL saves you time, please [star this repo](https://github.com/gal-agent/gal-release/stargazers).** Stars are how the next person finds it.

---

## One binary, three front ends

| Front end | Binary | Start it |
|-----------|--------|----------|
| Terminal / SSH | `gal` | copy the file, run it |
| Desktop app | `galw` | copy the file, double-click |
| IM / HTTP server | `gal serve` | copy the file, fill in tokens, run it |

CLI, GUI and IM run the same engine, on the same session files in `~/.gal/sessions/`, under the same sandbox policy — start at your desk, continue from your phone.

<p align="center"><img src="image/desktop.png" alt="GAL desktop GUI" width="720"></p>

## What sets it apart

### Safe on a real machine, not a toy

Kernel-level sandboxing, the same security model on every OS:

- **Linux** — a private mount namespace (`CLONE_NEWNS`) plus OverlayFS, created by the binary itself through `mount(2)`. No `bwrap`, no `unshare`, no helper package on the host. `$HOME` is overlay-mounted: `~/.aws/config` still reads normally, while writes land in tmpfs and never reach the disk. `PR_SET_NO_NEW_PRIVS` blocks setuid escalation.
- **macOS** — a Seatbelt profile (`sandbox-exec`) generated from the same policy.
- **Windows** — a restricted token (`CreateRestrictedToken` with `WRITE_RESTRICTED`): writes are confined to the project directory, the session temp and the toolchain caches, while reads stay unrestricted so every tool reads and stats files exactly as it does outside GAL.

The agent keeps full productivity inside your project and cannot corrupt the machine or exfiltrate secrets. Need to install a package or restart a service? `/sudo <msg>` grants exactly one turn of unrestricted access and snaps back automatically.

### Context that survives long sessions

The agent decides what to summarise and what to keep, instead of a fixed truncation policy. Tens of thousands of agent rounds in one session, the current round always protected, images unloaded once they have been used.

### Self-extending

- **Skills** — drop a `SKILL.md` and its scripts into a folder, the agent picks the skill up and the scripts become tools.
- **MCP** — connect any MCP server; its tools and resources appear automatically, loaded on demand.

### Any model you like

Any OpenAI-compatible or Anthropic endpoint works — the built-in picker covers 50 vendors, and switching model or provider never needs a reinstall.

---

## What is in each archive

The binary inside has a clean name (`gal` / `galw`); the platform is encoded in the archive name only.

| Archive | Contents |
|---------|----------|
| `gal-linux-amd64.tar.gz` | `gal` |
| `gal-darwin-*.tar.gz` | `gal`, `install.sh`, `README.txt` |
| `gal-windows-amd64.zip` | `gal.exe` |
| `galw-linux-amd64.tar.gz` | `galw` |
| `galw-darwin-*.zip` | `galw-darwin-<arch>/GAL.app`, `install.command`, `install.sh`, `README.txt` |
| `galw-windows-amd64.zip` | `galw.exe` |

### macOS: the first launch

GAL is not notarised by Apple, so macOS tags every download with a quarantine flag. Depending on your macOS version you see one of two dialogs:

- **"cannot be opened because the developer cannot be verified"** — right-click the file, choose **Open**, then **Open** again. That approval is remembered.
- **"is damaged and can't be opened"** — right-click does not help; this is the same quarantine flag, not a corrupt file. Clear it from a terminal: `xattr -cr gal` for the CLI, `xattr -cr GAL.app` for the app, or just run the bundled `install.sh` / `install.command`.

If Finder blocks `install.command` itself, run it from a terminal (`bash install.sh`) — the Finder block does not apply there.

### Requirements

| Platform | Needed |
|----------|--------|
| Linux (CLI) | nothing — statically linked, works in any container or over SSH |
| Linux (GUI) | WebKitGTK 4.1 (`libwebkit2gtk-4.1-0`) and GTK 3 for the native window; without them the same GUI opens in your browser |
| macOS | macOS 12 or newer; the native window needs macOS 14 or newer, on 12–13 the same GUI opens in your browser |
| Windows | Windows 10 1803+ for the GUI (WebView2 ships with it); the CLI needs nothing |

### Verify what you downloaded

Each release includes a `checksums.txt` listing every archive:

```bash
sha256sum -c checksums.txt --ignore-missing          # Linux
shasum -a 256 -c checksums.txt --ignore-missing      # macOS
```

---

## Feedback

- 🐛 **Bug report** — [open an issue](https://github.com/gal-agent/gal-release/issues/new?labels=bug)
- ✨ **Feature request** — [open an issue](https://github.com/gal-agent/gal-release/issues/new?labels=enhancement)
- 💬 **Website form** — [agent-home.ai/feedback.html](https://agent-home.ai/feedback.html)
- 📖 **How do I …?** — [Discussions](https://github.com/gal-agent/gal-release/discussions)

## Community

Scan the QR code to join the user feedback group (Feishu):

<p align="center"><img src="image/feishu.png" alt="User feedback group QR code" width="220"></p>

## Links

- [Official website](https://agent-home.ai) — docs, downloads, feedback
- [Latest release](https://github.com/gal-agent/gal-release/releases/latest) — newest build
- [All releases](https://github.com/gal-agent/gal-release/releases) — full version history

## License

GAL is released under the Apache License 2.0 — the binaries in this repository are distributed under its terms. Third-party components and their notices are listed in the `NOTICE` file of the source distribution.
