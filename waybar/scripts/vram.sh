#!/bin/sh

memory=$(LC_ALL=C nvidia-smi --id=0 --query-gpu=memory.used,memory.total --format=csv,noheader,nounits 2>/dev/null) || exit 0

printf '%s\n' "$memory" | LC_ALL=C awk -F '[[:space:]]*,[[:space:]]*' '
    NF == 2 && $1 ~ /^[0-9]+$/ && $2 ~ /^[0-9]+$/ && $2 > 0 {
        printf "{\"percentage\":%d,\"tooltip\":\"VRAM used: %.1f / %.1f GiB\"}\n", 100 * $1 / $2, $1 / 1024, $2 / 1024
    }
'
