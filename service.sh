#!/system/bin/sh
MODDIR=${0%/*}

# 目标路径
TARGET="/storage/emulated/0/.xlDownload"

# 持续监控并删除 .xlDownload 文件夹
while true; do
    # 快速检查固定路径
    if [ -d "$TARGET" ]; then
        rm -rf "$TARGET"
        log -t "FuckXlDownload" "已删除: $TARGET"
    fi
    
    # 全盘扫描(不区分大小写)
    for path in $(find /sdcard /storage -iname ".xldownload" -type d 2>/dev/null); do
        rm -rf "$path"
        log -t "FuckXlDownload" "已删除: $path"
    done
    
    # 每30秒检查一次(迅雷重建速度较快)
    sleep 30
done
