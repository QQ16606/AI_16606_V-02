@echo off
chcp 65001 >nul
setlocal EnableExtensions
REM ==========================================================================
REM  Flawless Screen Capture-Al_16606 v5.0.0
REM  一键提交/推送源码、打 tag，并用 gh 创建 GitHub Release 上传附件。
REM
REM  用法：
REM    1) 在 GitHub 网页先新建空仓库（建议名 Flawless-Screen-Capture-Al_16606）
REM    2) 确认 releases\ 下已有主程序、FFmpeg 9.1、对应源码包与 SHA256SUMS.txt
REM    3) 双击本脚本，按提示输入仓库地址 https://github.com/用户名/仓库名.git
REM  依赖：git、gh（推荐）。未安装 gh 时脚本会给出网页上传清单。
REM ==========================================================================

cd /d "%~dp0"
set "VERSION=v5.0.0"
set "APP=Flawless-Screen-Capture-Al_16606.exe"
set "TITLE=Flawless Screen Capture-Al_16606 v5.0.0"

echo.
echo ============================================================
echo  Flawless Screen Capture-Al_16606 %VERSION% GitHub 发布
echo ============================================================

where git >nul 2>nul
if errorlevel 1 (
  echo [错误] 未找到 git，请先安装 Git for Windows 并重新打开终端。
  pause
  exit /b 1
)

for %%F in ("releases\%APP%" "releases\ffmpeg-9.1-source.tar.xz" "releases\SHA256SUMS.txt" "releases\RELEASE_NOTES.md") do (
  if not exist "%%~F" (
    echo [错误] 缺少 Release 必须文件：%%~F
    pause
    exit /b 1
  )
)

set "REPO_URL="
set /p "REPO_URL=请输入 GitHub 仓库地址（https://github.com/用户名/仓库名.git）: "
if not defined REPO_URL (
  echo 未输入地址，退出。
  pause
  exit /b 1
)

set "DIRTY="
for /f "delims=" %%i in ('git status --porcelain') do set "DIRTY=1"
if defined DIRTY (
  echo.
  echo [1/5] 检测到未提交修改，提交到本地 main...
  git add -A
  if errorlevel 1 goto :commit_failed
  git commit -m "Release Flawless Screen Capture-Al_16606 v5.0.0"
  if errorlevel 1 goto :commit_failed
) else (
  echo.
  echo [1/5] 工作区干净，使用现有提交。
)

echo [2/5] 关联远程仓库...
git branch -M main
if errorlevel 1 goto :git_failed
git remote remove origin >nul 2>nul
git remote add origin "%REPO_URL%"
if errorlevel 1 goto :git_failed

echo [3/5] 推送源码到 main 分支...
git push -u origin main
if errorlevel 1 goto :git_failed

echo [4/5] 打 annotated tag 并推送...
git tag -f -a "%VERSION%" -m "Flawless Screen Capture-Al_16606 v5.0.0"
if errorlevel 1 goto :git_failed
git push -f origin "%VERSION%"
if errorlevel 1 goto :git_failed

where gh >nul 2>nul
if errorlevel 1 goto :manual

echo [5/5] 用 gh 创建 Release 并上传二进制、对应源码和校验清单...
gh release create "%VERSION%" ^
  "releases\Flawless-Screen-Capture-Al_16606.exe#Windows x64 portable application" ^
  "releases\ffmpeg-9.1.exe#FFmpeg 9.1 essentials - optional standalone binary" ^
  "releases\ffmpeg-9.1-source.tar.xz#FFmpeg 9.1 corresponding source and build info - GPLv3 required" ^
  "releases\SHA256SUMS.txt#SHA-256 checksums" ^
  --title "%TITLE%" ^
  --notes-file "releases\RELEASE_NOTES.md"
if errorlevel 1 (
  echo.
  echo [错误] gh release create 失败。若 tag 的 Release 已存在，请到网页手动补附件。
  pause
  exit /b 1
)

echo.
echo 发布完成：%REPO_URL%
echo 请打开 GitHub Releases 核对附件列表必须同时包含 EXE 与 ffmpeg-9.1-source.tar.xz。
pause
exit /b 0

:commit_failed
echo.
echo [错误] 提交失败。请先设置 Git 用户身份：
echo   git config --global user.name "你的名字"
echo   git config --global user.email "你的邮箱"
echo 然后重新运行本脚本。
pause
exit /b 1

:git_failed
echo.
echo [错误] Git 操作失败，请检查仓库地址、网络与推送权限。
pause
exit /b 1

:manual
echo.
echo [提示] 未检测到 GitHub CLI（gh）。源码/tag 已推送，请到仓库网页 Releases -> Draft a new release：
echo   Tag: %VERSION%
echo   Title: %TITLE%
echo   正文：粘贴 releases\RELEASE_NOTES.md 的内容
echo   Attach assets（拖入 releases\ 下这些文件）：
echo     [必须] %APP%
echo     [必须] ffmpeg-9.1-source.tar.xz  ^(GPLv3 对应源码，内含 GYAN_BUILD_INFO^)
echo     [必须] SHA256SUMS.txt
echo     [可选] ffmpeg-9.1.exe          ^(独立调用 FFmpeg 9.1^)
echo   发布后核对附件列表同时包含 EXE 与 ffmpeg-9.1-source.tar.xz。
pause
exit /b 0
