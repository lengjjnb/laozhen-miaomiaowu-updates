# 牢真的妙妙屋 · 下载 / 更新页（StarNest / 猫猫快手）

> **不需要 GitHub 账号**：这里是公开下载页，直接点下面的链接即可。  
> 源码在私有仓（AGPL-3.0；对应源码随每个 Release 的 `*-source.zip` 附件提供）。

## 🐱 猫猫快手 0.5.0（StarNest.Live）

> 反重力猫猫用的本机「看画面 → 按 F8 授权 → 点击」小工具，和星巢私服本体独立。

- **下载（免 GitHub 账号）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/maomao-v0.5.0 → `maomao-0.5.0-win-x64.zip`（约 7.9MB）
- **使用说明**：[使用说明.md](使用说明.md)（同 Release 附件：`maomao-0.5.0-guide.md`、`how-to-submit-bug-with-deepseek.docx`）
- **新增「反馈 bug」**（0.5.0）：程序右上角「反馈 bug」→ 填写 →「复制给 DeepSeek 的提示词」→ 整理后贴 GitHub Issue，或把复制的内容发给 qiming。步骤见 [如何用DeepSeek提交bug.docx](如何用DeepSeek提交bug.docx)（[Markdown](如何用DeepSeek提交bug.md)）
- **问题反馈**：有 GitHub 账号可直接在 [Issues](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/issues) 提交；没有账号按教程把内容发给 qiming。
- 需要 Windows x64 + .NET 10 桌面运行时；普通权限运行即可。语音对话走 Gemini Live（需自备 API Key）。

## 📖 使用教程（先看这个）

- **AI 控制台使用教程（Markdown）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/blob/main/使用教程.md
- **同内容 Word 版**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/blob/main/使用教程.docx
- **同内容 PDF 版**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/blob/main/使用教程.pdf

内容：怎么呼出控制台、全部动作的示例说法、深坑与上限、**DeepSeek 云端兜底怎么开**、**让 DeepSeek 帮你出主意的可复制提示词**、常见问题、一页速查卡。

## ⭐ 一键包（推荐，最省事）

> **rev 3（2026-12-18 更新）**：在 rev 2（内置 CyreneLauncher + 120 帧 + 不含 Data）基础上，`开始游戏.cmd` 会**自动补 `Config\Security` 的 RSA 登录密钥**（新建/重建 Data 不再 `Invalid login data`），并内置修好 TLS 的 `检查更新.cmd`；说明补了 4.7.55 / DesignData 注意事项。旧包同学请重新下载本页 oneclick zip 覆盖解压。


**下载 `StarNest-0.10.0-oneclick-win-x64.zip`（118.2MB）→ 解压到任意目录 → 双击 `开始游戏.cmd` → 第一次在弹窗里选一次你开星铁用的 exe → 玩。**

内置便携 .NET 运行库 + Resource.bin + **CyreneLauncher（游戏入口）** + **120 帧解锁** + 一键脚本：不用装 .NET、不用自己 init、不用另外下启动器。首次按提示在 CyreneLauncher 里选「自定义网址 → http://127.0.0.1:21011」；之后每次双击 `开始游戏.cmd`；双击 `检查更新.cmd` 查更新。  
（需要你自己的星铁客户端；本包不含游戏本体。详见包内 `说明.txt`。）

## 其他附件（自己动手 / 看源码）
## 下载最新版 v0.10.0

👉 https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.0

| 附件 | 用途 |
| --- | --- |
| `StarNest-0.10.0-win-x64.zip` | 可玩包（16.4MB）→ 解压到新目录（如 `D:\StarNest-0.10.0\`） |
| `StarNest-0.10.0-source.zip` | 对应源码（AGPL-3.0；含 LICENSE / MODIFICATIONS / docs/ONBOARDING.md） |
| `StarNest-CheckUpdate.zip` | 检查更新小工具：解压后把它放到可玩包目录（与 `manifest.json` 同级）双击 `StarNest-CheckUpdate.cmd` |

## 第一次玩（简版）

1. 下载 `StarNest-0.10.0-win-x64.zip` 解压到新目录；需要 Windows x64 + [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0) + 自己的星铁客户端。
2. 自备兼容的 `Resource.bin`（本仓库/Release 不含游戏资源；找发给你的人要配套一份）。
3. 解压 `StarNest-0.10.0-source.zip`，看 `docs/ONBOARDING.md`：在可玩包目录运行 `StarNest.Tools.exe init D:\StarNestData <Resource.bin>` → `config-launcher ...` → `launcher\StarNest.Launcher.exe`。

## 检查更新

- 把 `StarNest-CheckUpdate.zip` 解压到可玩包目录（与 `manifest.json` 同级），双击 `StarNest-CheckUpdate.cmd`：读取本仓 `latest.json` → `已是最新：0.10.0` 或 `发现新版本：0.10.1`（说明、下载页、sha256）。
- 也可命令行：`powershell -NoProfile -ExecutionPolicy Bypass -File .\StarNest-CheckUpdate.ps1`（`-Json` 机器可读）。
- 有 GitHub 账号的同学也可以在私有主仓点 **Watch → Custom → Releases only**；没账号就靠 Check-Update 脚本。
- 脚本只读本仓 `latest.json`，不上传、不自动下载执行。

## `latest.json`

`version / tag / publishedAt / notes / downloadUrl / assetName / assetUrl / sha256 / sizeBytes / sourceUrl / checkUpdateUrl`。  
由主仓 `scripts/Publish-Release.ps1` 生成；发新版时：在本仓发 Release（上传 win-x64.zip、source.zip、CheckUpdate.zip）→ 更新本文件 downloadUrl/assetUrl 到本仓 Release → push。

## 隐私

没有用户数据、没有遥测；只有版本号与发布说明。
