# Fuck .xlDownload - KernelSU 模块

禁止迅雷 `.xlDownload` 文件夹在 Android 设备上自动生成。

## 功能

- 安装时自动删除已存在的 `.xlDownload` 文件夹
- 后台服务每 30 秒检查一次，自动删除新生成的文件夹
- 不区分大小写匹配（`.xlDownload` / `.xldownload`）

## 安装

1. 从 [Releases](../../releases) 下载最新版 ZIP
2. 在 KernelSU Manager 中刷入
3. 重启设备

## 模块在线更新

模块支持在线更新，updateJson 地址：

```
https://raw.githubusercontent.com/USERNAME/REPO/main/update.json
```

## 文件说明

- `module.prop` - 模块配置
- `customize.sh` - 安装脚本
- `service.sh` - 后台监控服务
- `update.json` - 在线更新配置

## License

MIT
