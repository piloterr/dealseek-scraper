#!/usr/bin/env bash
# DealSeek Deal API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./deal.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/dealseek/deal" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://dealseek.com/dp/B0GWFGPMQ4
