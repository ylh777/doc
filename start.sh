#!/bin/bash

# Docsify 启动脚本

echo "🚀 启动 Docsify 文档站点..."

# 检查是否安装了 docsify-cli
if command -v docsify &> /dev/null; then
    echo "✅ 使用 docsify-cli 启动..."
    docsify serve . -p 3000 --open
elif command -v python3 &> /dev/null; then
    echo "✅ 使用 Python3 启动..."
    python3 -m http.server 3000
elif command -v python &> /dev/null; then
    echo "✅ 使用 Python 启动..."
    python -m SimpleHTTPServer 3000
elif command -v npx &> /dev/null; then
    echo "✅ 使用 npx http-server 启动..."
    npx http-server -p 3000
else
    echo "❌ 未找到可用的 HTTP 服务器"
    echo "请安装以下任一工具："
    echo "  - docsify-cli: npm install -g docsify-cli"
    echo "  - Python 3"
    echo "  - Node.js (用于 npx)"
    exit 1
fi
