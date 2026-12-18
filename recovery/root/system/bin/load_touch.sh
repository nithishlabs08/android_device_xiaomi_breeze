#!/system/bin/sh

is_loaded() {
    grep -q "^$1[[:space:]]" /proc/modules 2>/dev/null
}

load_mod() {
    mod_path="$1"
    mod_name="$(basename "$mod_path" .ko)"
    is_loaded "$mod_name" && return 0
    [ -f "$mod_path" ] && insmod "$mod_path" 2>/dev/null
}

if is_loaded "fts_8725" || is_loaded "nvt_36672c" || is_loaded "nvt_36672c_n19"; then
    exit 0
fi

case "$(uname -r)" in
    6.6.*)
        mod_dir="/vendor/lib/modules/6.6"
        mods="xiaomi_panel_notifier xiaomi_touch_notifier xiaomi_usb_touch_notifier xiaomi_headset_touch_notifier xiaomi_touch nvt_36672c_n19 fts_8725"
        ;;
    5.10.*)
        mod_dir="/vendor/lib/modules/5.10"
        mods="miev hqsys_pcba hqsysfs xiaomi_panel_notifier xiaomi_touch_notifier xiaomi_usb_touch_notifier xiaomi_headset_touch_notifier xiaomi_touch nvt_36672c fts_8725"
        ;;
    *)
        exit 0
        ;;
esac

for m in $mods; do
    load_mod "$mod_dir/$m.ko"
done

exit 0
