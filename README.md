# 牢真的妙妙屋 · 更新源（StarNest updates feed）

> 公开小仓库：**只有** `latest.json`（版本/说明/下载页/sha256）+ 检查更新脚本 + 本说明。  
> 源码与可玩包在私有仓库 `lengjjnb/laozhen-miaomiaowu`（需 collaborator 权限）。

## 给同学

- 懒人法：关注 `https://github.com/lengjjnb/laozhen-miaomiaowu` → **Watch → Custom → Releases only**，发新版会通知你。
- 或**双击检查**：
  1. 下载本仓库的 `StarNest-CheckUpdate.cmd` 和 `StarNest-CheckUpdate.ps1`（两个放一起）。
  2. 把它们放进你解压的星巢目录（与 `manifest.json` 同级，例如 `StarNest-0.10.0\`）。
  3. 双击 `StarNest-CheckUpdate.cmd`：
     - `已是最新：0.10.0` → 不用动；
     - `发现新版本：0.10.1` → 看说明、打开下载页面、核对 `SHA-256`，解压到**新目录**（旧目录保留可回退）。
- 也可命令行：`powershell -NoProfile -ExecutionPolicy Bypass -File .\StarNest-CheckUpdate.ps1`（`-Json` 输出机器可读；`-ManifestPath <路径>` 指定本地 manifest）。
- 脚本只读取本仓库的 `latest.json`，**不会上传任何东西、不会自动下载或执行**。

## `latest.json`

见文件本身：`version`、`tag`、`publishedAt`、`notes`、`downloadUrl`、`assetName`、`assetUrl`、`sha256`、`sizeBytes`。  
由主仓库的 `scripts/Publish-Release.ps1` 生成；发新版时更新此文件即可。

## 隐私

没有用户数据、没有遥测；只有版本号与发布说明。
