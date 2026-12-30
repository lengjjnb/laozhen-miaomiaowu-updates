# 星巢 4.8.52 H1 · Windows 独立测试版

适用于 OSBETAWin4.8.52。请解压到全新目录，与 4.8.51 分开使用。本版不改变稳定版更新通道。

**下载前先核对资源。** 这是启动器和服务端的完整程序包，游戏客户端、配套资源缓存、登录材料、外部启动器和玩家数据均需自行准备。缺少对应资源时，启动器会停在预检页。请勿将自己的配置、密钥或存档上传至 GitHub。

[发布页](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4852-h1) · [程序包](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h1/StarNest-4852-H1.zip) · [对应源码](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h1/StarNest-4852-H1-source.zip) · [SHA-256 校验清单](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4852-h1/SHA256SUMS.txt)

## 这次改了什么

- **混沌回忆**　统一「太平新岁·其十二」首节点进场、查询与刷新时的怪物坐标，修复场上看不到敌人、普攻无法进战的问题。
- **我见奇旅**　修复重复进入时旅途进度可能重置的问题。
- **货币战争**　处理流萤等待形态选择时，商店操作仍可能扣钱的问题。保留已选形态。
- **网页工坊**　修复编辑内容丢失。公开版使用文字标识区分属性和命途。
- **独立环境**　启动器 0.11.0 和服务端 0.11.0-beta4852-lab 配套使用，独立保存设置、练习档和备份。

## 安装前

1. 使用 Windows x64，安装 .NET 10 桌面运行时和 ASP.NET Core 10 运行时。下文的命令行检查需要 PowerShell 7.4 或更高版本。
2. 准备有权使用的 4.8.52 客户端和对应的 `Resource.bin`。本版要求缓存 SHA-256 为 `607458CDA26B92091CA29E19C20886DAB3EC66608EA75E19FD7C38C7525B524E`。旧版缓存或其他构建的同名文件不能混用。
3. 先退出游戏，在旧入口点「保存并停服」，确认已停止且有可用备份。关闭旧启动器。新旧服务共用 TCP 21011 和 UDP 23312，一次只能启动一个。
4. 以 `Get-FileHash .\StarNest-4852-H1.zip -Algorithm SHA256` 核对下载文件与发布页的校验清单。将 ZIP 完整解压到本机可写的新目录，避开目录链接和同步盘，保留原目录。

## 首次使用

1. 打开含有「开始星巢测试.cmd」的目录。把核验过的 `Resource.bin` 放在同一层。用 UTF-8 编码创建 `client-path.txt`，只写一行包含 `StarRail.exe` 的目录完整路径，省略引号和程序文件名。
2. 双击「开始星巢测试.cmd」检查环境。首次检查通过后点「新建独立档」。也可在此目录运行 `pwsh -File .\start-beta4852.ps1 -CheckOnly`，仅当返回 3 时运行 `pwsh -File .\start-beta4852.ps1 -PrepareOnly` 建档。
3. 新建档后若提示缺少登录配置，请先关闭启动器。在 `TestData-Beta4852\profiles\practice\Config` 中配置自己本机服务的配套材料。登录文件为 `Security\LoginRsaPrivateKey.pem` 和 `Security\LoginRsaPublicKey.pem`，另核对同级配置目录下的 `ClientSecretKey.ec2b` 和 `Hotfix.json`。只使用对应版本的授权配置，保留建档程序生成的数据库和目录结构。切勿用其他人的整个档案覆盖。
4. 再做一次检查。返回 2 表示仍缺少条件，按检查结果处理。返回 0 表示本机预检通过。预检不会代替登录验证。
5. 用「开始星巢测试.cmd」进入服务管理，点「启动个人服」，待就绪后再使用自己的游戏启动器和本机测试账号。外部启动器路径需要在本机设置。若游戏显示更新提示或读图停滞，请先核对客户端和资源是否同版。

## 保存与回退

退出游戏后点「保存并停服」，等状态变成已停止，在「存档」中检查备份。保留整个安装目录，尤其是 `TestData-Beta4852` 和 `Settings-Beta4852`。如需回退，关闭当前启动器，用原目录的客户端、原版程序和原档启动。两边进度各自保存。包内迁移脚本仅用于合成数据测试。

## 验证范围

本地同版实机确认了第十二关首节点显示敌人并能普攻进战。后续节点与完整结算仍需实机复核。公开版从对应源码重新编译，去掉了本机示例信息和内嵌游戏图标。已检查文件清单、临时档启动、注册、网页工坊、保存停服和备份恢复。完整变更与许可见程序目录下的 `MODIFICATIONS.md`、`LICENSE` 和 `THIRD-PARTY-NOTICES.md`。
