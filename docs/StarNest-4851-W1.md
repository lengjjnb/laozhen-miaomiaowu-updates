# 星巢 4.8.51 W1 测试补丁安装指南

适用于 Windows x64 上的 [星巢 0.11.0-beta4851 Candidate 完整一键包（2026-12-25）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-oneclick-20261225)。这是增量更新，需要已有的同批原包。仅服务端、4.7.55、其他构建或混装目录均不能直接套用。安装时退出游戏、启动器和一键换装，保留存档快照。建议先在测试档验证。

## 交给自己的 AI

复制这段话给能操作你电脑的 AI。也可以自己按下文操作。

> 请按这份指南帮我将已有的星巢一键包更新到 W1，先确认目录和备份，使用固定版本及 SHA-256 校验，检查通过后安装并复查。若有多份安装、需要我保存停服、版本不符或发现本地改动，请停下告诉我具体情况。保留账号、存档和 MOD，不要重装游戏、上传本机文件或修改星魂。指南地址为 https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w1/docs/StarNest-4851-W1.md

[发布页](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w1) · [下载 W1 补丁 ZIP](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w1/StarNest-0.11.0-beta4851-W1-patch-win-x64.zip) · [机器可读版本清单](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w1/StarNest-4851-W1.json) · [校验清单](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w1/SHA256SUMS.txt)

## 手动安装

1. 在原启动器创建一份能恢复的存档快照，保存并停服。退出游戏、启动器和一键换装。保留所有原文件。
2. 找到原包中的 `StarNest-4.8.51` 文件夹。这里应同时有 `Resource.bin` 和 `releases\0.11.0\manifest.json`。请勿选到游戏客户端目录、上一级目录或 `releases` 里面。
3. 下载上方的补丁 ZIP，核对下方 SHA-256。完整解压出 `StarNest-4851-Workshop-Patch` 文件夹，放在 `releases` 旁边。不要单独复制 DLL，不要在 ZIP 内直接运行。
4. 双击补丁文件夹内的 `01-检查版本.cmd`。显示「原版」后才运行 `02-安装补丁.cmd`。看到「已更新」时无需再次安装。安装后再检查一次。若系统提示缺少 .NET，可按下文使用一键包自带的便携版 .NET 10。
5. 从原来的入口启动，等待个人服「已就绪」，再点「星巢工坊」。浏览器没弹出时点「复制工坊链接」，在同一台电脑打开。默认地址为 `http://127.0.0.1:21011/srtools`，停服时不可用。

## 本地 AI 操作顺序

以用户指定的星巢目录为准。只在已获授权的本地安装目录内操作，下载和解压使用独立空目录。若用户只要求检查，执行到 Check 即可。发现多个目标、备份缺失、文件被占用或服务仍在运行时，先处理对应问题，不要强杀进程、删除文件、覆盖改版或自行降级。无需管理员权限、账号密码、修改安全设置或上传日志。

1. 确认用户已在原启动器完成存档快照、保存停服、退出相关程序。安装器的备份只含程序文件。不要读取账号、密钥、存档内容或替用户改配装。
2. 只选发布页的 `StarNest-0.11.0-beta4851-W1-patch-win-x64.zip`，大小为 3,941,061 字节。跳过 GitHub 自动生成的源码包。校验 ZIP 后才解压，使用完整目录结构，拒绝覆盖现有补丁目录。解压后的入口为 `StarNest-4851-Workshop-Patch\tool\StarNest.Update.dll`。
3. 对照清单核对 `releases\0.11.0\manifest.json` 和 `Resource.bin`。原始清单或 W1 清单才可继续到 Check。使用同批一键包内的 `runtime\dotnet.exe`，或者可信的本机 .NET 10 x64。以下为示例，先把三个路径替换为实际值。路径有空格和中文时保留引号。

