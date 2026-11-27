# Fuck Annoying Documents - KernelSU 模块

按**绝对路径**清理烦人的文件夹（例如迅雷的 `.xlDownload`），支持同时配置多个路径。

## 功能

- 只按绝对路径精确匹配，删除该文件夹本身及其内容
- 支持添加多条规则，每条可单独启用/停用
- 内置文件夹选择器，浏览时默认打开 `/storage/emulated/0/`
- 安装时自动清理一次
- 后台服务每 30 秒按已启用的规则检查并清理
- 提供 WebUI 图形界面

## 使用 WebUI

1. 安装模块后打开 **KernelSU 管理器**
2. 进入「模块」页面，找到 **Fuck Annoying Documents**，点击「打开 WebUI」
3. 在界面中：
   - 直接输入绝对路径（如 `/storage/emulated/0/.xlDownload`）后点「添加」
   - 或点「浏览」进入文件夹选择器，从 `/storage/emulated/0/` 开始选择
   - 用开关启用/停用规则，右侧垃圾桶删除规则
   - 「扫描预览」只列出匹配项，「立即清理」立即删除
4. 所有修改会自动保存到 `/data/adb/fuck_annoying_documents/config.conf`

> 注意：规则指向的文件夹会被整体删除，请勿选择根目录、`/sdcard`、`/data/adb` 等系统路径（已被保护）。

## 配置文件

路径：`/data/adb/fuck_annoying_documents/config.conf`

```
# 格式: 启用(1/0)|path|/绝对/路径
1|path|/storage/emulated/0/.xlDownload
1|path|/storage/emulated/0/Download/广告缓存
```

修改后重启模块服务或设备生效（WebUI 修改会立即生效）。

## 升级说明

- 从 v1.2 升级时，模块会自动把旧配置 `/data/adb/fuck_xldownload/config.conf` 迁移到新路径
- 旧版「按名称」规则会转换为 `/storage/emulated/0/<名称>`
- 模块内部 id 仍为 `fuck_xldownload`，可直接覆盖升级

## 安装

1. 从 [Releases](../../releases) 下载最新版 ZIP
2. 在 KernelSU Manager 中刷入
3. 重启设备

## 模块在线更新

模块支持在线更新，updateJson 地址：

```
https://raw.githubusercontent.com/MignnLapin/fuck_Annoying_documents/master/update.json
```

## 文件说明

- `module.prop` - 模块配置
- `customize.sh` - 安装脚本（迁移配置、创建默认规则并清理一次）
- `service.sh` - 后台监控服务
- `clean.sh` - 清理核心脚本（读取配置，支持 scan/clean）
- `webroot/index.html` - WebUI 界面
- `update.json` - 在线更新配置

## License

MIT
