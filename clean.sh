#!/system/bin/sh
# 多文件夹清理脚本
# 用法: sh clean.sh [scan|clean]
#   scan  - 只列出匹配到的文件夹
#   clean - 直接删除匹配到的文件夹（默认）
# 配置文件: /data/adb/fuck_xldownload/config.conf
#   每行: 启用(1/0)|类型(name/path)|值
#   以 # 开头的行会被忽略

MODE="${1:-clean}"
CONFIG="${FUCKXL_CONFIG:-/data/adb/fuck_xldownload/config.conf}"

TMPDIR="/data/local/tmp"
mkdir -p "$TMPDIR" 2>/dev/null

# 没有配置文件时使用内置默认规则
DEFAULT_RULES="1|name|.xlDownload"
if [ -f "$CONFIG" ]; then
    SRC="$CONFIG"
else
    SRC="$TMPDIR/fuckxl_default.$$"
    printf '%s\n' "$DEFAULT_RULES" > "$SRC"
fi

# 收集启用中的规则
NAMES=$(awk -F'|' '$1==1 && $2=="name" && $3!="" {print tolower($3)}' "$SRC" 2>/dev/null)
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

emit() {
    path="$1"
    if [ "$MODE" = "scan" ]; then
        printf 'P\t%s\n' "$path"
    else
        case "$path" in
            /data/adb/modules/*) return 0 ;;
        esac
        rm -rf "$path" 2>/dev/null && printf 'D\t%s\n' "$path"
    fi
    COUNT=$((COUNT + 1))
}

COUNT=0

# 1. 精确路径规则
if [ -n "$PATHS" ]; then
    OLD_IFS="$IFS"
    IFS='
'
    for p in $PATHS; do
        IFS="$OLD_IFS"
        [ -n "$p" ] || continue
        [ -d "$p" ] || continue
        is_protected "$p" && continue
        emit "$p"
    done
    IFS="$OLD_IFS"
fi

# 2. 名称规则：一次遍历，忽略大小写匹配文件夹名
if [ -n "$NAMES" ]; then
    if [ -d /sdcard ]; then
        ROOT="/sdcard"
    else
        ROOT="/storage/emulated/0"
    fi

    LIST="$TMPDIR/fuckxl_match.$$"
    find "$ROOT" -type d 2>/dev/null | awk -v names="$NAMES" '
        BEGIN {
            n = split(names, arr, "\n")
            for (i = 1; i <= n; i++) {
                name = tolower(arr[i])
                if (name != "") want[name] = 1
            }
        }
        {
            b = $0
            sub(/^.*\//, "", b)
            if (tolower(b) in want) print $0
        }
    ' > "$LIST" 2>/dev/null

    while IFS= read -r p; do
        [ -n "$p" ] || continue
        [ -d "$p" ] || continue
        is_protected "$p" && continue
        emit "$p"
    done < "$LIST"

    rm -f "$LIST" 2>/dev/null
fi

printf 'C\t%s\n' "$COUNT"

[ -f "$TMPDIR/fuckxl_default.$$" ] && rm -f "$TMPDIR/fuckxl_default.$$" 2>/dev/null
exit 0
