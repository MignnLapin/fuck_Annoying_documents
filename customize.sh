#!/system/bin/sh
MODDIR=${0%/*}

# 打印日志
ui_print "====================================="
ui_print "  Fuck .xlDownload Module"
ui_print "  禁止迅雷 .xlDownload 文件夹生成"
ui_print "====================================="

# 直接删除已知的固定路径
TARGET="/storage/emulated/0/.xlDownload"
if [ -d "$TARGET" ]; then
    ui_print "删除固定路径: $TARGET"
    rm -rf "$TARGET"
fi

# 查找并删除所有已存在的 .xlDownload 文件夹(不区分大小写)
ui_print "扫描全盘清理中..."

COUNT=0
for path in $(find /sdcard /storage /data -iname ".xldownload" -type d 2>/dev/null); do
    ui_print "删除: $path"
    rm -rf "$path"
    COUNT=$((COUNT + 1))
done

ui_print "共删除 $COUNT 个 .xlDownload 文件夹"
ui_print "模块安装完成!"
ui_print "====================================="
