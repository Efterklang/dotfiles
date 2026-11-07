# copy-memory-url.yazi

在 Yazi 中依次按 `c`、`u`，将选中文件复制为 Markdown 图片链接。
没有多选时使用光标所在文件；多选时每个链接占一行。

支持 `/Users/gjx/Library/CloudStorage/OneDrive-Personal/Pictures/Memory/` 下的文件，
也支持通过 `~/OneDrive/Pictures/Memory/` 软链接路径访问同一目录。
保留相对目录，映射到 `https://memories.vluv.space/photos/`，以不含扩展名的文件名作为图片说明。
选择文件夹或目录外的文件时会提示，并保留原剪贴板内容。

例如 `上海自然博物馆/lion.webp` 会复制为：

```markdown
![lion](https://memories.vluv.space/photos/上海自然博物馆/lion.webp)
![咱们裸熊](https://memories.vluv.space/photos/上海自然博物馆/咱们裸熊.webp)
```

中文保持原样；空格、`#`、`%`、括号等字符会编码，以保证链接有效。
此操作仅生成链接，不上传文件。
