@echo off
chcp 65001 >nul
setlocal
set "SCRIPT=%~dp0StarNest-CheckUpdate.ps1"
if not exist "%SCRIPT%" (
  echo [StarNest] 未找到 StarNest-CheckUpdate.ps1（应与本 cmd 放在一起）
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" %*
set "RC=%ERRORLEVEL%"
echo.
if not "%RC%"=="0" (
  echo [StarNest] 检查失败或未找到本地 manifest.json（可把本 cmd 放到解压目录，与 manifest.json 同级）
)
pause
exit /b %RC%
