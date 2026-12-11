#!/bin/bash
if [ ! -f "availability-baseline.txt" ] || [ ! -f "resilience-sample.txt" ]; then
    echo "Error: Faltan availability-baseline.txt o resilience-sample.txt"
    exit 1
fi

TOTAL_1_1=$(wc -l < availability-baseline.txt)
SUCCESS_1_1=$(grep -c '"status":"SUCCESS"' availability-baseline.txt || true)
ERRORS_1_1=$((TOTAL_1_1 - SUCCESS_1_1))
AVAIL_1_1=$(awk "BEGIN {printf \"%.4f\", $SUCCESS_1_1 / $TOTAL_1_1}")

TOTAL_1_2=$(wc -l < resilience-sample.txt)
SUCCESS_1_2=$(grep -c '"status":"SUCCESS"' resilience-sample.txt || true)
DEGRADED_1_2=$(grep -c '"status":"DEGRADED_CACHE"' resilience-sample.txt || true)
OK_1_2=$((SUCCESS_1_2 + DEGRADED_1_2))
AVAIL_1_2=$(awk "BEGIN {printf \"%.4f\", $OK_1_2 / $TOTAL_1_2}")

echo "=== Lab 1.1 (Sin patrones) ==="
echo "Total: $TOTAL_1_1 | SUCCESS: $SUCCESS_1_1 | Errores/no-OK: $ERRORS_1_1 | Disp: $AVAIL_1_1"
echo "=== Lab 1.2 (Con patrones) ==="
echo "Total: $TOTAL_1_2 | SUCCESS: $SUCCESS_1_2 | DEGRADED_CACHE: $DEGRADED_1_2 | Disp: $AVAIL_1_2"
