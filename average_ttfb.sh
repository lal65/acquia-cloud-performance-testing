#!/bin/bash

# Disclaimer: AI was used to assist creating this script.

# Check if URL is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <URL>"
  exit 1
fi

URL="$1"
total_time=0

# Perform 50 curl requests
for i in {1..50}; do
  ttfb=$(curl -o /dev/null -s -w "%{time_starttransfer}\n" -b "SSESS-test=1" "$URL")
  total_time=$(echo "$total_time + $ttfb" | bc)
done

# Calculate average
average=$(echo "scale=3; $total_time / 50" | bc)
echo "Average Time to First Byte (TTFB): $average seconds"