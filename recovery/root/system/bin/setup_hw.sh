#!/system/bin/sh

# Boot ADSP coprocessor for PMIC GLINK battery/charger (may not be remoteproc0)
i=0
while [ "$i" -lt 5 ]; do
    found=0
    for rp in /sys/class/remoteproc/remoteproc*; do
        [ -r "$rp/name" ] || continue
        case "$(cat "$rp/name" 2>/dev/null)" in
            *adsp*)
                found=1
                state=$(cat "$rp/state" 2>/dev/null)
                [ "$state" != "running" ] && echo start > "$rp/state" 2>/dev/null
                break
                ;;
        esac
    done
    [ "$found" -eq 1 ] && break
    sleep 1
    i=$((i + 1))
done

# Resolve dynamic CPU thermal zone path across 5.10 and 6.6
target=""
for pref in cpu-0-0 cpuss-0 cpu-1-0; do
    for tz in /sys/class/thermal/thermal_zone*; do
        [ -r "$tz/type" ] && [ -r "$tz/temp" ] || continue
        case "$(cat "$tz/type" 2>/dev/null)" in
            "$pref"*)
                target="$tz/temp"
                break 2
                ;;
        esac
    done
done

if [ -z "$target" ]; then
    for tz in /sys/class/thermal/thermal_zone*; do
        [ -r "$tz/type" ] && [ -r "$tz/temp" ] || continue
        case "$(cat "$tz/type" 2>/dev/null)" in
            cpu*)
                target="$tz/temp"
                break
                ;;
        esac
    done
fi

[ -n "$target" ] && ln -sf "$target" /tmp/cpu_temp

# Load flashlight driver matching booted kernel version
case "$(uname -r)" in
    5.10.*)
        if ! grep -q "^camera[[:space:]]" /proc/modules 2>/dev/null && [ -f /vendor/lib/modules/camera.ko ]; then
            insmod /vendor/lib/modules/camera.ko 2>/dev/null
        fi
        ;;
    6.6.*)
        if ! grep -q "^fox_flash[[:space:]]" /proc/modules 2>/dev/null && [ -f /vendor/lib/modules/6.6/fox_flash.ko ]; then
            insmod /vendor/lib/modules/6.6/fox_flash.ko 2>/dev/null
        fi
        ;;
esac

[ -e /sys/class/leds/flashlight/brightness ] && chmod 0666 /sys/class/leds/flashlight/brightness 2>/dev/null
[ -e /sys/class/camera/factory_test_flash/rear_flash ] && chmod 0666 /sys/class/camera/factory_test_flash/rear_flash 2>/dev/null

exit 0
