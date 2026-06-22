#!/bin/bash
# bench-paywall.sh — measure x402 paywall response times for HSH Data-on-Demand tools
# Usage: ./scripts/bench-paywall.sh
# Output: timestamped JSON to data/raw/

set -euo pipefail

TOOLS=("hsh-company-intelligence" "hsh-b2b-contact" "hsh-b2b-enriched" "hsh-b2b-full" "hsh-web-scrape" "hsh-monitoring" "hsh-custom-dataset")
BASE="https://dod.hshintelligence.com/x402/t"
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
DATE=$(date -u +"%Y-%m-%d")
OUT="data/raw/${DATE}-baseline.json"

mkdir -p data/raw

echo "{" > "$OUT"
echo "  \"benchmark_timestamp\": \"$TIMESTAMP\"," >> "$OUT"
echo "  \"location\": \"Hetzner Falkenstein DE\"," >> "$OUT"
echo "  \"methodology\": \"Unauthenticated GET to each tool endpoint, measuring 402 challenge response. 5 samples per tool, averaged.\"," >> "$OUT"
echo "  \"tools\": [" >> "$OUT"

for i in "${!TOOLS[@]}"; do
  TOOL="${TOOLS[$i]}"
  URL="$BASE/$TOOL"
  TOTAL_TIME=0
  TOTAL_SIZE=0
  STATUS=""
  for s in 1 2 3 4 5; do
    RESULT=$(curl -s -o /dev/null -w "%{time_total}|%{size_download}|%{http_code}" "$URL")
    T=$(echo "$RESULT" | cut -d'|' -f1)
    S=$(echo "$RESULT" | cut -d'|' -f2)
    C=$(echo "$RESULT" | cut -d'|' -f3)
    TOTAL_TIME=$(echo "$TOTAL_TIME + $T" | bc -l)
    TOTAL_SIZE=$(echo "$TOTAL_SIZE + $S" | bc -l)
    STATUS="$C"
  done
  AVG_TIME=$(echo "scale=4; $TOTAL_TIME / 5" | bc -l)
  AVG_SIZE=$(echo "scale=0; $TOTAL_SIZE / 5" | bc -l)
  COMMA=","
  if [ $i -eq $((${#TOOLS[@]} - 1)) ]; then COMMA=""; fi
  echo "    {" >> "$OUT"
  echo "      \"tool\": \"$TOOL\"," >> "$OUT"
  echo "      \"url\": \"$URL\"," >> "$OUT"
  echo "      \"avg_response_time_seconds\": $AVG_TIME," >> "$OUT"
  echo "      \"avg_response_size_bytes\": $AVG_SIZE," >> "$OUT"
  echo "      \"http_status\": $STATUS," >> "$OUT"
  echo "      \"samples\": 5" >> "$OUT"
  echo "    }$COMMA" >> "$OUT"
done

echo "  ]" >> "$OUT"
echo "}" >> "$OUT"

echo "Saved: $OUT"
cat "$OUT"
