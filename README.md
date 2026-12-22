# 牢真的妙妙屋 · 下载 / 更新页（StarNest / 猫猫快手）

> **不需要 GitHub 账号**：这里是公开下载页，直接点下面的链接即可。  
> 源码在私有仓（AGPL-3.0；对应源码随每个 Release 的 `*-source.zip` 附件提供）。

## ⭐ 星巢 StarNest 0.10.5（工坊：遗器/星魂 图标 + 名字）· 最新

👉 **下载页（免 GitHub 账号）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.5

- **0.10.5 工坊**：遗器槽位显示**遗器图标**（196 件）＋套装名补齐（补 134「贪噬禁果的异端」、330「亚空异容所」）；新增 **星魂名字+图标**（654 条，卡面显示如「用鼓点，让群星律动」+ emblem）。
- **图标需放数据根**：`srtools-assets/relics/<relicId>.png`、`srtools-assets/eidolons/<rankId>.png`（已放好；1514/1515 等 7 个新角色星魂图暂缺，回退占位）。
- **一键包（推荐，rev9，125.4 MiB）**：`StarNest-0.10.5-oneclick-win-x64.zip`　·　**可玩包**：`StarNest-0.10.5-win-x64.zip`　·　**源码**：`StarNest-0.10.5-source.zip`　·　**检查更新**：`StarNest-CheckUpdate.zip`
- 0.10.4 光锥名字/图标、0.10.3 进战黑屏词缀过滤、0.10.2 六项照旧。

## 星巢 StarNest 0.10.4（工坊：光锥名字 + 图标）· 历史

👉 **下载页（免 GitHub 账号）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.4

- **0.10.4 工坊修复**：光锥名字字典 95 → **174 条**（之前 79 个显示成「光锥 24006」这种编号；另修正 20013、23050…23052 等 8 条错位/占位）；新增 `GET /sr-tools/lightcone-icon/{id}`，选择光锥列表（44px）与光锥卡（72px）都显示图标。
- **光锥图标需放数据根**：`srtools-assets/lightcones/<id>.png`（172 张已放好；23066/23067 暂无图，只显示名字）。不入发布包。
- **一键包（推荐，rev8，125.4 MiB）**：`StarNest-0.10.4-oneclick-win-x64.zip`　·　**可玩包**：`StarNest-0.10.4-win-x64.zip`　·　**源码**：`StarNest-0.10.4-source.zip`　·　**检查更新**：`StarNest-CheckUpdate.zip`
- 0.10.3 的 4xxx 词缀过滤（进战黑屏）、0.10.2 的 GF47 六项修复照旧。

## 星巢 StarNest 0.10.3（GF47 热修：进战黑屏）· 历史

👉 **下载页（免 GitHub 账号）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.3

- **0.10.3 热修**：0.10.2 进货币战争战斗**黑屏**（客户端 `Can't Find Ability Config StageAbility_GridFight_MonsterTag_4001`）→ 4.7.55 客户端 Ability 表没有 MonsterTag_4001–4009；服务端不再发送绑定这些 Ability 的 35304001–35304013 词缀 buff（3008 免死金牌、4002 正当防卫 等）。词缀仍在词条列表，仅这组词缀的战内 buff 暂缺。旧局带 3008 的也生效。
- **一键包（推荐，rev7，125.4 MiB）**：`StarNest-0.10.3-oneclick-win-x64.zip`　·　**可玩包**：`StarNest-0.10.3-win-x64.zip`　·　**源码**：`StarNest-0.10.3-source.zip`　·　**检查更新**：`StarNest-CheckUpdate.zip`
- ⚠️ 黑屏修复是离线+回包级验证（804/804），**未在 4.7.55 实机确认**；请实测反馈。
- 已知：0.10.2 的六项仍在「实机逐项待验」状态；DesignData 4.7.55 修复包在 v0.10.1 Release 附件。

## 星巢 StarNest 0.10.2（GF47 六项修复）· 历史

👉 **下载页（免 GitHub 账号）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.2

