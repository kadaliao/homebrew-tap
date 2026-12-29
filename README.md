# kadaliao/homebrew-tap

```sh
brew install kadaliao/tap/sessift
brew install kadaliao/tap/tizi
brew install kadaliao/tap/smd
brew install kadaliao/tap/axline
brew install kadaliao/tap/open-agent-artifacts
brew install kadaliao/tap/ngm
brew install --cask kadaliao/tap/open-super-agent
brew install --cask kadaliao/tap/tizi-desktop
brew install --cask kadaliao/tap/suck-my-disk
brew install --cask kadaliao/tap/kitfold
brew install --cask kadaliao/tap/kaixinguo
brew install --cask kadaliao/tap/islander
brew install --cask kadaliao/tap/quickedit
brew install --cask kadaliao/tap/notchfax
brew install --cask kadaliao/tap/exit
brew install --cask kadaliao/tap/opentodo
brew install --cask kadaliao/tap/sessift-gui
brew install --cask kadaliao/tap/kadaremote
brew install --cask kadaliao/tap/gears
```

| 名称 | 类型 | 说明 |
|---|---|---|
| [sessift](https://github.com/kadaliao/sessift) | Formula | 搜索、浏览、恢复多台机器上的 AI 编程助手会话（目前只有 macOS Apple Silicon 的预编译版本） |
| [tizi](https://github.com/kadaliao/Tizi) | Formula | 填好机场订阅就能用的代理工具：国内直连、海外走代理。这里装的是终端版和命令行（macOS；Linux 只有 x86_64，支持 Ubuntu 22.04 / 24.04） |
| [smd](https://github.com/kadaliao/suck-my-disk) | Formula | SuckMyDisk 的命令行（不装 App 时用；App 里已经自带）：看空间被谁占了、按预选清理，可输出 JSON 给脚本和编程助手（macOS 15 起，Apple Silicon 和 Intel 通用） |
| [axline](https://github.com/kadaliao/axline) | Formula | axline（原名 open-computer-use / ocu）：让 AI agent 通过辅助功能树操作 macOS 应用，带命令行、MCP 服务和内置 agent（macOS 13 起，Apple Silicon 和 Intel 都有） |
| [open-agent-artifacts](https://github.com/kadaliao/open-agent-artifacts) | Formula | Open Agent Artifacts（原名 Open Agent Docs）：团队和 AI agent 共用的作品库，agent 经 MCP 发布网页、文档、数据库，人在浏览器里看、改、评论；`brew services start open-agent-artifacts` 当服务跑（macOS 11 起；Linux 要 glibc 2.34 起，即 Ubuntu 22.04+、Debian 12+、RHEL 9+；arm64 和 x86_64 都有） |
| [ngm](https://github.com/kadaliao/ngm) | Formula | 用 React 和 CSS 写视频，在 GPU 上渲染，不用浏览器；用 Remotion 核心 API 写的视频也能渲染（只支持 macOS 26+ Apple Silicon） |
| [open-super-agent](https://github.com/kadaliao/open-super-agent) | Cask | 可以自己部署的常驻 AI 队友，这里装的是 macOS 桌面 App（Apple Silicon 和 Intel 都有，macOS 12 起） |
| [tizi-desktop](https://github.com/kadaliao/Tizi) | Cask | Tizi 的 macOS 桌面版，自带终端版（Apple Silicon 和 Intel 都有，macOS 13 起） |
| [suck-my-disk](https://github.com/kadaliao/suck-my-disk) | Cask | SuckMyDisk：认得出项目、渲染帧、开发缓存、本地模型和应用的磁盘空间工具，告诉你哪些可以放心删，自带命令行 smd（macOS 15 起，Apple Silicon 和 Intel 通用） |
| [kitfold](https://github.com/kadaliao/kitfold) | Cask | Kitfold：统一管理 Claude Code、Codex、Gemini CLI、Cursor 等 70 多个 Coding Agent 的 Skills 和指令文件，同时装好 `kitfold` 命令行（macOS 15 起，Apple Silicon 和 Intel 通用） |
| [kaixinguo](https://github.com/kadaliao/kaixinguo) | Cask | 开心果：无广告的红果短剧 Mac 客户端，GPU 直接绘制，安装包约 10 MB（macOS 12 起，Apple Silicon 和 Intel 通用） |
| [islander](https://github.com/kadaliao/islander) | Cask | 岛民：把菜单栏图标藏进刘海，鼠标移到刘海上时在灵动岛里显示（macOS 14 起，Apple Silicon 和 Intel 通用） |
| [quickedit](https://github.com/kadaliao/quickedit) | Cask | QuickEdit：极致快速的轻量编辑器，同时装好 `qe` 命令行（macOS 13 起，只有 Apple Silicon） |
| [notchfax](https://github.com/kadaliao/notchfax) | Cask | Notchfax：把刘海当出纸口的小机器，印那年今日的照片、拍大头贴、给随机的陌生人发匿名传真，带 `notchfax` 命令从终端打印（macOS 14 起，Apple Silicon 和 Intel 通用） |
| [exit](https://github.com/kadaliao/exit) | Cask | Exit：窗口关闭、退出、打开、最小化时在原地播放 GPU 动画，14 个内置特效，每个特效是一个可以直接改的 Metal 文件，也能一句话让 Claude 生成（macOS 14 起，Apple Silicon 和 Intel 通用） |
| [opentodo](https://github.com/kadaliao/opentodo) | Cask | OpenTodo：开源的多端待办清单，清单、看板、时间线、日历、专注和习惯都有，带桌面小组件；登录后和 iPhone、其他电脑同步，同步服务可以自己部署（macOS 26 起，Apple Silicon 和 Intel 通用） |
| [sessift-gui](https://github.com/kadaliao/sessift) | Cask | Sessift：sessift 的桌面窗口，浏览多台机器上的 AI 编程助手会话，工具调用折叠成一行、图片直接显示；会连同命令行 sessift 一起装上（macOS 11 起，只有 Apple Silicon） |
| [kadaremote](https://github.com/kadaliao/kadaremote) | Cask | KadaRemote：原生的远程桌面，用 iPhone、iPad 或另一台 Mac 控制 Mac，走 Tailscale 或局域网，没有账号和中转服务器（macOS 15 起，Apple Silicon 和 Intel 通用） |
| [gears](https://github.com/kadaliao/gears) | Cask | Gears：在一个窗口里安装、更新、卸载[商店](https://kadaliao.github.io/gears/zh/)里的 Mac 应用，不用命令行；下载后先核对签名和公证再替换（macOS 14 起，Apple Silicon 和 Intel 通用） |

升级：`brew upgrade sessift sessift-gui tizi smd axline open-agent-artifacts ngm quickedit notchfax exit opentodo kadaremote`。其余桌面 App（open-super-agent、tizi-desktop、suck-my-disk、kitfold、kaixinguo、islander、gears）自己会检查更新，`brew upgrade` 默认跳过它们，要用 brew 升级就加 `--greedy`。

卸载桌面 App 时连数据一起删：

- `brew uninstall --cask --zap open-super-agent`：会删掉 `~/Library/Application Support/open-super-agent` 里的对话和设置。
- `brew uninstall --cask --zap tizi-desktop`：先在 Tizi 里断开连接再卸载。会删掉 `~/.config/tizi`（订阅地址、节点等设置）、`~/.local/share/tizi`（Mihomo 核心）和桌面版装到 `~/.local/bin/tizi` 的终端版。
- `brew uninstall --cask --zap suck-my-disk`：会把 `~/Library/Application Support/SuckMyDisk`（磁盘索引、清理记录和恢复命令）和设置移到废纸篓。
- `brew uninstall --cask --zap kitfold`：只删设置和缓存，留下 `~/.kitfold`。那里是技能库，各 Agent 的技能目录都链接到它，确定不用了再自己删。
- `brew uninstall --cask --zap kaixinguo`：会把 `~/Library/Application Support/开心果`（观看记录和收藏）和封面缓存移到废纸篓。
- `brew uninstall --cask --zap islander`：会删掉设置、手感参数和菜单栏布局（偏好设置和缓存）。
- `brew uninstall --cask --zap quickedit`：会删掉 `~/Library/Application Support/QuickEdit`、偏好设置和窗口状态。
- `brew uninstall --cask --zap notchfax`：会删掉 `~/Library/Application Support/Notchfax`（传真身份、线路和收到的传真）和设置。再装回来就是一个新的匿名身份。
- `brew uninstall --cask --zap exit`：会删掉 `~/Library/Application Support/Exit`（包括你自己写的和 AI 生成的特效）和设置。
- `brew uninstall --cask --zap opentodo`：会删掉 `~/Library/Group Containers/HMDAVG9B8J.group.com.liaoxingyi.opentodo`（本机的任务数据库）和应用、小组件、分享扩展的沙盒容器。登录同步过的任务服务器上还有，再装回来登录就回来了；没登录过的就没了。
- `brew uninstall --cask --zap sessift-gui`：只删窗口自己的状态（`~/Library/Application Support/sessift`）。`~/.sessift` 是和命令行共用的配置和索引，留着；命令行要另外 `brew uninstall sessift`。
- `brew uninstall --cask --zap kadaremote`：会删掉 `~/Library/Application Support/KadaRemote`（这台 Mac 的身份密钥和已配对的设备）和设置。再装回来要重新配对。
- `brew uninstall --cask --zap gears`：会把应用目录缓存、图标缓存和窗口位置移到废纸篓。用 Gears 装的应用不受影响。

## 版本追踪

`.github/workflows/bump.yml` 每 6 小时跑一次 `scripts/bump.py`：逐个查上游仓库 GitHub 上的最新 Release（跳过草稿和预发布），有新版就改 `version` / `url` 里的版本号，下载产物重算 `sha256`，提交成「<名称> <版本>」推到 main。也可以在 Actions 页手动触发，或者在本地跑：

```sh
scripts/bump.py --dry-run      # 只看哪些过期
scripts/bump.py                # 改写文件（可只跟名称：scripts/bump.py kitfold）
scripts/bump.py --check-readme # 检查 README 有没有列全所有 Formula/Cask
```

上游改了产物文件名时脚本会报错跳过、工作流标红，这时要手动改 `url`。新增 Formula/Cask 要同步加进上面的安装命令和表格，否则 `--check-readme` 会让工作流失败。
