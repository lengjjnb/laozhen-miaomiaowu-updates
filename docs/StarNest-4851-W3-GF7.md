# 星巢 4.8.51 · W3 GF7 测试版

**已安装公版 W3 hall15 的 Windows x64 玩家可直接升级。** 本次合并货币战争 2.2、命令方块 M7.5 及二星选择修复，无需中间测试版。原有存档继续使用。

**[下载 GF7 增量补丁（8.53 MiB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-gf7/StarNest-4851-W3-GF7.zip)** · [发布说明](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3-gf7) · [版本清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-gf7/docs/StarNest-4851-W3-GF7.json) · [校验值](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-gf7/SHA256SUMS.txt) · [增量源码和工具源码](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.11.0-beta4851-w3-gf7/StarNest-0.11.0-beta4851-W3-GF7-source-patch.zip)

## 先确认版本

| 当前版本 | 下一步 |
| --- | --- |
| 公版 W3 hall15 | 按下方步骤安装 GF7 |
| 由本补丁安装的 GF7 | 只运行检查，无需重复安装。保留工具生成的 hall15 备份 |
| 手动部署或内部测试的 GF7 | 不要重复安装。本工具需要配套的 hall15 备份，缺少时会拒绝继续 |
| hall10 | 先装 [hall15](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3-hall15) |
| hall7 | 先装 [hall10](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3-hall10)，再装 hall15 |
| W2 | 先装 [hall7](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.11.0-beta4851-w3)，再逐级升级 |
| 2026 年 12 月 25 日的完整一键包或 W1 | 按 [W2 指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w2/docs/StarNest-4851-W2.md) 安装后逐级升级 |
| 其他版本、仅服务端、混装或改过程序文件 | 停止安装，先核实来源与程序清单 |

启动器仍使用 0.11.0 版本号。请以检查工具报告和清单摘要为准。安装目标是同时含有 `releases` 和 `Resource.bin` 的星巢根目录。切勿选择游戏客户端目录、压缩包或备份目录。

## 安装与回退

1. 正常退出游戏，在星巢保存并停服，确认最新存档快照可用，另存一份备份。关闭星巢启动器、游戏启动器和换装工具。
2. 下载 `StarNest-4851-W3-GF7.zip`，用 PowerShell 执行 `Get-FileHash -LiteralPath "补丁完整路径" -Algorithm SHA256`，核对下表。完整解压到独立目录。
3. 将星巢根目录拖到 `01-检查版本.cmd`，核对目标路径和版本。确认是公版 hall15 且没有程序占用后，将同一根目录拖到 `02-安装GF7.cmd`。检查未通过时请停止，不要手工覆盖文件。
4. 再执行一次检查，确认 GF7 和 85 个程序文件校验通过。保留补丁文件夹以及 `StarNest-Backup-4851-W3` 下的全部备份。更新包含 13 个程序目录文件和发行清单。已存在的默认语言文件仅在与原版匹配时跟随更新，保留自定义翻译。标准 Native 布局若有配套的一键换装入口，还会同步已匹配的换装组件。
5. 如需退回 hall15，建议先处理待选命途、结束使用新版内容的对局，再按第 1 步备份停服。把同一目录拖到 `03-回退至hall15.cmd`，复查 hall15。程序回退保留玩家进度，旧版可能不识别新版新增的对局内容。不要把程序备份当作存档备份。

可在解压后的补丁目录使用 `.\01-检查版本.cmd "星巢根目录" --no-pause`。安装或回退换成相应文件名。退出码 0 代表该命令执行成功，安装前仍需确认检查结果、占用状态和备份。

| 文件 | SHA-256 |
| --- | --- |
| StarNest-4851-W3-GF7.zip | `9625287CB27275414D44E8C51977BF9260DC01C14BE1EDC7AF213D3DBA3BFE77` |
| hall15 的 releases/0.11.0/manifest.json | `91A64114713628385607A2499AE69101273ACBC7A1DB93DFC1439DD6CC2A6E39` |
| GF7 的 releases/0.11.0/manifest.json | `EBAFF180B5AA6316E4FC8BC6B038713882E26CFBD530EAE5BB19AB31BB7EDD8F` |
| 两版共用的 Resource.bin | `9789575D2C97F8A536E5F793E924F41767C9E8F79C8B997A560EEF0793A97F86` |

## 货币战争里怎么用

- **职级和难度**　新局可选 A8-30，基础难度 105。开局后按 F8 或点悬浮鱼图标，确认助手为 M7.5。在「难度」框输入 `200` 并预览、执行，或发送 `难度 200`。下一场战斗生效。调节难度保留本局职级和奖励规则，点「恢复默认」再执行可撤销覆盖。
- **1 至 999 的含义**　1 至 300 使用原生难度表。301 至 999 为本地扩展，沿用第 300 档的基础数值，每高一级再增加 1 个百分点的敌方生命参数。最终值还受投资、节点和已有控制台设置影响。
- **命令方块**　打开面板和提交时会刷新对局信息。预览后若发生购买、换局或阶段变化，请重新确认。收到状态已变化的提示时，先查看当前数值再操作。
- **二星流萤**　新局首次在前排合成二星，处理完其他必选项后应出现选择。若在备战区合成，则等上场再选。「维持现状」保留二星普通流萤，「更改命途」转为一星流萤·末光，保留站位和装备。待选择时可用 `/grid firefly 1` 保留或 `/grid firefly 2` 转换。**已选过的存档不会重新弹窗。**
- **终末主**　备战区已有两张一星时，购买标有两颗星的第三张，应只扣 3 金币并合成二星。已修正开拓银轨商品编号同步。可继续核对换位、商店刷新和重登后的显示。

## 验证范围

12 组自动回归通过，含货币战争 1020 项。启动器测试 366 项，命令方块回环测试 24 项。模拟购买、两种流萤选择、重复确认和重连的 21 帧数据已按 4.8.51 消息结构独立解析。**二星弹窗、商店画面及高难度下的实际战斗效果仍待玩家实测。**

「我见奇旅」保留 [hall15 的设置与限制](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-hall15/docs/StarNest-4851-W3-hall15.md)。退出活动再次打开首页时，保持星巢服务运行，重登游戏后从基座舱段走指南。遇到「重复请求」请勿连点。

## 可复制给本机 AI

> 请按 [GF7 安装指南](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-gf7/docs/StarNest-4851-W3-GF7.md) 和 [版本清单](https://raw.githubusercontent.com/lengjjnb/laozhen-miaomiaowu-updates/v0.11.0-beta4851-w3-gf7/docs/StarNest-4851-W3-GF7.json) 检查星巢 4.8.51。先核对目标根目录，确认游戏已退出、服务已保存停止、另有可用存档备份、启动器和换装工具已关闭。只给匹配公版 W3 hall15 的目录安装 GF7，已有 GF7 就只复查。核对程序补丁 SHA-256 为 `9625287CB27275414D44E8C51977BF9260DC01C14BE1EDC7AF213D3DBA3BFE77`，完整解压后依次检查、安装、复查。版本、路径、占用、备份或校验不符就停止并报告。保留原档和全部程序备份，不强行覆盖、不修改游戏客户端、不上传玩家文件。完成后说明检查结果和回退步骤。
