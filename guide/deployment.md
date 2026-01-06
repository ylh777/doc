# 部署指南

将 Docsify 文档站点部署到各种平台的方法。

## GitHub Pages

GitHub Pages 是最常用的免费托管平台。

### 方法一：使用 gh-pages 分支

1. 创建 `gh-pages` 分支：

```bash
git checkout -b gh-pages
git push origin gh-pages
```

2. 在 GitHub 仓库设置中：
   - 进入 Settings → Pages
   - Source 选择 `gh-pages` 分支
   - 点击 Save

3. 访问地址：`https://<username>.github.io/<repository>/`

### 方法二：使用 docs 文件夹

1. 将文档文件放在 `docs` 文件夹中
2. 在 GitHub 仓库设置中：
   - 进入 Settings → Pages
   - Source 选择 `main` 分支的 `/docs` 文件夹
   - 点击 Save

### 方法三：使用 GitHub Actions（推荐）

创建 `.github/workflows/deploy.yml`：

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
          publish_dir: ./docs
```

## Vercel

Vercel 提供免费的静态网站托管服务。

### 使用 Vercel CLI

1. 安装 Vercel CLI：

```bash
npm install -g vercel
```

2. 部署：

```bash
cd docsify-docs
vercel
```

### 使用 Vercel Dashboard

1. 访问 [Vercel](https://vercel.com/)
2. 导入 GitHub 仓库
3. 设置构建配置：
   - Framework Preset: Other
   - Output Directory: 留空（或填写文档目录）
4. 点击 Deploy

## Netlify

Netlify 也是优秀的静态网站托管平台。

### 使用 Netlify CLI

1. 安装 Netlify CLI：

```bash
npm install -g netlify-cli
```

2. 部署：

```bash
cd docsify-docs
netlify deploy --prod
```

### 使用 Netlify Dashboard

1. 访问 [Netlify](https://www.netlify.com/)
2. 拖拽文档文件夹到部署区域
3. 或连接 GitHub 仓库自动部署

## 自定义服务器

### Nginx 配置示例

```nginx
server {
    listen 80;
    server_name docs.example.com;
    root /var/www/docsify-docs;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }
}
```

### Apache 配置示例

创建 `.htaccess` 文件：

```apache
RewriteEngine On
RewriteBase /
RewriteRule ^index\.html$ - [L]
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . /index.html [L]
```

## 使用 CDN

如果使用 CDN，确保：

1. 所有资源使用相对路径或 CDN 链接
2. 配置正确的 MIME 类型
3. 启用 Gzip 压缩
4. 设置缓存策略

## 注意事项

- 确保所有资源路径正确
- 如果使用相对路径，注意部署后的路径结构
- 检查浏览器控制台是否有错误
- 测试搜索功能是否正常工作
- 确保移动端显示正常

## 自定义域名

### GitHub Pages

1. 在仓库根目录创建 `CNAME` 文件，内容为域名：

```
docs.example.com
```

2. 在域名 DNS 设置中添加 CNAME 记录：
   - 类型：CNAME
   - 主机：docs
   - 值：`<username>.github.io`

### Vercel/Netlify

在平台设置中添加自定义域名，然后按照提示配置 DNS 记录。
