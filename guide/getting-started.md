# 快速开始

本指南将帮助你在 5 分钟内搭建一个 Docsify 文档站点。

## 方式一：使用 Docsify CLI（推荐）

### 1. 安装 Docsify CLI

```bash
npm install -g docsify-cli
```

### 2. 初始化项目

```bash
docsify init ./docs
```

这会在当前目录创建一个 `docs` 文件夹，包含以下文件：
- `index.html` - 入口文件
- `README.md` - 首页文档

### 3. 启动本地服务器

```bash
cd docs
docsify serve
```

访问 `http://localhost:3000` 即可查看文档。

## 方式二：手动创建

### 1. 创建项目目录

```bash
mkdir docsify-docs
cd docsify-docs
```

### 2. 创建 index.html

创建 `index.html` 文件，内容如下：

```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>我的文档</title>
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/vue.css">
</head>
<body>
  <div id="app">加载中...</div>
  <script>
    window.$docsify = {
      name: '我的文档',
      repo: ''
    }
  </script>
  <script src="//cdn.jsdelivr.net/npm/docsify@4"></script>
</body>
</html>
```

### 3. 创建 README.md

创建 `README.md` 文件，编写你的文档内容：

```markdown
# 我的文档

欢迎来到我的文档站点！
```

### 4. 启动本地服务器

使用任意 HTTP 服务器启动：

```bash
# Python 3
python3 -m http.server 3000

# Node.js
npx http-server -p 3000

# PHP
php -S localhost:3000
```

## 下一步

- 查看[配置说明](configuration.md)了解如何自定义你的文档站点
- 查看[插件使用](plugins.md)添加更多功能
- 查看[部署指南](deployment.md)将文档部署到线上
