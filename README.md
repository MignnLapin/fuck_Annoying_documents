# Fuck .xlDownload - KernelSU 模块

禁止迅雷 `.xlDownload` 文件夹在 Android 设备上自动生成，并支持自定义要清理的多个文件夹。

## 功能

- 内置默认规则：`.xlDownload`（不区分大小写，`.xlDownload` / `.xldownload` 都能匹配）
- 支持添加多个清理规则，两种类型：
  - **按名称**：在存储中查找所有同名文件夹，迅雷重建后也会被删除
  - **按路径**：只删除指定的文件夹（含其内容）
- 每条规则可单独启用/停用
- 安装时自动清理一次
- 后台服务每 30 秒按已启用的规则自动清理
- 提供 WebUI 图形界面，可浏览目录选择文件夹

## 使用 WebUI

1. 安装模块后打开 **KernelSU 管理器**
2. 进入「模块」页面，找到 **Fuck .xlDownload**，点击「打开 WebUI」
3. 在界面中：
   - 「按名称」输入文件夹名（如 `.xlDownload`）后点「添加」
   - 「按路径」点「浏览」选择存储中的文件夹，或直接输入完整路径
   - 用开关启用/停用规则，右侧垃圾桶删除规则
   - 「扫描预览」只列出匹配项，「立即清理」立即删除
4. 所有修改会自动保存到 `/data/adb/fuck_xldownload/config.conf`，升级模块时保留

## 配置文件

路径：`/data/adb/fuck_xldownload/config.conf`

```
# 格式: 启用(1/0)|类型(name/path)|值
1|name|.xlDownload
1|path|/storage/emulated/0/Download/广告缓存
```

修改后重启模块服务或设备生效（WebUI 修改会立即生效）。

## 安装

1. 从 [Releases](../../releases) 下载最新版 ZIP
2. 在 KernelSU Manager 中刷入
3. 重启设备

## 模块在线更新

模块支持在线更新，updateJson 地址：

```
https://raw.githubusercontent.com/MignnLapin/fuck_.xldownload/master/update.json
```

## 文件说明

- `module.prop` - 模块配置
- `customize.sh` - 安装脚本（创建默认配置并清理一次）
- `service.sh` - 后台监控服务
- `clean.sh` - 清理核心脚本（读取配置，支持 scan/clean）
- `webroot/index.html` - WebUI 界面
- `update.json` - 在线更新配置

## License

MIT
