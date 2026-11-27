#!/system/bin/sh
MODDIR=${0%/*}

CONFIG="/data/adb/fuck_annoying_documents/config.conf"

# 持续监控并按配置删除多个文件夹
while true; do
    OUT=$(FUCKXL_CONFIG="$CONFIG" /system/bin/sh "$MODDIR/clean.sh" clean 2>/dev/null)

    if [ -n "$OUT" ]; then
        printf '%s\n' "$OUT" | while IFS= read -r line; do
            case "$line" in
                D*)
                    p=$(printf '%s' "$line" | cut -f2)
                    [ -n "$p" ] && log -t "FuckXlDownload" "已删除: $p"
                    ;;
            esac
        done
    fi

    # 每 30 秒检查一次（迅雷重建速度较快）
    sleep 30
done
