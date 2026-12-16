#!/vendor/bin/sh

ra_kb=512
read -r _ mem_kb _ < /proc/meminfo
case "$mem_kb" in
    "" | *[!0-9]*) mem_kb=0 ;;
esac

if [ "$mem_kb" -gt 0 ] && [ "$mem_kb" -le 7340032 ]; then
    ra_kb=128
elif [ "$mem_kb" -gt 0 ] && [ "$mem_kb" -le 12582912 ]; then
    ra_kb=256
fi

for node in /sys/block/sd*/queue/read_ahead_kb /sys/block/mmc*/queue/read_ahead_kb \
            /sys/block/dm-*/queue/read_ahead_kb; do
    [ -e "$node" ] || continue
    echo "$ra_kb" > "$node" 2>/dev/null
done

exit 0
