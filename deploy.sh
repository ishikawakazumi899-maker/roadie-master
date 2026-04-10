#!/bin/bash

# ============================================
# Roadie Master 一键部署脚本
# 使用方法: chmod +x deploy.sh && ./deploy.sh
# ============================================

echo "🚴 Roadie Master 部署脚本"
echo "============================"
echo ""

# 检查 git 是否安装
if ! command -v git &> /dev/null; then
    echo "❌ 错误: 未检测到 Git，请先安装 Git"
    echo "   下载地址: https://git-scm.com/downloads"
    exit 1
fi

# 获取用户名
read -p "请输入你的 GitHub 用户名: " USERNAME

# 获取仓库名（默认 roadie-master）
read -p "仓库名称 (默认 roadie-master): " REPO_NAME
REPO_NAME=${REPO_NAME:-roadie-master}

# 获取提交信息
read -p "提交信息 (默认 Initial commit): " COMMIT_MSG
COMMIT_MSG=${COMMIT_MSG:-Initial commit}

echo ""
echo "📦 部署信息:"
echo "   用户名: $USERNAME"
echo "   仓库: $REPO_NAME"
echo "   提交: $COMMIT_MSG"
echo ""

# 确认部署
read -p "确认部署? (y/n): " CONFIRM
if [ "$CONFIRM" != "y" ]; then
    echo "已取消部署"
    exit 0
fi

echo ""
echo "🚀 开始部署..."
echo ""

# 初始化 git
if [ ! -d ".git" ]; then
    echo "📝 初始化 Git 仓库..."
    git init
fi

# 设置默认分支为 main
git branch -M main

# 添加所有文件
echo "📁 添加文件..."
git add .

# 提交
echo "💾 提交更改..."
git commit -m "$COMMIT_MSG"

# 设置远程仓库
echo "🔗 设置远程仓库..."
git remote remove origin 2>/dev/null
git remote add origin https://github.com/$USERNAME/$REPO_NAME.git

# 推送
echo "⬆️ 推送到 GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 部署成功！"
    echo ""
    echo "📍 下一步操作："
    echo "   1. 打开 https://github.com/$USERNAME/$REPO_NAME/settings/pages"
    echo "   2. Source 选择 'Deploy from a branch'"
    echo "   3. Branch 选择 'main'，目录选择 '/'"
    echo "   4. 点击 Save"
    echo ""
    echo "   等待 1-2 分钟后访问："
    echo "   https://$USERNAME.github.io/$REPO_NAME/"
    echo ""
    echo "⚠️ 别忘了在高德控制台配置 Referer 白名单："
    echo "   *.github.io/*"
else
    echo ""
    echo "❌ 推送失败，请检查："
    echo "   1. 仓库是否已创建: https://github.com/new"
    echo "   2. GitHub 登录状态是否正常"
    echo "   3. 是否有仓库写入权限"
fi
