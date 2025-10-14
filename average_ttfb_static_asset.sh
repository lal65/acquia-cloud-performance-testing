#!/bin/bash

# Disclaimer: AI was used to assist creating this script.

# Example URI: https://*.worldcampus.psu.edu/sites/default/files/2018-12/1920x840_pillars_hp.jpg
# Check if URL is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <URL>"
  exit 1
fi

URL="$1"
start_time="$(date +%s)"
total_time=0

# Perform 50 curl requests
for i in {1..50}; do
  ttfb=$(curl -o /dev/null -s -w "%{time_starttransfer}\n" -b "NO_CACHE=1" "$URL?start_time=$start_time&request=$i")
  total_time=$(echo "$total_time + $ttfb" | bc)
done

# Calculate average
average=$(echo "scale=3; $total_time / 50" | bc)
echo "Average Time to First Byte (TTFB): $average seconds"