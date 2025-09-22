#!/bin/bash

# Disclaimer: AI was used to assist creating this script.

# Usage: ./login_and_ttfb.sh https://example.com your_password

BASE_URL="$1"
PASSWORD="$2"
LOGIN_URL="$BASE_URL/user/login"
COOKIE_JAR=$(mktemp)

# Step 1: Fetch the login page and extract CSRF token
LOGIN_PAGE=$(curl -s -c "$COOKIE_JAR" "$LOGIN_URL")
CSRF_TOKEN=$(echo "$LOGIN_PAGE" | grep -oP 'name="form_build_id" value="\K[^"]+')

# Step 2: Submit login form with username 'admin' and extracted CSRF token
curl -s -b "$COOKIE_JAR" -c "$COOKIE_JAR" -X POST "$LOGIN_URL"      -d "name=admin"      -d "pass=$PASSWORD"      -d "form_id=user_login_form"      -d "form_build_id=$CSRF_TOKEN" > /dev/null

# Step 3: Extract SSESS cookie
SSESS_COOKIE=$(grep -oP 'SSESS[^\t]+' "$COOKIE_JAR" | head -n 1)
COOKIE_VALUE=$(grep "$SSESS_COOKIE" "$COOKIE_JAR" | awk '{print $NF}')

# Step 4: Perform 50 curl requests with the SSESS cookie and measure TTFB
TOTAL_TTFB=0
for i in {1..50}; do
    TTFB=$(curl -s -o /dev/null -w "%{time_starttransfer}\n" -b "$SSESS_COOKIE=$COOKIE_VALUE" "$BASE_URL")
    TOTAL_TTFB=$(echo "$TOTAL_TTFB + $TTFB" | bc)
done

# Step 5: Calculate and display average TTFB
AVERAGE_TTFB=$(echo "scale=3; $TOTAL_TTFB / 50" | bc)
echo "Average Time to First Byte (TTFB): $AVERAGE_TTFB seconds"

# Cleanup
rm "$COOKIE_JAR"