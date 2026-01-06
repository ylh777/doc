#!/bin/bash

# GitHub 部署脚本

echo "🚀 准备部署到 GitHub Pages..."
echo ""

# 检查是否已配置远程仓库
if ! git remote | grep -q origin; then
    echo "❌ 未找到远程仓库配置"
    echo ""
    echo "请先执行以下命令添加远程仓库："
    echo "  git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git"
    echo ""
    echo "然后重新运行此脚本"
    exit 1
fi

# 显示当前远程仓库
echo "📦 当前远程仓库："
git remote -v
echo ""

# 确认是否继续
read -p "是否继续推送到 GitHub? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "已取消"
    exit 1
fi

# 推送代码
echo ""
echo "📤 推送代码到 GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 代码已成功推送到 GitHub！"
    echo ""
    echo "📝 下一步："
    echo "1. 访问你的 GitHub 仓库"
    echo "2. 进入 Settings → Pages"
    echo "3. Source 选择 'GitHub Actions' 或 'main' 分支"
    echo "4. 等待几分钟后访问你的站点"
    echo ""
    echo "💡 如果使用 GitHub Actions，推送后会自动部署"
    echo "💡 详细说明请查看 DEPLOY.md"
else
    echo ""
    echo "❌ 推送失败，请检查网络连接和权限"
    exit 1
fi
