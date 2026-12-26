# 星巢 4.8.51 · W2 更新说明

**[下载 W2 联合补丁（6.61 MiB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w2/StarNest-4851-W2-Auto.zip)** · [校验值](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w2/SHA256SUMS.txt) · [机器可读清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.json) · [本次发布](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w2)

可用于 [2026-12-25 完整一键包](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-oneclick-20261225) 和已装 [W1](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w1) 的相同安装。仅服务端、4.7.55 或其他构建不适用。无需另装 W1。

可复制给能操作本机的 AI

> 请按 https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.md 检查并更新我正在用的星巢 4.8.51 到 W2。先核对快捷方式目标、停服状态、独立存档快照、补丁哈希和当前版本。有多份安装且无法确认目标，或任一校验失败时，停下来告诉我。保留存档、设置和 MOD。完成后复核 W2 清单及本机工坊。

只更新 Windows x64 的星巢 0.11.0-beta4851 Candidate。原版和 W1 可以使用同一个包。稳定版、其他资源版本或自改的发行目录请停在检查步骤。无需下载游戏、MOD 或他人的存档。

## 更新

1. 在正在使用的启动器里保存并停服，留好可恢复的正常存档快照。退出游戏、星巢启动器和一键换装。
2. 核对 `StarNest-4851-W2-Auto.zip` 的 SHA-256 为 `7C44704290D8BD3768F22ADE7247D6C41AFC0E35D371B9F734B4CC33296FFA7A`。完整解压，保留内部目录层级。
3. 找到**平时实际使用的那套星巢**。根目录要同时有 `releases` 和 `Resource.bin`。有多套安装时，从快捷方式属性核对目标。打开 `releases\0.11.0\launcher\StarNest.Launcher.exe` 的用户应向上回到含 `releases` 的目录。
4. 将这一个星巢根目录拖到补丁里的「00-一键更新到W2.cmd」。也可以把解压出来的整个 `StarNest-4851-W2-Auto` 目录放在 `releases` 旁，再双击「00」。原版会自动经过 W1，已装 W1 只做后半段。成功后保留程序备份。
5. 从刚刚更新的那套入口启动，确认右上角有 **W2**。个人服就绪后点「星巢工坊」，确认网页标题也有 **W2**，并且顶部能直接看到「我见奇旅」。浏览器没弹出可点「复制工坊链接」，或在同一台电脑打开 [本机工坊](http://127.0.0.1:21011/srtools)。旧页面可按 Ctrl+F5 刷新。若仍没有 W2，核对占用 21011 的服务属于哪个目录，先在对应启动器保存并停服。

## 玩家的三个入口

- **我见奇旅**。在普通地图从「指南 → 逐光捡金 → 我见奇旅 → 传送」进入，或在工坊顶部点「我见奇旅 → 读取进度 → 进入挑战」。本版资源缺少大厅落点时会直达当前战斗区。进入后靠近敌人普攻。中央装置无需交互。
- **如果能走却没有操作栏**。等地图加载完成，在同机工坊按 Ctrl+F5，点顶部「我见奇旅 → 读取进度 → 立即开战」，再切回游戏确认。未开战、已结算或已败退时可选「离开战斗区」回到原地图，保留已结算进度。若工坊显示战斗中但游戏始终没出现回合界面，请正常退出游戏再登录，未完成的战斗不记通关。
- **继续奇旅**。四图依次至少需要 8、12、16、24 名不同角色，含可用试用角色。日常满队优先。重打后在工坊核对两次成绩，明确选择「保留原成绩」或「使用本次成绩」。每张图完成后，在工坊选「结束本轮，进入下一图」。已完成但尚未结束的当前轮从指南进入会重试首关。
- **混沌回忆**。同一账号登录游戏并回到普通地图。打开「工坊 → 怪物设置 → 混沌回忆 → 选择两队」，核对期数、11 或 12 层，两队各选 1 至 4 位互不重复的已拥有角色，点「进入游戏实战」。该入口从上半场开始，玩家需要在游戏中接敌和战斗。开启时不改星数、不领取奖励。原生列表的锁图标仍需实机确认。
- **角色加强和奇缘星魂**。先从星巢服拉取自己的配装，点击工坊顶部「角色加强 / 奇缘」，选角色后在星魂页调整并点「仅同步开关」。这不会覆盖原有光锥、遗器、普通星魂和材料。灵砂、罗刹、波提欧、乱破为试验加强。奇缘星魂支持景元、丹恒·饮月和黄泉。游戏内按钮是否可用、四人实际倍率均待同版客户端验证。内圈 331、332 沿用 W1 试验配置。

## 实机验收范围

当前已验证服务端开局消息、战斗、模拟结算、断线重登及工坊按钮。仍需在同版游戏确认原生大厅、操作栏以及工坊主动开战是否显示回合界面。反馈时请注明「能否移动、普攻是否有效、工坊显示的状态、有没有进入回合界面」。

## 遇到问题怎样反馈

遇到 Bug 时先别退出游戏，保持只有自己在线。在启动器点 **反馈 → 生成存档文档 → 保存存档文档 ZIP**。可以留空，也可以先简短写出「在哪一关、点了什么、看到什么」。请把生成的 `星巢存档文档-W2-日期-时间.zip` **私发给维护者**。

包内只有中文报告和 `gameplay.json`，包含版本、游戏地图坐标、阵容、角色养成与开关、挑战进度和战斗状态。程序不自动上传，也不会提取账号密码、聊天、登录配置或整份数据库。自填的文字会原样写入，请勿写账号、密码、令牌等隐私内容。不要将文档挂到公开 Issue，不用发「存档」页的完整备份。诊断文档无法还原存档。游戏无法登录时请改用普通文字反馈，附上已遮去隐私的截图和版本。

## 给协助安装的 AI

只对玩家确认的那一个根目录操作。先按固定版本发布记录核对 ZIP 的完整哈希，再解压到空目录，把下方示例路径改成实际位置。不要复用来源不明的解压目录。原版和 W1 可以安装，若已是 W2 且 Check 通过就不必重装。请在本机运行，勿读取或转发账号、登录材料、玩家存档和诊断文档。

```powershell
$root = 'D:\Games\StarNest-4.8.51'
$patch = 'D:\Downloads\StarNest-4851-W2-Auto'
$archive = 'D:\Downloads\StarNest-4851-W2-Auto.zip'
if ((Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash -ne '7C44704290D8BD3768F22ADE7247D6C41AFC0E35D371B9F734B4CC33296FFA7A') { throw '补丁校验失败' }
$before = (Get-FileHash -LiteralPath (Join-Path $root 'releases\0.11.0\manifest.json') -ErrorAction Stop).Hash
if ($before -notin @('40A02028B427AA982B99BF7696CB715D84815A97E9CB1B1FDD7D90814082F3F2', 'DD6E0CB9BBDA1AEBC76B3191A5F4B73E11C9D6B4B7938955E14BC7248B665B65', 'F6DA3CDEBC8C6FC071DD451C0C0F46BBD9353EC9D6B864032880849DFAA3A86E')) { throw '当前版本不匹配' }
if ((Get-FileHash -LiteralPath (Join-Path $root 'Resource.bin') -ErrorAction Stop).Hash -ne '9789575D2C97F8A536E5F793E924F41767C9E8F79C8B997A560EEF0793A97F86') { throw '资源版本不匹配' }
function Invoke-StarNestW2([string]$Action) {
    $tool = Join-Path $patch 'quick\StarNest.Joint'
    $runtime = Join-Path $root 'runtime\dotnet.exe'
    if (Test-Path -LiteralPath $runtime) {
        if ((Get-FileHash -LiteralPath $runtime -ErrorAction Stop).Hash -ne '21A46F1E5235CF4E844B9DE5429F0E198B9C97A41F0503A66442F1D639CA3EE6') { throw '随包运行时版本不匹配' }
        & $runtime "$tool.dll" $Action $root
    } else {
        & "$tool.exe" $Action $root
    }
    if ($LASTEXITCODE -ne 0) { throw "更新工具返回 $LASTEXITCODE，请查看上方提示" }
}
Invoke-StarNestW2 Check
```

仅当 Check 返回 0、显示原版或 W1，且已确认路径、正常停服及可恢复的备份后，才在同一个 PowerShell 窗口继续。

```powershell
Invoke-StarNestW2 Install
Invoke-StarNestW2 Check
$manifest = Join-Path $root 'releases\0.11.0\manifest.json'
if ((Get-FileHash -LiteralPath $manifest).Hash -ne 'F6DA3CDEBC8C6FC071DD451C0C0F46BBD9353EC9D6B864032880849DFAA3A86E') { throw 'W2 校验失败' }
```

检查通过应为 W2，85 个文件和资源缓存匹配。若缺文件、文件被占用、版本不符或存在其他进程，停止操作并查看提示，禁止强行覆盖。不要运行存档里的内容、索取密码、改客户端、删 MOD 或移动玩家数据库。

## 回退

退出相关程序后，将相同目录拖到「03-回退到W1.cmd」。如需继续退回原版，先在 W1 逐账号关闭四人试验加强、同步、核实、保存并停服。确认当初使用 W1 安装器且保留了原版备份，再执行「从W1回退到原版.cmd」。两级程序备份分别为 `StarNest-Backup-4851-W2` 和 `StarNest-Backup-4851-W1`。程序回退不会回滚游戏进度。
