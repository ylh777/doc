# 插件使用

Docsify 提供了丰富的插件来扩展功能。以下是常用插件的使用方法。

## 搜索插件

搜索插件提供全文搜索功能。

### 引入插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify/lib/plugins/search.min.js"></script>
```

### 配置

```javascript
window.$docsify = {
  search: {
    maxAge: 86400000,
    paths: 'auto',
    placeholder: '搜索文档',
    noData: '找不到结果!',
    depth: 6
  }
}
```

## 代码高亮插件

Docsify 使用 Prism.js 进行代码高亮，默认支持部分语言。

### 引入语言支持

```html
<!-- Bash -->
<script src="//cdn.jsdelivr.net/npm/prismjs@1/components/prism-bash.min.js"></script>

<!-- Java -->
<script src="//cdn.jsdelivr.net/npm/prismjs@1/components/prism-java.min.js"></script>

<!-- JavaScript -->
<script src="//cdn.jsdelivr.net/npm/prismjs@1/components/prism-javascript.min.js"></script>

<!-- Python -->
<script src="//cdn.jsdelivr.net/npm/prismjs@1/components/prism-python.min.js"></script>

<!-- SQL -->
<script src="//cdn.jsdelivr.net/npm/prismjs@1/components/prism-sql.min.js"></script>
```

### 使用示例

在 Markdown 中使用代码块：

````markdown
```java
public class Hello {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```
````

## 分页插件

分页插件在页面底部添加上一篇/下一篇导航。

### 引入插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify-pagination/dist/docsify-pagination.min.js"></script>
```

### 配置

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

## 图片缩放插件

图片缩放插件允许点击图片进行放大查看。

### 引入插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify/lib/plugins/zoom-image.min.js"></script>
```

## 复制代码插件

复制代码插件在代码块右上角添加复制按钮。

### 引入插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify-copy-code/dist/docsify-copy-code.min.js"></script>
```

## 字数统计插件

字数统计插件显示文档的字数和阅读时间。

### 引入插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify-count/dist/countable.min.js"></script>
```

### 配置

```javascript
window.$docsify = {
  count: {
    countable: true,
    fontsize: '0.9em',
    color: 'rgb(90,90,90)',
    language: 'chinese'
  }
}
```

## 外部链接插件

外部链接插件在新标签页打开外部链接。

### 引入插件

```html
<script src="//cdn.jsdelivr.net/npm/docsify/lib/plugins/external-script.min.js"></script>
```

## 更多插件

- [docsify-tabs](https://jhildenbiddle.github.io/docsify-tabs/) - 标签页插件
- [docsify-mermaid](https://github.com/Leward/mermaid-docsify) - Mermaid 图表支持
- [docsify-katex](https://github.com/upupming/docsify-katex) - 数学公式支持
- [docsify-demo-box](https://github.com/njleonzhang/docsify-demo-box) - 代码演示框

更多插件请查看 [Awesome Docsify](https://github.com/docsifyjs/awesome-docsify)。
