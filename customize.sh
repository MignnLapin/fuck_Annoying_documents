#!/system/bin/sh
MODPATH="${MODPATH:-${0%/*}}"

CONFIG_DIR="/data/adb/fuck_xldownload"
CONFIG="$CONFIG_DIR/config.conf"

ui_print "====================================="
ui_print "  Fuck .xlDownload Module"
ui_print "  多文件夹清理 · 支持 WebUI 自定义"
ui_print "====================================="

# 首次安装写入默认规则，后续升级保留用户配置
mkdir -p "$CONFIG_DIR" 2>/dev/null
if [ ! -f "$CONFIG" ]; then
    printf '1|name|.xlDownload\n' > "$CONFIG"
    ui_print "已创建默认规则: .xlDownload"
fi

ui_print "开始扫描并清理已启用的文件夹..."

OUT=$(FUCKXL_CONFIG="$CONFIG" /system/bin/sh "$MODPATH/clean.sh" clean 2>/dev/null)

if [ -n "$OUT" ]; then
    printf '%s\n' "$OUT" | while IFS= read -r line; do
        case "$line" in
            D*)
                p=$(printf '%s' "$line" | cut -f2)
                [ -n "$p" ] && ui_print "删除: $p"
                ;;
        esac
    done
fi

COUNT=$(printf '%s\n' "$OUT" | awk -F'\t' '$1=="C" {print $2}' | tail -n 1)
[ -n "$COUNT" ] || COUNT=0

ui_print "共删除 $COUNT 个文件夹"
ui_print "打开 KernelSU 管理器 → 模块 → 打开 WebUI，可自定义多个清理文件夹"
ui_print "模块安装完成!"
ui_print "====================================="
