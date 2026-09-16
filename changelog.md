# v1.1

- 修正目标文件夹名称为 `.xlDownload`（匹配迅雷实际使用的大小写）
- 使用不区分大小写匹配，同时覆盖 `.xlDownload` 和 `.xldownload`
- 监控频率从 5 分钟缩短到 30 秒
- 直接检查固定路径 `/storage/emulated/0/.xlDownload`
- 安装时自动清理已有文件夹
