# GitHub Pages 部署指南

本指南将帮助你将 Docsify 文档站点部署到 GitHub Pages。

## 方法一：使用 gh-pages 分支（推荐）

### 1. 创建 GitHub 仓库

1. 访问 https://github.com/new
2. 填写仓库名称（例如：`ai-learning-docs`）
3. 选择 Public（公开仓库才能免费使用 GitHub Pages）
4. **不要**勾选 "Initialize this repository with a README"
5. 点击 "Create repository"

### 2. 添加远程仓库并推送

```bash
# 添加远程仓库（替换 YOUR_USERNAME 和 REPO_NAME）
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# 重命名主分支为 main（如果还没有）
git branch -M main

# 推送代码
git push -u origin main
```

### 3. 创建 gh-pages 分支

```bash
# 创建并切换到 gh-pages 分支
git checkout -b gh-pages

# 推送 gh-pages 分支
git push -u origin gh-pages
```

### 4. 配置 GitHub Pages

1. 访问你的 GitHub 仓库
2. 点击 Settings（设置）
3. 在左侧菜单中找到 Pages
4. 在 Source 部分：
   - 选择 Branch: `gh-pages`
   - 选择 Folder: `/ (root)`
5. 点击 Save（保存）

### 5. 访问你的站点

几分钟后，你的站点将在以下地址可用：
- `https://YOUR_USERNAME.github.io/REPO_NAME/`

## 方法二：使用 docs 文件夹

如果你希望将文档放在仓库的 `docs` 文件夹中：

### 1. 创建 docs 文件夹并移动文件

```bash
# 创建 docs 文件夹
mkdir docs

# 移动所有文件到 docs 文件夹（除了 .git）
mv index.html _sidebar.md _coverpage.md README.md docs/
mv ai-learning guide api docs/
mv *.md docs/ 2>/dev/null || true

# 提交更改
git add .
git commit -m "Move files to docs folder"
git push origin main
```

### 2. 配置 GitHub Pages

1. 访问仓库 Settings → Pages
2. Source 选择：`main` 分支的 `/docs` 文件夹
3. 点击 Save

## 方法三：使用 GitHub Actions 自动部署

### 1. 创建 GitHub Actions 工作流

创建 `.github/workflows/deploy.yml` 文件：

```yaml
name: Deploy Docs

on:
  push:
    branches:
      - main

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Deploy to GitHub Pages
        uses: peaceiris/actions-gh-pages@v3
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: .
```

### 2. 提交并推送

```bash
git add .github/workflows/deploy.yml
git commit -m "Add GitHub Actions deployment"
git push origin main
```

GitHub Actions 会自动将你的文档部署到 GitHub Pages。

## 更新文档

每次更新文档后：

```bash
# 修改文件后
git add .
git commit -m "Update documentation"
git push origin main

# 如果使用方法一（gh-pages 分支）
git checkout gh-pages
git merge main
git push origin gh-pages
```

## 自定义域名（可选）

### 1. 添加 CNAME 文件

在仓库根目录创建 `CNAME` 文件：

```
docs.example.com
```

### 2. 配置 DNS

在你的域名 DNS 设置中添加 CNAME 记录：
- 类型：CNAME
- 主机：docs（或你想要的子域名）
- 值：`YOUR_USERNAME.github.io`

### 3. 在 GitHub 中配置

1. 访问仓库 Settings → Pages
2. 在 Custom domain 中输入你的域名
3. 勾选 "Enforce HTTPS"

## 常见问题

### 1. 页面显示 404

- 确保 `index.html` 在根目录或 `docs` 文件夹
- 检查 GitHub Pages 设置中的 Source 配置
- 等待几分钟让 GitHub 处理

### 2. 样式或脚本不加载

- 检查文件路径是否正确
- 确保使用相对路径或 CDN 链接
- 检查浏览器控制台的错误信息

### 3. 搜索功能不工作

- 确保已引入搜索插件脚本
- 检查 `index.html` 中的配置

## 快速部署命令总结

```bash
# 初始化（如果还没有）
git init
git add .
git commit -m "Initial commit"

# 添加远程仓库
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
git branch -M main
git push -u origin main

# 创建 gh-pages 分支
git checkout -b gh-pages
git push -u origin gh-pages

# 返回 main 分支继续开发
git checkout main
```

## 参考资源

- [GitHub Pages 文档](https://docs.github.com/en/pages)
- [Docsify 部署指南](https://docsify.js.org/#/deploy)
- [GitHub Actions 文档](https://docs.github.com/en/actions)

---

**部署完成后，你的文档站点就可以通过 GitHub Pages 访问了！** 🎉
