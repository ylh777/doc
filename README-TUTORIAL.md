# Docsify 完整教程

## 📚 目录

1. [什么是 Docsify](#什么是-docsify)
2. [快速开始](#快速开始)
3. [项目结构](#项目结构)
4. [配置说明](#配置说明)
5. [常用功能](#常用功能)
6. [插件使用](#插件使用)
7. [部署指南](#部署指南)
8. [最佳实践](#最佳实践)

## 什么是 Docsify

Docsify 是一个动态生成文档网站的工具。它不需要构建过程，只需要一个 `index.html` 文件和一些 Markdown 文件即可。

### 核心优势

- ✅ **无需构建** - 不需要编译，写完 Markdown 直接就是网站
- ✅ **轻量级** - 压缩后只有 21KB
- ✅ **易于使用** - 只需要一个 `index.html` 文件
- ✅ **丰富的插件** - 搜索、代码高亮、分页等
- ✅ **响应式设计** - 完美支持移动端

## 快速开始

### 方式一：使用 Docsify CLI（推荐）

```bash
# 1. 安装 Docsify CLI
npm install -g docsify-cli

# 2. 初始化项目
docsify init ./docs

# 3. 启动本地服务器
cd docs
docsify serve
```

访问 `http://localhost:3000` 即可查看文档。

### 方式二：手动创建

1. 创建 `index.html` 文件
2. 创建 `README.md` 文件
3. 使用 HTTP 服务器启动

详细步骤请查看 `guide/getting-started.md`。

## 项目结构

```
docsify-docs/
├── index.html          # 入口文件，包含配置
├── README.md           # 首页文档
├── _sidebar.md         # 侧边栏导航配置
├── _coverpage.md       # 封面页
├── 404.md              # 404 错误页面（可选）
├── guide/              # 指南文档目录
│   ├── README.md
│   ├── getting-started.md
│   ├── configuration.md
│   ├── plugins.md
│   └── deployment.md
├── api/                # API 文档目录
│   └── README.md
├── faq.md              # 常见问题
└── package.json        # Node.js 配置（可选）
```

## 配置说明

### 基础配置

在 `index.html` 中通过 `window.$docsify` 对象进行配置：

```javascript
window.$docsify = {
  name: '我的文档站点',           // 站点名称
  repo: 'https://github.com/...', // GitHub 仓库地址
  loadSidebar: true,              // 启用侧边栏
  coverpage: true,                // 启用封面页
  subMaxLevel: 2,                 // 侧边栏目录层级
  auto2top: true,                 // 切换页面自动滚动到顶部
  search: {                       // 搜索配置
    maxAge: 86400000,
    paths: 'auto',
    placeholder: '搜索文档',
    depth: 6
  }
}
```

### 侧边栏配置

创建 `_sidebar.md` 文件：

```markdown
* [首页](/)
* [指南](guide/README.md)
  * [快速开始](guide/getting-started.md)
  * [配置说明](guide/configuration.md)
* [API](api/README.md)
```

### 封面页配置

创建 `_coverpage.md` 文件：

```markdown
# 我的文档站点

> 一个神奇的文档站点生成器

[GitHub](https://github.com/...)
[开始使用](guide/getting-started.md)
```

详细配置请查看 `guide/configuration.md`。

## 常用功能

### 1. 代码高亮

使用三个反引号包裹代码：

````markdown
```java
public class Hello {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```
````

### 2. 表格

```markdown
| 列1 | 列2 | 列3 |
|-----|-----|-----|
| 数据1 | 数据2 | 数据3 |
```

### 3. 链接

```markdown
[链接文本](https://example.com)
```

### 4. 图片

```markdown
![图片描述](image.png)
```

### 5. 提示框

```markdown
> [!NOTE]
> 这是一个提示

> [!WARNING]
> 这是一个警告

> [!TIP]
> 这是一个技巧
```

## 插件使用

### 搜索插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify/lib/plugins/search.min.js"></script>
```

### 代码高亮

```html
<script src="//cdn.jsdelivr.net/npm/prismjs@1/components/prism-java.min.js"></script>
```

### 分页插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify-pagination/dist/docsify-pagination.min.js"></script>
```

更多插件请查看 `guide/plugins.md`。

## 部署指南

### GitHub Pages

1. 创建 `gh-pages` 分支
2. 在仓库设置中启用 GitHub Pages
3. 选择 `gh-pages` 分支作为源

### Vercel

```bash
npm install -g vercel
vercel
```

### Netlify

```bash
npm install -g netlify-cli
netlify deploy --prod
```

详细部署步骤请查看 `guide/deployment.md`。

## 最佳实践

### 1. 文档结构

- 使用清晰的目录结构
- 保持文档层次不超过 3 级
- 使用有意义的文件名

### 2. 内容编写

- 使用简洁明了的标题
- 添加代码示例
- 包含图片和图表
- 保持内容更新

### 3. 性能优化

- 使用 CDN 加速
- 压缩图片资源
- 按需加载插件
- 启用浏览器缓存

### 4. SEO 优化

- 添加 meta 标签
- 使用语义化 HTML
- 添加站点地图
- 优化页面标题

## 更多资源

- [官方文档](https://docsify.js.org/)
- [GitHub 仓库](https://github.com/docsifyjs/docsify)
- [Awesome Docsify](https://github.com/docsifyjs/awesome-docsify)
- [示例站点](https://docsify.js.org/#/examples)

## 总结

Docsify 是一个简单而强大的文档工具，适合快速搭建文档站点。通过本教程，你应该已经掌握了：

1. ✅ Docsify 的基本概念和优势
2. ✅ 如何快速搭建文档站点
3. ✅ 如何配置和自定义
4. ✅ 如何使用插件扩展功能
5. ✅ 如何部署到线上

现在就开始创建你的文档站点吧！
