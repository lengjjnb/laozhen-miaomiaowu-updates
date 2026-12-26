# 星巢 4.8.51 · W3 hall10 测试版

**已安装公开版 W3 hall7 的用户可直接升级。** 这版重点修复「我见奇旅 → 吉星赐福」里连续强化后只剩一张卡，以及开拓者当前命途编号与候选卡编号不同的情况。七组服务端回归通过。hall10 仍待游戏内验证，建议在独立副本测试。

[下载补丁（1.45 MiB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-hall10/StarNest-4851-W3-hall10.zip) · [发布说明](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3-hall10) · [SHA-256](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-hall10/SHA256SUMS.txt) · [机器可读清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall10/docs/StarNest-4851-W3-hall10.json) · [增量源码和更新工具源码](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-hall10/StarNest-0.11.0-beta4851-W3-hall10-source-patch.zip)

## 给本机 AI 的更新指令

> 请按 [星巢 W3 hall10 测试版指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall10/docs/StarNest-4851-W3-hall10.md) 和 [版本清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall10/docs/StarNest-4851-W3-hall10.json) 检查当前星巢 4.8.51 安装。在本机先定位目标根目录，确认用户已退出游戏、正常保存停服、留有可用的独立存档备份并关闭启动器和换装工具。只对清单与资源完整匹配的公版 W3 hall7 安装 hall10，已是 hall10 就只检查。核对补丁 SHA-256 为 `F9BD32C78D8A7DFE84EA3666C425FF4F4F4BD8FC285A8FF8B692255676A080EE`，完整解压后按指南检查、安装、复查。保留所有程序备份和存档，不要强制覆盖、改客户端、上传玩家文件或清理其他入口。版本、路径、备份、校验或占用状态异常就停止，报告当前情况。完成后告诉我实际版本、检查结果和回退办法。

## 先确认版本

Windows x64，0.11.0-beta4851 Candidate。根目录同时包含 `Resource.bin` 和 `releases`。以 `releases/0.11.0/manifest.json` 的 SHA-256 和工具检查结果为准，工坊标题可能仍显示 W2。

| 检查结果 | 下一步 |
| --- | --- |
| W3 hall7 | 直接使用本页补丁 |
| W3 hall10 | 已安装，复查后即可使用 |
| W2 | 先按 [W3 hall7 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3/docs/StarNest-4851-W3.md) 更新到 hall7，复查后再回来 |
| 原版、W1 | 先按 [W2 指南](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/blob/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.md) 完成适用的前置步骤，再依次装 hall7 和 hall10 |
| 其他测试构建、自编译、资源或文件不符 | 停止。保留现有目录及备份，不能手动替换 DLL |

| 文件 | SHA-256 |
| --- | --- |
| hall7 程序清单 | `9F007626877E52B883B81E5C9A40E28E546F905ADC4B14A47883C87A6DC51F28` |
| hall10 程序清单 | `C5CB143694AC4F46FDCA4E3A261B82933087F8E95E0F53FAD4507D4603FB6008` |
| 两版共用的 Resource.bin | `9789575D2C97F8A536E5F793E924F41767C9E8F79C8B997A560EEF0793A97F86` |
| StarNest-4851-W3-hall10.zip | `F9BD32C78D8A7DFE84EA3666C425FF4F4F4BD8FC285A8FF8B692255676A080EE` |

## 安装与回退

1. 退出游戏，正常保存停服。确认有可用的存档快照并另行备份，关闭启动器和一键换装工具。以下操作只更新程序，不能替代存档备份。
2. 用 PowerShell 的 `Get-FileHash -Algorithm SHA256 -LiteralPath "补丁文件路径"` 比对上表。完整解压到独立目录，保留整个补丁文件夹。
3. 把星巢根目录拖到 `01-检查版本.cmd` 上。确认匹配 hall7 并且程序都已退出，再把同一根目录拖到 `02-安装hall10.cmd` 上。
4. 安装后再次运行检查，确认 hall10。只更换版本目录内的 `server/March7thHoney.GameServer.dll` 与 `manifest.json`。保留根目录下 `StarNest-Backup-4851-W3` 的所有子目录。
5. 需要回退时，先重复第 1 步，再把根目录拖到 `03-回退至hall7.cmd` 上，检查已恢复到 hall7。回退只还原程序，游玩后写入的进度仍在。若还需退回 W2，使用原 hall7 工具和它生成的对应备份。

在完整解压的补丁目录内运行 `.\01-检查版本.cmd "星巢根目录" --no-pause`。安装或回退时将命令名分别换成 `02-安装hall10.cmd` 或 `03-回退至hall7.cmd`。路径须替换为实际绝对路径。逐项检查退出码及输出。检查模式只报告占用情况，出现需先退出的提示时暂停安装。非零退出码立即停止。

## 实机重点

本版已在独立存档副本上复核单卡补齐、当前命途强化、重复提交和重登。自动测试用的资源缓存缺少异容所 G235/A1 锚点，无法凭此确认实机落点与页面是否可操作。

- 建议从异容所以外的普通地图打开指南，传送到「我见奇旅」。确认能打开并关闭规则说明，按 Esc 能退出，再试「开始旅途」。本版对登录时的一项活动偏好做了兼容处理，保留存储值。同一入口传送可能停留在地图上，地图交互和同一次登录内的再次打开仍待验证。
- 「吉星赐福」尚有强化次数时，正常名册应保留三张卡。若出现三月七和开拓者，先强化三月七，再强化开拓者，确认每次只消耗一次选择。旧档只剩一两张卡时也可重登观察。
- 记录刚进入时的刷新次数，连续刷新四次，确认是否仍能换牌。服务端开放重复刷新，客户端按钮与数值显示仍需验证。强化总次数、单人层数限制和关卡成绩保持原有规则。
- 本版不恢复工坊的奇旅面板。可操作的普通地图上，可私聊本机系统好友发送 `奇旅` 查看原有说明。建队选关、战斗操作栏、攻击、结算和重进仍需实机确认。

如遇异常，请反馈检查工具显示的版本、起始地图、所选角色与命途、操作顺序、剩余次数和出错时间。可在工坊「反馈」生成存档文档，只私发给维护者。请勿在公开页面上传存档、诊断包、账号或登录信息。
