#!/usr/bin/env bash
# Vinatis Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/vinatis/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.vinatis.com/86093-bordeaux-clairet-2025-chateau-thieuley
