# 星巢 4.8.51 · 我见奇旅 W3 hall15 测试版

**仅供已安装公开版 W3 hall10 的 Windows x64 玩家升级。** 本版默认按路线逐关推进，每轮强化可刷新三次。可单独开启自由选关或无限刷新。

[下载 hall15 补丁（1.56 MiB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-hall15/StarNest-4851-W3-hall15.zip) · [发布说明](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3-hall15) · [全部校验值](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-hall15/SHA256SUMS.txt) · [版本清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall15/docs/StarNest-4851-W3-hall15.json) · [对应增量源码与更新工具](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-hall15/StarNest-0.11.0-beta4851-W3-hall15-source-patch.zip)

## 怎么进「我见奇旅」

1. 登录游戏后，先从大地图传送到「基座舱段」。在指南中点一次「我见奇旅 → 传送」。
2. 见到「星旅初程 · 已更新」时点「前往挑战」。从旅途地图选择关卡、确认编队并进场。打完一关回到旅途地图后，可直接继续下一关。
3. **退出活动后想再次打开首页，请保持星巢服务运行，只重登游戏。** 重登后再从基座舱段进入。为防整页失去响应，本版在收到本期标记后会拦截同一次登录内的重复传送。提示「重复请求」时不要连点指南或补点异容所锚点。

首次跨图进入和重复传送拦截已有实机记录。同一次登录内再次打开首页仍有限制。重打后接受新成绩、留在关内手动结束旅途时，服务端会先发完成通知再发切图通知。「旅途完成」页的确认按钮仍待实机验证。遇到卡住请记下时间和上一步操作，避免反复提交。

## 游戏内设置

在普通地图私聊本机系统好友（默认名 HyacineLover）。请先处理战斗和待确认的成绩。

| 发送内容 | 作用 |
| --- | --- |
| `奇旅设置` | 查看当前角色的选项 |
| `奇旅选关 开`、`奇旅选关 关` | 切换自由选关，开启后可用 `奇旅层 4` 准备第四层 |
| `奇旅刷新 开`、`奇旅刷新 关` | 切换无限刷新 |
| `奇旅原版` | 恢复逐关推进和有限刷新 |
| `奇旅准备 1` | 尚未开始时准备第一档队伍，可选 1 至 4 |
| `奇旅继续` | 查看待选强化或准备下一关编队。按回复中的最新编号选择强化或换牌 |

私聊只做准备，进场仍要回到游戏内旅途地图。设置按账号保存在本机。切换选项不会补发成绩或奖励。

## 安装前先核对版本

星巢版本为 0.11.0-beta4851 Candidate。根目录同时包含 `Resource.bin` 和 `releases`。检查 `releases/0.11.0/manifest.json` 的 SHA-256，工坊标题可能仍显示旧版。

| 现有版本 | 升级顺序 |
| --- | --- |
| 公版 hall10 | 直接安装本页补丁 |
| hall15 | 已是本版，只需复查 |
| hall7 | 先用 [hall10 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall10/docs/StarNest-4851-W3-hall10.md)，复查通过后再装 hall15 |
| W2 | 先装 [hall7](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3/docs/StarNest-4851-W3.md)，再依次安装 hall10、hall15 |
| 原版或 W1 | 按 [W2 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.md) 更新至 W2，再按上一行依次更新 |
| 其他测试构建、自编译版、校验不符 | 停止操作，保留原目录和备份，不要强行替换 DLL |

| 文件 | SHA-256 |
| --- | --- |
| 公版 hall10 程序清单 | `C5CB143694AC4F46FDCA4E3A261B82933087F8E95E0F53FAD4507D4603FB6008` |
| hall15 程序清单 | `91A64114713628385607A2499AE69101273ACBC7A1DB93DFC1439DD6CC2A6E39` |
| 两版共用的 Resource.bin | `9789575D2C97F8A536E5F793E924F41767C9E8F79C8B997A560EEF0793A97F86` |
| StarNest-4851-W3-hall15.zip | `3C92E5CA9BC571914B4A5136A814C11614E80238F59100251218256461CB34A3` |

## 安装、复查与回退

1. 正常退出游戏，在星巢保存并停服。确认生成了可用存档快照，另行保留备份，关闭星巢、游戏启动器及换装工具。
2. 下载本页程序补丁。用 PowerShell 的 `Get-FileHash -Algorithm SHA256 -LiteralPath "补丁文件路径"` 对照上表。完整解压到独立目录。
3. 将星巢根目录拖到 `01-检查版本.cmd`。确认是公版 hall10 且无程序占用，再将同一根目录拖到 `02-安装hall15.cmd`。
4. 再运行一次检查，确认 hall15。更新只替换 `server/March7thHoney.Command.dll`、`server/March7thHoney.GameServer.dll` 和版本清单。保留补丁文件夹及 `StarNest-Backup-4851-W3` 下所有备份。
5. 如需回退，先重复第 1 步，再将根目录拖到 `03-回退至hall10.cmd`，复查确认为 hall10。回退只还原程序，保留游玩进度。更早版本须逐级使用对应的工具与备份。

在完整解压的补丁目录内运行 `.\01-检查版本.cmd "星巢根目录" --no-pause`。安装或回退时将命令名分别换成 `02-安装hall15.cmd` 或 `03-回退至hall10.cmd`。路径须替换为实际绝对路径。逐项检查退出码及输出。检查模式只报告占用情况，出现需先退出的提示时暂停安装。非零退出码立即停止。

## 给本机 AI 的更新指令

> 请按 [星巢 W3 hall15 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall15/docs/StarNest-4851-W3-hall15.md) 和 [版本清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall15/docs/StarNest-4851-W3-hall15.json) 检查本机星巢 4.8.51。先确认目标根目录、游戏已退出、服务已保存停止、存档另有可用备份、启动器及换装工具已关闭。只对清单和资源完整匹配的公版 W3 hall10 安装 hall15，已有 hall15 就只复查。补丁 SHA-256 应为 `3C92E5CA9BC571914B4A5136A814C11614E80238F59100251218256461CB34A3`。完整解压后按指南检查、安装、复查。路径、版本、占用、备份或校验异常请停止并说明。保留现有存档和程序备份，不强制覆盖、不修改客户端、不上传玩家文件。完成后说明实际版本、验证结果、二次进入方法及回退步骤。

遇到问题请反馈版本、起始地图、点击顺序和时间。若涉及结算，请注明是否重打、是否接受覆盖、结束前是否已离开关卡。不要在公开页面上传存档、诊断包或账号信息。
