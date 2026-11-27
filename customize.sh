#!/system/bin/sh
MODPATH="${MODPATH:-${0%/*}}"

CONFIG_DIR="/data/adb/fuck_annoying_documents"
CONFIG="$CONFIG_DIR/config.conf"
OLD_CONFIG="/data/adb/fuck_xldownload/config.conf"

ui_print "====================================="
ui_print "  Fuck Annoying Documents"
ui_print "  多文件夹清理 · 仅支持绝对路径"
ui_print "====================================="

mkdir -p "$CONFIG_DIR" 2>/dev/null

# 从旧版本配置迁移
if [ ! -f "$CONFIG" ] && [ -f "$OLD_CONFIG" ]; then
    cp -f "$OLD_CONFIG" "$CONFIG" 2>/dev/null
    ui_print "已迁移旧配置"
fi

# 首次安装写入默认规则
if [ ! -f "$CONFIG" ]; then
    printf '1|path|/storage/emulated/0/.xlDownload\n' > "$CONFIG"
    ui_print "已创建默认规则: /storage/emulated/0/.xlDownload"
fi

# 旧版「按名称」规则统一转为根目录下的绝对路径
if grep -q '|name|' "$CONFIG" 2>/dev/null; then
    awk -F'|' '
        $2=="name" && $3!="" { print $1 "|path|/storage/emulated/0/" $3; next }
        $2=="name" { next }
        { print }
    ' "$CONFIG" > "$CONFIG.tmp" 2>/dev/null && mv -f "$CONFIG.tmp" "$CONFIG"
    ui_print "已将旧版名称规则转换为绝对路径"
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
ui_print "打开 KernelSU 管理器 → 模块 → 打开 WebUI，可添加多个绝对路径"
ui_print "模块安装完成!"
ui_print "====================================="