- **一键包（推荐，125.4 MiB）**：`StarNest-0.10.2-oneclick-win-x64.zip`（rev 6）→ 解压到任意目录 → 双击 `开始游戏.cmd`
- **可玩包**：`StarNest-0.10.2-win-x64.zip`（16.5 MB）→ 解压到新目录　·　**对应源码**：`StarNest-0.10.2-source.zip`　·　**检查更新**：`StarNest-CheckUpdate.zip`
- **本版内容**：货币战争 4.7.55 S2 六项实测问题收尾 —— **GF-01** 开拓者（身份/性别/试用/重复槽位）、**GF-02** 主角光环（新局 1-9 首次、2-1 二次、刷新不限次＝免费剩余+金币/2、选后角色同步、刷新视界强度）、**GF-03** 前台熄火（3001/3002 进最终 BuffList）、**GF-04** 爆晶矿（进战预置掉落＋按有效击杀发放＋去重幂等）、**GF-05** 生命之环（实例归属保留；服务端不加属性）、**GF-06** 千冶·刃 150702（技能/发包/系数）。详见 Release 说明。
- ⚠️ 六项均过离线回归与回包级校验（803/803），**尚未在 4.7.55 实机逐项复验**；实际数值/画面请实测反馈。
- 旧版 **0.10.1**（含 rev5 启动修复、DesignData 4.7.55 修复包）仍可回退：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.1

## 星巢 StarNest 0.10.1（M7.5）· 历史

### 12 月 22 日更新 · 0.10.1 一键包 rev5

- **已下载 12 月 21 日的 0.10.1 一键包，双击没反应或闪退**，请下载 [启动修复补丁（约 11 KB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.10.1/StarNest-0.10.1-rev5-fix.zip)。先正常停服并退出启动器，把补丁里的 7 个文件解压覆盖到原来有 `开始游戏.cmd` 和 `Resource.bin` 的那一层，再双击 `开始游戏.cmd`。不要在压缩包或单独的补丁目录里运行。
- **首次安装或从 0.10.0 升级**，请用 [rev5 完整一键包（125.4 MiB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.10.1/StarNest-0.10.1-oneclick-rev5-win-x64.zip)。升级请先正常停服，备份并保留 `Data`，再覆盖到原目录。仅当缓存匹配已知 0.10.0 版本时，才会备份旧缓存并替换。未知缓存不会覆盖。
- **请勿删除 Data**。若仍报错，请反馈窗口中第一条错误，并遮住账号和个人路径。旧附件保留用于比对，请选文件名带 `rev5` 的版本。

本次修复 Windows PowerShell 5.1 解析启动和检查更新脚本失败、覆盖升级沿用旧资源缓存的问题。启动器及服务端二进制未变。已用隔离练习档测试首次初始化和覆盖升级，未实测游戏登录。

### ⚠️ 加载卡 0% / 弹出只有 ✓ 的空白确认框 → DesignData 配置表修复包

