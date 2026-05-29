# 寰闻议程

一个静态中文时政新闻网站示例，包含本地图片资产和响应式页面设计。

## 本地预览

```powershell
py -m http.server 5173 --bind 127.0.0.1
```

然后访问：

```text
http://127.0.0.1:5173/index.html
```

## 部署

这是纯静态站点，无需构建步骤。可部署到 GitHub Pages、Vercel、Netlify 或 Cloudflare Pages。

- 发布目录：`.`
- 构建命令：留空
- 入口文件：`index.html`
