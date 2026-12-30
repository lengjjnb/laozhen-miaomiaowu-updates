# 星巢 4.8.52 H2 独立测试版

适用于 Windows x64 和 OSBETAWin4.8.52。启动器 0.11.0，服务端 0.11.0-beta4852-lab。星巢程序和配套资源缓存已打包，游戏客户端、个人登录配置、账号和存档须留在自己的电脑上。

[完整程序包](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h2/StarNest-4852-H2.zip) · [给 AI 的安装教程](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h2/StarNest-4852-H2-AI.txt) · [SHA-256 清单](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h2/SHA256SUMS.txt)

## H1 只缺 Resource.bin

如果预检返回 2 且只提示缺资源缓存，可直接[下载 Resource.bin](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h2/Resource.bin)。H1、H2 使用同一份缓存。只补缓存保留 H1 程序，节点二、三的修复需要 H2。

1. 退出游戏。通过原入口「保存并停服」，确认已停止、备份完成，再关闭启动器。找到含「开始星巢测试.cmd」的安装根目录。
2. 用 PowerShell 的 Get-FileHash -Algorithm SHA256 核验下载文件，应为 9,500,847 字节，SHA-256 如下。

    607458CDA26B92091CA29E19C20886DAB3EC66608EA75E19FD7C38C7525B524E

3. 把核验过的文件复制到安装根目录，与「开始星巢测试.cmd」同级。不要放到游戏目录。已经由星巢建好独立档的，也核对 TestData-Beta4852\profiles\practice\Config\Resource.bin，缺失时再放一份独立副本。已有文件相符就保留，不符先备份并确认版本。不要用链接或 4.8.51 缓存。
4. 按下文重新预检。不要提前创建存档目录。

## 全新安装 H2

- 安装 x64 的 .NET 10 桌面运行时和 ASP.NET Core 10 运行时。用 dotnet --list-runtimes 核对 Microsoft.WindowsDesktop.App 和 Microsoft.AspNetCore.App 均为 10.x。
- 先按上文正常停服。不同版本共用 TCP 21011 和 UDP 23312。保留旧目录、旧入口和原档。
- 核对完整程序包的 SHA-256。将 StarNest-4852-H2.zip 完整解压到新的本机可写目录，避免云同步和目录链接。不要解压源码包来运行程序。根目录已含 Resource.bin，无需再下载。
- 在根目录创建 UTF-8 文本 client-path.txt，只写一行直接含 StarRail.exe 的游戏目录绝对路径，不带引号。这里不填外部启动器路径。让星巢自行创建 TestData-Beta4852 和 Settings-Beta4852。

## 预检和建档

在安装根目录打开 PowerShell，运行以下两行。

    & .\releases\0.11.0\launcher\StarNest.Tools.exe beta-check
    $LASTEXITCODE

| 退出码 | 下一步 |
| --- | --- |
| 3 | 仅此时运行下方建档命令，随后检查新的退出码。 |
| 2 | 根据输出补齐指定项，再执行预检。建档后如果提示登录配置，先看下节。 |
| 0 | 本机预检通过。接着启动服务并验证实际登录。 |

    & .\releases\0.11.0\launcher\StarNest.Tools.exe beta-prepare
    $LASTEXITCODE

其他错误请保留原目录，记录退出码和脱敏后的错误提示。不要反复建档或运行旧版迁移脚本。

## 登录和使用

建档后，以 TestData-Beta4852\profiles\practice\Config 为基准，按预检提示在本机配置与客户端配套的 Security\LoginRsaPrivateKey.pem 和 Security\LoginRsaPublicKey.pem。ClientSecretKey.ec2b 与 Hotfix.json 按本机服务配置核对。仅使用自己有权使用的配套文件。不要把密钥、账号或存档发到聊天、工单或仓库。

1. 预检通过后双击「开始星巢测试.cmd」。在「设置 → 一键启动与游戏入口 → 选择程序」选择自己平时使用的启动器并保存。首次测试建议先关闭自动开游戏。
2. 点「启动个人服」，等到就绪。需要测试账号时，在本机打开 [注册页](http://127.0.0.1:21011/login-platform/register.html) 自行注册，使用独立密码。点「打开游戏启动器」，自行登录并确认进图。
3. 退出游戏后点「保存并停服」，确认已停止并检查新备份。回退时关闭新入口，再用匹配旧版的客户端和原入口。独立安装的进度不会自动同步。

## 本次改动与验证范围

H2 将「太平新岁·其十二」节点一的敌人坐标修复扩展到节点二、三，统一切换节点、重试和场景刷新的坐标。保留 H1 的奇旅进度、流萤选形态时的商店扣费和网页工坊编辑修复。

本机实战已确认节点一、二能命中并进战。节点三已记录到修正坐标，实机进战和全程结算仍待确认。公开包通过临时档启动、注册、工坊、保存停服和备份恢复测试。

程序按 AGPL-3.0 提供。[对应源码](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h2/StarNest-4852-H2-source.zip)随此版发布。游戏及相关数据权利归原权利人所有，程序源码许可不涵盖资源缓存。本项目与游戏官方无关联。
