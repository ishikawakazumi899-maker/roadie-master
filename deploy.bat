@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo.
echo 🚴 Roadie Master 部署脚本
echo ============================
echo.

:: 检查 git 是否安装
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ 错误: 未检测到 Git，请先安装 Git
    echo    下载地址: https://git-scm.com/downloads
    pause
    exit /b 1
)

:: 获取用户名
set /p USERNAME="请输入你的 GitHub 用户名: "
if "%USERNAME%"=="" (
    echo ❌ 用户名不能为空
    pause
    exit /b 1
)

:: 获取仓库名
set /p REPO_NAME="仓库名称 (默认 roadie-master): "
if "%REPO_NAME%"=="" set REPO_NAME=roadie-master

:: 获取提交信息
set /p COMMIT_MSG="提交信息 (默认 Initial commit): "
if "%COMMIT_MSG%"=="" set COMMIT_MSG=Initial commit

echo.
echo 📦 部署信息:
echo    用户名: %USERNAME%
echo    仓库: %REPO_NAME%
echo    提交: %COMMIT_MSG%
echo.

:: 确认部署
set /p CONFIRM="确认部署? (y/n): "
if /i not "%CONFIRM%"=="y" (
    echo 已取消部署
    pause
    exit /b 0
)

echo.
echo 🚀 开始部署...
echo.

:: 初始化 git
if not exist ".git" (
    echo 📝 初始化 Git 仓库...
    git init
)

:: 设置默认分支为 main
git branch -M main

:: 添加所有文件
echo 📁 添加文件...
git add .

:: 提交
echo 💾 提交更改...
git commit -m "%COMMIT_MSG%"

:: 设置远程仓库
echo 🔗 设置远程仓库...
git remote remove origin 2>nul
git remote add origin https://github.com/%USERNAME%/%REPO_NAME%.git

:: 推送
echo ⬆️ 推送到 GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ✅ 部署成功！
    echo.
    echo 📍 下一步操作：
    echo    1. 打开 https://github.com/%USERNAME%/%REPO_NAME%/settings/pages
    echo    2. Source 选择 'Deploy from a branch'
    echo    3. Branch 选择 'main'，目录选择 '/'
    echo    4. 点击 Save
    echo.
    echo    等待 1-2 分钟后访问：
    echo    https://%USERNAME%.github.io/%REPO_NAME%/
    echo.
    echo ⚠️ 别忘了在高德控制台配置 Referer 白名单：
    echo    *.github.io/*
) else (
    echo.
    echo ❌ 推送失败，请检查：
    echo    1. 仓库是否已创建: https://github.com/new
    echo    2. GitHub 登录状态是否正常
    echo    3. 是否有仓库写入权限
)

echo.
pause
