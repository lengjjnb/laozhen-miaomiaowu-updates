# 星巢 4.8.51 · W3 测试补丁安装与回退

**仅供已安装 W2、愿意测试「我见奇旅」的玩家。** 先在独立测试环境试用。旧版实机出现过活动页整页点不动、Esc 无效，以及进场后只有移动、没有操作栏。本版调整了进场流程，**尚未实机确认这两处问题已解决**。不方便测试的玩家可继续用原版或 W2。

[下载 W3 增量补丁（2.36 MiB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3/StarNest-4851-W3-hall7.zip) · [校验值](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3/SHA256SUMS.txt) · [版本清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3/docs/StarNest-4851-W3.json) · [W3 发布页](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3)

## 转发给能操作本机的 AI

> 请按 https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3/docs/StarNest-4851-W3.md 检查并更新我正在使用的星巢 4.8.51 到 W3 测试版。先从快捷方式确认安装目录，核实已有可恢复的存档快照、游戏和相关程序已正常退出、服务已保存停服。只接受说明里的官方版本，原版或 W1 先按 W2 指南更新并复核。核对包和清单的 SHA-256 后再逐步执行。多份安装无法确定目标、任何校验失败或版本不符就停下来说明。保留存档、设置、MOD 和备份，不强关进程、不上传个人文件。完成后报告当前清单、检查结果、回退位置和待实测项。

## 先确认版本

仅用于 Windows x64 的星巢 0.11.0-beta4851 Candidate。根目录里要有 `Resource.bin` 和 `releases/0.11.0/manifest.json`。不要选客户端目录、补丁目录或 `server` 子目录。程序和工坊标题可能仍显示 W2，按下表核对 **manifest.json 文件本身** 的 SHA-256。

| 当前清单 | 下一步 |
| --- | --- |
| 原版 `40A02028B427AA982B99BF7696CB715D84815A97E9CB1B1FDD7D90814082F3F2` | 按 [W2 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.md) 先装 W2 联合补丁 |
| W1 `DD6E0CB9BBDA1AEBC76B3191A5F4B73E11C9D6B4B7938955E14BC7248B665B65` | 按 [W2 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.md) 先装 W2 联合补丁 |
| W2 `F6DA3CDEBC8C6FC071DD451C0C0F46BBD9353EC9D6B864032880849DFAA3A86E` | 可以检查并安装 W3 |
| W3 hall7 `9F007626877E52B883B81E5C9A40E28E546F905ADC4B14A47883C87A6DC51F28` | 仅检查，无需重复安装 |

其他构建、本地联调版、稳定版、4.7.55 或自行改动的程序目录请停在检查步骤。不要拷贝别人的清单或混用 DLL。W3 包内没有 W2，也没有游戏客户端。

## 安装

1. 先正常退出游戏，在启动器里保存停服，保留单独可恢复的存档快照。退出启动器和换装工具。反馈文档不能恢复存档。
2. 核对 `StarNest-4851-W3-hall7.zip` 的 SHA-256 为 `9EBAF02103D9A5C790D79EBB884E46631F3BCF600B314135A1E7AAE068000259`。完整解压到一个新目录，保留内部结构。不要直接覆盖游戏或星巢目录。
3. 把已确认的**星巢根目录**拖到 `01-检查版本.cmd`。确认识别为 W2 且检查通过后，将同一目录拖到 `02-安装W3.cmd`。如提示文件占用、校验失败或备份异常，保留提示并停止。
4. 再用 `01-检查版本.cmd` 检查，确认清单为上表的 W3。用原快捷方式启动，本机工坊刷新后应不再显示「我见奇旅」面板，仍有「角色加强 / 奇缘」与「怪物设置」。遇到旧网页先按 Ctrl + F5。

## 测试内容

- **活动入口**　指南 → 逐光捡金 → 我见奇旅 → 传送。目标是异容所的「星旅初程」活动页。请先测规则说明、关闭和 Esc，再测开始或继续旅途。地图 F 交互未确认，网页入口已移除。
- **选关**　选难度并建队后，服务端允许在本档 4、6、8 或 13 关中任选。选关图可能把前置关临时显示成零星。不会据此写入成绩、星数或奖励。重登后能否直接点击后续关仍需实测。
- **刷新强化**　只要还有可选次数，角色强化候选可反复刷新，刷新显示维持 3。选取强化仍扣次数，角色叠加上限不变。
- **备用选关**　普通地图可操作时，在游戏内私聊本地系统好友 HyacineLover（默认 5201314）。发送 `奇旅` 查看提示。无进行中旅途时可发 `奇旅准备 1` 建队，数字 1 至 4 代表难度，准备不会进战。已有旅途可沿用该档，切换前需先结束本轮。队伍就绪后发 `奇旅 4` 选择本档第 4 关。仍受阵容、出战次数和未结算状态限制。
- **已验证的范围**　服务端模拟覆盖跨图、选关、重复刷新、战斗请求、结算、重登与重进。进场后请分别确认队伍栏、普攻入战、回合画面、结算和重进。仅到达地图不能证明战斗可用。

## 回退与反馈

如果整页无响应或无法普攻，停止重复操作。能正常退出时先退游戏、保存停服并关启动器。需要回退时，将同一个星巢根目录拖到 `03-回退至W2.cmd`，再检查是否回到上表 W2。保留 `StarNest-Backup-4851-W3` 和历次备份。回退只还原程序文件，游玩产生的数据仍留在存档里。备份缺失或哈希不符时不要手动覆盖。

反馈时写明版本、起始地图、是否已有队伍、走指南还是私聊、最后可操作的按钮。能保持自己单独在线时，可在启动器选「反馈 → 生成存档文档 → 保存存档文档 ZIP」，检查内容后仅私发维护者。不要公开上传文档、整份存档、日志或登录信息。无法登录时提供文字和已遮挡个人信息的截图即可。

## 给维护者和自动化工具

- [机器可读清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3/docs/StarNest-4851-W3.json) 列出包名、版本、摘要和相对路径。Windows PowerShell 可用 `Get-FileHash -LiteralPath '文件路径' -Algorithm SHA256` 校验。安装和回退前必须先确认路径及停服状态。
- 在完整解压的补丁目录内运行 `.\01-检查版本.cmd "星巢根目录" --no-pause`。安装或回退时将命令名分别换成 `02-安装W3.cmd` 或 `03-回退至W2.cmd`。路径须替换为实际绝对路径。逐项检查退出码及输出。检查模式只报告占用情况，出现需先退出的提示时暂停安装。非零退出码立即停止。
- 本次只修改 `releases/0.11.0/` 下的 `server/March7thHoney.GameServer.dll`、`server/WebServer.dll` 和 `manifest.json`。安装前后均需校验 85 项清单和资源版本。原启动器与换装入口保持不变。
- [对应源码增量与构建说明](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3/StarNest-0.11.0-beta4851-W3-source-patch.zip) 基于 [W2 源码](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w2/StarNest-0.11.0-beta4851-W2-source-patch.zip)。许可与第三方说明见源码附件。稳定通道不会自动下发本测试版。
