#!/usr/bin/env bash
# Extract readable content from a URL using web_fetch or curl+readability
# Usage: extract_url.sh <url> [output_file]
#
# This script is a fallback for URL extraction. The agent should prefer
# using web_fetch tool directly. This script handles edge cases.

set -euo pipefail

URL="${1:?Usage: extract_url.sh <url> [output_file]}"
OUTPUT="${2:-/dev/stdout}"

# Try curl + basic text extraction
curl -sL --max-time 30 \
  -H "User-Agent: Mozilla/5.0 (compatible; ContentBot/1.0)" \
  "$URL" | \
  sed -e 's/<script[^>]*>.*<\/script>//g' \
      -e 's/<style[^>]*>.*<\/style>//g' \
      -e 's/<[^>]*>//g' \
      -e '/^$/d' \
      -e 's/^[[:space:]]*//' | \
  head -500 > "$OUTPUT"

echo "Extracted content from: $URL" >&2