- **现象**：StarNest 服务端/登录都正常（日志有 `Combo login validated`），客户端却卡在加载 0%，弹出一个只有 ✓ 的空白确认框，点完游戏重启。
- **原因**：客户端 `Player.log` 报 `[DesignData] failed to load text file BakedConfig/ExcelOutput/Textmap_cn.binary_header.bytes` → 这份 4.7.55 客户端的 **DesignData 配置表不完整/版本不对**，不是登录或服务端问题。
- **下载**：[StarNest-DesignData-4.7.55.zip（约 81.4 MB）](https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/download/v0.10.1/StarNest-DesignData-4.7.55.zip)　sha256 `6A914D0490D4FE0CED478483118397E0784A21B09EE1AC3AE8155CEB20F66B9A`
- **用法**：**关闭游戏** → 解压覆盖到你的 4.7.55 客户端根目录（即 `StarRail_4.7.55\`，里面应有 `StarRail_Data\`）→ 覆盖前先备份原目录 → 重新从 StarNest 启动。
- 它同时覆盖 `StarRail_Data\Persistent\DesignData\Windows\` 与 `StarRail_Data\StreamingAssets\DesignData\Windows\` 两处（包内 `DesignData-README.txt` 有说明）。解压后应为 Persistent 9 个文件（约 208 MB）、StreamingAssets 46 个文件（约 3.9 MB）。
- 来源：qiming 的 4.7.55 客户端（pkg_version SHA-256 `1641014BC888B6C2AEF812B1C859892A761DD24FCB7E2203192F075018C9025A`）；zip 内 57 个文件逐项 sha256 与其 manifest 一致。

👉 **下载页（免 GitHub 账号）**：https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.1

- **本版重点**：词缀按 4.7.51 配置表权威生效（`RuleParamList` + `GridFightAffixEffects`）；梦境交织「连接」修复（字段 10 / `SetMemberLinkByRoleIds` + `RoleIdList`）；靴履收藏家 110202、佩佩人口、聚光灯、执行闸；**星巢工坊**换原版属性/命途图标、修好词条属性名、遗器可自填数值；M7.5 D1–D4。
- **一键包（推荐）**：`StarNest-0.10.1-oneclick-rev5-win-x64.zip`（125.4 MiB）→ 解压到任意目录 → 双击 `开始游戏.cmd`。
- 旧版 `0.10.0` 仍在 → https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.0 （回退前请先备份 Data，并恢复旧版的资源缓存）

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

> 请选择 rev5。已安装 0.10.1 一键包的用户只需覆盖上方修复补丁。

**下载 `StarNest-0.10.1-oneclick-rev5-win-x64.zip`（125.4 MiB）→ 解压到任意目录 → 双击 `开始游戏.cmd` → 第一次在弹窗里选一次你开星铁用的 exe → 玩。**

内置便携 .NET 运行库 + Resource.bin + **CyreneLauncher（游戏入口）** + **120 帧解锁** + 一键脚本：不用装 .NET、不用自己 init、不用另外下启动器。首次按提示在 CyreneLauncher 里选「自定义网址 → http://127.0.0.1:21011」；之后每次双击 `开始游戏.cmd`；双击 `检查更新.cmd` 查更新。  
（需要你自己的星铁客户端；本包不含游戏本体。详见包内 `说明.txt`。）

## 下载最新版 v0.10.1

👉 https://github.com/lengjjnb/laozhen-miaomiaowu-updates/releases/tag/v0.10.1

| 附件 | 用途 |
| --- | --- |
| `StarNest-0.10.1-win-x64.zip` | 可玩包（16.5MB）→ 解压到新目录（如 `D:\StarNest-0.10.1\`） |
| `StarNest-0.10.1-oneclick-rev5-win-x64.zip` | 一键包（125.4 MiB，推荐）→ 解压后双击 `开始游戏.cmd` |
| `StarNest-0.10.1-source.zip` | 对应源码（AGPL-3.0；含 LICENSE / MODIFICATIONS / docs/ONBOARDING.md） |
| `StarNest-CheckUpdate-rev5.zip` | 检查更新小工具：解压后把它放到可玩包目录（与 `manifest.json` 同级）双击 `StarNest-CheckUpdate.cmd` |

## 第一次玩（简版）

1. 下载 `StarNest-0.10.1-win-x64.zip` 解压到新目录；需要 Windows x64 + [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0) + 自己的星铁客户端。
2. 自备兼容的 `Resource.bin`（本仓库/Release 不含游戏资源；找发给你的人要配套一份）。
3. 解压 `StarNest-0.10.1-source.zip`，看 `docs/ONBOARDING.md`：在可玩包目录运行 `StarNest.Tools.exe init D:\StarNestData <Resource.bin>` → `config-launcher ...` → `launcher\StarNest.Launcher.exe`。

## 检查更新

- 把 `StarNest-CheckUpdate-rev5.zip` 解压到可玩包目录（与 `manifest.json` 同级），双击 `StarNest-CheckUpdate.cmd`：读取本仓 `latest.json` → `已是最新：0.10.1` 或 `发现新版本`（说明、下载页、sha256）。
- 也可命令行：`powershell -NoProfile -ExecutionPolicy Bypass -File .\StarNest-CheckUpdate.ps1`（`-Json` 机器可读）。
- 有 GitHub 账号的同学也可以在私有主仓点 **Watch → Custom → Releases only**；没账号就靠 Check-Update 脚本。
- 脚本只读本仓 `latest.json`，不上传、不自动下载执行。

## `latest.json`

`version / tag / publishedAt / notes / downloadUrl / assetName / assetUrl / sha256 / sizeBytes / sourceUrl / checkUpdateUrl / oneClick*`。  
由主仓 `scripts/Publish-Release.ps1` 生成；发新版时：在本仓发 Release（上传 win-x64.zip、source.zip、CheckUpdate.zip、oneclick.zip）→ 更新本文件 downloadUrl/assetUrl/oneClick* 到本仓 Release → push。

## 隐私

没有用户数据、没有遥测；只有版本号与发布说明。
