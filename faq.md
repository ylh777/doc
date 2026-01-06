# 常见问题

## 如何修改主题？

在 `index.html` 中修改 CSS 链接：

```html
<!-- Vue 主题（默认） -->
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/vue.css">

<!-- 其他主题 -->
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/buble.css">
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/dark.css">
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/docsify@4/lib/themes/pure.css">
```

## 如何添加自定义样式？

在 `index.html` 的 `<head>` 中添加：

```html
<style>
  /* 自定义样式 */
  .sidebar {
    background-color: #f5f5f5;
  }
</style>
```

## 如何添加自定义脚本？

在 `index.html` 的 `</body>` 之前添加：

```html
<script>
  // 自定义脚本
  console.log('Docsify loaded!');
</script>
```

## 如何支持数学公式？

引入 KaTeX 插件：

```html
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/katex@latest/dist/katex.min.css">
<script src="//cdn.jsdelivr.net/npm/katex@latest/dist/katex.min.js"></script>
<script src="//cdn.jsdelivr.net/npm/docsify-katex@latest/dist/docsify-katex.js"></script>
```

## 如何添加评论功能？

可以使用 Gitalk 或 Valine 等评论插件。

### Gitalk

```html
<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/gitalk/dist/gitalk.css">
<script src="//cdn.jsdelivr.net/npm/gitalk/dist/gitalk.min.js"></script>
<script>
  window.$docsify = {
    plugins: [
      function(hook, vm) {
        hook.doneEach(function() {
          if (typeof Gitalk !== 'undefined') {
            var gitalk = new Gitalk({
              clientID: 'your-client-id',
              clientSecret: 'your-client-secret',
              repo: 'your-repo',
              owner: 'your-username',
              admin: ['your-username'],
              id: vm.route.path
            });
            gitalk.render('gitalk-container');
          }
        });
      }
    ]
  }
</script>
```

## 如何设置多语言？

使用多语言插件：

```html
<script src="//cdn.jsdelivr.net/npm/docsify/lib/plugins/ga.min.js"></script>
```

配置：

```javascript
window.$docsify = {
  ga: 'UA-XXXXX-Y'
}
```

## 如何优化加载速度？

1. 使用 CDN 加速
2. 启用 Gzip 压缩
3. 使用浏览器缓存
4. 压缩图片资源
5. 按需加载插件

## 如何备份文档？

文档就是普通的 Markdown 文件，直接备份整个项目目录即可。

```bash
# 备份到本地
tar -czf docsify-backup.tar.gz docsify-docs/

# 或使用 Git
git add .
git commit -m "Backup docs"
git push
```

## 更多问题

如果还有其他问题，请查看：
- [官方文档](https://docsify.js.org/)
- [GitHub Issues](https://github.com/docsifyjs/docsify/issues)
- [Awesome Docsify](https://github.com/docsifyjs/awesome-docsify)
