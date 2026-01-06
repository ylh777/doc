# 快速开始指南

## 🎉 欢迎使用 Docsify 文档站点！

项目已成功初始化，现在你可以开始使用了。

## 📁 项目结构

```
docsify-docs/
├── index.html              # 主配置文件
├── README.md               # 首页文档
├── _sidebar.md             # 侧边栏导航
├── _coverpage.md           # 封面页
├── guide/                  # 教程文档
├── api/                    # API 文档示例
├── faq.md                  # 常见问题
├── package.json            # Node.js 配置
└── start.sh                # 启动脚本
```

## 🚀 启动方式

### 方式一：使用启动脚本（最简单）

```bash
cd /Users/admin/workspace/docsify-docs
./start.sh
```

### 方式二：使用 Docsify CLI（推荐）

```bash
# 1. 安装 Docsify CLI（如果还没安装）
npm install -g docsify-cli

# 2. 启动服务器
cd /Users/admin/workspace/docsify-docs
docsify serve . -p 3000
```

### 方式三：使用 Python

```bash
cd /Users/admin/workspace/docsify-docs
python3 -m http.server 3000
```

### 方式四：使用 Node.js

```bash
cd /Users/admin/workspace/docsify-docs
npx http-server -p 3000
```

## 🌐 访问文档

启动后，在浏览器中访问：

**http://localhost:3000**

## ✏️ 编辑文档

1. **修改首页**：编辑 `README.md`
2. **添加新页面**：在相应目录创建 `.md` 文件
3. **更新导航**：编辑 `_sidebar.md` 添加链接
4. **修改配置**：编辑 `index.html` 中的 `window.$docsify` 对象

## 📚 学习资源

- **完整教程**：查看 `README-TUTORIAL.md`
- **快速开始**：查看 `guide/getting-started.md`
- **配置说明**：查看 `guide/configuration.md`
- **插件使用**：查看 `guide/plugins.md`
- **部署指南**：查看 `guide/deployment.md`

## 🎨 自定义

### 修改站点名称

编辑 `index.html`，找到：

```javascript
name: 'Docsify 文档站点'
```

改为你想要的名称。

### 修改主题

在 `index.html` 中修改 CSS 链接：

```html
<!-- Vue 主题（默认） -->
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/vue.css">

<!-- 其他主题 -->
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/dark.css">
```

### 添加 GitHub 链接

编辑 `index.html`，找到：

```javascript
repo: ''
```

改为你的 GitHub 仓库地址：

```javascript
repo: 'https://github.com/username/repo'
```

## 📦 安装依赖（可选）

如果需要使用 npm 脚本：

```bash
npm install
```

然后可以使用：

```bash
npm start      # 启动服务器
npm run serve  # 启动服务器（别名）
npm run dev    # 启动并自动打开浏览器
```

## 🚢 部署

### GitHub Pages

1. 创建 GitHub 仓库
2. 推送代码到仓库
3. 在仓库设置中启用 GitHub Pages
4. 选择 `gh-pages` 分支或 `/docs` 文件夹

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

## 💡 提示

- 所有文档使用 Markdown 格式编写
- 修改文档后刷新浏览器即可看到效果
- 支持代码高亮、表格、链接等 Markdown 特性
- 内置搜索功能，无需额外配置

## ❓ 遇到问题？

查看 `faq.md` 了解常见问题的解决方案。

## 📖 更多信息

- [Docsify 官方文档](https://docsify.js.org/)
- [GitHub 仓库](https://github.com/docsifyjs/docsify)
- [Awesome Docsify](https://github.com/docsifyjs/awesome-docsify)

---

**祝你使用愉快！** 🎉