```powershell
$ErrorActionPreference = 'Stop'
$root = 'D:\Games\StarNest-4.8.51'
$zip = 'D:\Downloads\StarNest-0.11.0-beta4851-W1-patch-win-x64.zip'
$stage = 'D:\Downloads\W1-new'
if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne '51872E0BDF1EA5BA6915089505FE361AAF487B09510D22A15FC2E77A149221D1') { throw 'ZIP 校验未通过' }
if (Test-Path -LiteralPath $stage) { throw '请使用新的空目录' }
$manifest = Join-Path $root 'releases\0.11.0\manifest.json'
$old = '40A02028B427AA982B99BF7696CB715D84815A97E9CB1B1FDD7D90814082F3F2'
$new = 'DD6E0CB9BBDA1AEBC76B3191A5F4B73E11C9D6B4B7938955E14BC7248B665B65'
$state = (Get-FileHash -LiteralPath $manifest -Algorithm SHA256).Hash
if ($state -notin @($old, $new)) { throw '不匹配的发行清单' }
if ((Get-FileHash -LiteralPath (Join-Path $root 'Resource.bin') -Algorithm SHA256).Hash -ne '9789575D2C97F8A536E5F793E924F41767C9E8F79C8B997A560EEF0793A97F86') { throw '资源缓存不匹配' }
$dotnet = Join-Path $root 'runtime\dotnet.exe'
if ((Get-FileHash -LiteralPath $dotnet -Algorithm SHA256).Hash -ne '21A46F1E5235CF4E844B9DE5429F0E198B9C97A41F0503A66442F1D639CA3EE6') { throw '本示例仅适用于同批一键包自带的运行环境' }
Expand-Archive -LiteralPath $zip -DestinationPath $stage
$tool = Join-Path $stage 'StarNest-4851-Workshop-Patch\tool\StarNest.Update.dll'
& $dotnet $tool Check $root
if ($LASTEXITCODE -ne 0) { throw '检查未通过，保留现场' }
```

4. 只有 Check 退出码为 0、输出为「原版」、快照已完成且所有相关程序已关闭，才在同一个 PowerShell 会话执行下一段。若已经是 W1 且 Check 通过，直接报告已更新。退出码非零或结果矛盾时停止，不要跳过检查或自动回退。

```powershell
if ($state -ne $old -or (Get-FileHash -LiteralPath $manifest -Algorithm SHA256).Hash -ne $old) { throw '当前并非待更新的原版' }
& $dotnet $tool Install $root
if ($LASTEXITCODE -ne 0) { throw '安装未完成，请保留原备份和错误提示' }
& $dotnet $tool Check $root
if ($LASTEXITCODE -ne 0 -or (Get-FileHash -LiteralPath $manifest -Algorithm SHA256).Hash -ne $new) { throw '更新后的复核未通过' }
```

5. 复查输出应为「已更新」。报告所选版本、检查结果和备份位置。保留解压出的补丁文件夹，以及星巢目录中的 `StarNest-Backup-4851-W1`。本补丁只更新程序文件和发行清单。若目标是 `dist\StarNest-Native4851`，还会核对同级的 `星巢一键换装-4.8.51-Native` 并按需更新配对 DLL。其他独立衣橱不会自动改动。

## 使用与回退

- 游戏进入地图后，工坊先连接本机账号、拉取存档。只改星魂页开关时选 **仅同步开关**。「同步全部配装」会替换当前账号的光锥和遗器。无需为验证安装而执行同步。
- 灵砂、罗刹、波提欧和乱破的加强为默认关闭的试验形态。两套内圈 331、332 的实际效果和四人技能倍率待核对。奇缘星魂目前支持景元、丹恒·饮月、黄泉。混沌回忆已修复服务端上限和工坊列表，游戏菜单仍需实测。「我见奇旅」修正了部分进战、结算、重进和回溯问题，指南传送仍未修通。
- **回退前**，逐账号在新版关闭并同步四位试验加强，重新拉取确认，保存停服并退出相关程序。旧版无法识别这些新增行迹点。需要回退时运行 `03-回退程序.cmd`，或显式使用上文相同的工具和目录执行 `& $dotnet $tool Restore $root`。如果补丁放在星巢目录外，请把星巢根目录拖到对应的 cmd 上，或传入明确的根目录。
- 回退只还原程序和清单。需要恢复进度时使用升级前的存档快照。遇到版本混合或安装中断时先不要开服，保留备份，按照包内《先读我》处理。反馈只发脱敏后的错误信息。
