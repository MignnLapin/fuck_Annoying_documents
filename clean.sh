#!/system/bin/sh
# 多文件夹清理脚本（仅支持绝对路径）
# 用法: sh clean.sh [scan|clean]
#   scan  - 只列出匹配到的文件夹
#   clean - 直接删除匹配到的文件夹（默认）
# 配置文件: /data/adb/fuck_annoying_documents/config.conf
#   每行: 启用(1/0)|path|/绝对/路径
#   以 # 开头的行会被忽略

MODE="${1:-clean}"
CONFIG="${FUCKXL_CONFIG:-/data/adb/fuck_annoying_documents/config.conf}"

TMPDIR="/data/local/tmp"
mkdir -p "$TMPDIR" 2>/dev/null

# 没有配置文件时使用内置默认规则
if [ -f "$CONFIG" ]; then
    SRC="$CONFIG"
else
    SRC="$TMPDIR/fuckxl_default.$$"
    printf '1|path|/storage/emulated/0/.xlDownload\n' > "$SRC"
fi

# 收集启用中的绝对路径规则
PATHS=$(awk -F'|' '$1==1 && $2=="path" && $3!="" {print $3}' "$SRC" 2>/dev/null)

# 禁止删除的关键路径
is_protected() {
    case "$1" in
        /|/sdcard|/storage|/storage/emulated|/storage/emulated/0|\
        /data|/data/adb|/data/adb/modules|/data/local|/data/local/tmp|\
        /system|/system_root|/vendor|/product|/odm|/apex)
            return 0
            ;;
    esac
    return 1
}

COUNT=0

if [ -n "$PATHS" ]; then
    OLD_IFS="$IFS"
    IFS='
'
    for p in $PATHS; do
        IFS="$OLD_IFS"
        [ -n "$p" ] || continue
        case "$p" in
            /*) ;;
            *) continue ;;
        esac
        [ -d "$p" ] || continue
        is_protected "$p" && continue
        case "$p" in
            /data/adb/modules/*) continue ;;
        esac

        if [ "$MODE" = "scan" ]; then
            printf 'P\t%s\n' "$p"
        else
            rm -rf "$p" 2>/dev/null && printf 'D\t%s\n' "$p"
        fi
        COUNT=$((COUNT + 1))
    done
    IFS="$OLD_IFS"
fi

printf 'C\t%s\n' "$COUNT"

[ -f "$TMPDIR/fuckxl_default.$$" ] && rm -f "$TMPDIR/fuckxl_default.$$" 2>/dev/null
exit 0
