# 配置说明

Docsify 通过 `window.$docsify` 对象进行配置。

## 基础配置

### name

设置文档站点的名称，会显示在侧边栏顶部。

```javascript
window.$docsify = {
  name: '我的文档站点'
}
```

### repo

设置 GitHub 仓库地址，会在页面右上角显示 GitHub 图标。

```javascript
window.$docsify = {
  repo: 'https://github.com/username/repo'
}
```

### loadSidebar

启用侧边栏，需要创建 `_sidebar.md` 文件。

```javascript
window.$docsify = {
  loadSidebar: true
}
```

### coverpage

启用封面页，需要创建 `_coverpage.md` 文件。

```javascript
window.$docsify = {
  coverpage: true
}
```

## 侧边栏配置

### subMaxLevel

设置侧边栏目录的最大层级。

```javascript
window.$docsify = {
  subMaxLevel: 2  // 显示二级标题
}
```

### alias

设置路由别名，用于自定义侧边栏链接。

```javascript
window.$docsify = {
  alias: {
    '/.*/_sidebar.md': '/_sidebar.md'
  }
}
```

## 搜索配置

启用搜索功能需要引入搜索插件：

```html
<script src="//cdn.jsdelivr.net/npm/docsify/lib/plugins/search.min.js"></script>
```

然后配置搜索选项：

```javascript
window.$docsify = {
  search: {
    maxAge: 86400000,        // 缓存时间
    paths: 'auto',           // 搜索路径
    placeholder: '搜索文档',  // 搜索框占位符
    noData: '找不到结果!',   // 无结果提示
    depth: 6                 // 搜索深度
  }
}
```

## 分页配置

启用分页功能需要引入分页插件：

```html
<script src="//cdn.jsdelivr.net/npm/docsify-pagination/dist/docsify-pagination.min.js"></script>
```

配置分页选项：

```javascript
window.$docsify = {
  pagination: {
    previousText: '上一章节',
    nextText: '下一章节',
    crossChapter: true,
    crossChapterText: true
  }
}
```

## 其他常用配置

### auto2top

切换页面时自动滚动到顶部。

```javascript
window.$docsify = {
  auto2top: true
}
```

### notFoundPage

启用 404 页面，需要创建 `404.md` 文件。

```javascript
window.$docsify = {
  notFoundPage: true
}
```

### executeScript

执行文档中的脚本。

```javascript
window.$docsify = {
  executeScript: true
}
```

## 完整配置示例

```javascript
window.$docsify = {
  name: '我的文档站点',
  repo: 'https://github.com/username/repo',
  loadSidebar: true,
  subMaxLevel: 2,
  auto2top: true,
  coverpage: true,
  notFoundPage: true,
  search: {
    maxAge: 86400000,
    paths: 'auto',
    placeholder: '搜索文档',
    noData: '找不到结果!',
    depth: 6
  },
  pagination: {
    previousText: '上一章节',
    nextText: '下一章节',
    crossChapter: true,
    crossChapterText: true
  }
}
```

更多配置选项请参考 [官方文档](https://docsify.js.org/#/configuration)。
