# AI 学习文档站点

欢迎来到 AI 学习文档站点！

## 简介

这是一个基于 [Docsify](https://docsify.js.org/) 构建的文档站点，包含完整的 AI 学习指南和 Docsify 使用教程。

## 📚 文档内容

### AI 学习指南

- **AI 基础概念** - 了解人工智能的基本概念和发展历史
- **机器学习基础** - 机器学习的基本原理和算法
- **深度学习** - 神经网络和深度学习技术
- **自然语言处理** - NLP 技术和应用
- **计算机视觉** - 图像识别和处理技术
- **实践指南** - 动手实践和项目开发
- **学习资源** - 推荐的学习资源和工具

### Docsify 教程

- 快速开始指南
- 配置说明
- 插件使用
- 部署指南

## 快速开始

### 安装 Docsify CLI（可选）

```bash
npm install -g docsify-cli
```

### 启动本地服务器

```bash
# 如果已安装 docsify-cli
docsify serve

# 或者使用 Python 简单服务器
python3 -m http.server 3000

# 或者使用 Node.js http-server
npx http-server -p 3000
```

然后在浏览器中访问 `http://localhost:3000` 即可查看文档。

## 功能特性

- ✅ 无需构建，直接使用 Markdown 编写文档
- ✅ 响应式设计，支持移动端
- ✅ 支持代码高亮
- ✅ 内置搜索功能
- ✅ 支持侧边栏导航
- ✅ 支持封面页
- ✅ 支持分页导航

## 文档结构

```
docsify-docs/
├── index.html              # 入口文件
├── README.md               # 首页文档
├── _sidebar.md             # 侧边栏配置
├── _coverpage.md           # 封面页
├── ai-learning/            # AI 学习文档
│   ├── README.md
│   ├── basics.md
│   ├── machine-learning.md
│   ├── deep-learning.md
│   ├── nlp.md
│   ├── computer-vision.md
│   ├── practical-guide.md
│   └── resources.md
├── guide/                  # Docsify 指南文档
│   ├── README.md
│   ├── getting-started.md
│   ├── configuration.md
│   ├── plugins.md
│   └── deployment.md
└── api/                    # API 文档
    └── README.md
```

## 更多信息

查看左侧导航栏了解更多内容。
