#!/bin/bash
source utils/colors.sh

DEVICE="${1:-}"

URL=$(curl -s "https://download.lineageos.org/api/v1/${DEVICE}/nightly/1" \
  | jq -r '.response[0].url')
if [[ -z "$URL" || "$URL" == "null" ]]; then
  cecho RED "No download URL found for device '${DEVICE}'" >&2
  exit 1
fi

FILENAME=$(basename "$URL")

# Remove any cached LineageOS zip for this device that doesn't match the latest filename
find . -maxdepth 1 -name "lineage-*-${DEVICE}*.zip" ! -name "$FILENAME" -exec rm -f {} +

if [[ -f "$FILENAME" ]]; then
  cecho GREEN "Latest Lineage OS ($FILENAME) already exists in cache."
  exit 0
fi

cecho YELLOW "Attempting to download Lineage OS for '${DEVICE}'..."

if ! wget -c "$URL"; then
  cecho RED "Download failed for URL: $URL" >&2
  exit 1
fi

cecho GREEN "Lineage OS for '${DEVICE}' downloaded successfully."