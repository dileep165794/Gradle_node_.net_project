#!/bin/sh
# "UI" test without a browser: fetch the page and check its content. Needs curl.
[ -n "$BASE_URL" ] || { echo "BASE_URL is empty"; exit 2; }
command -v curl >/dev/null || { echo "curl is not installed on this agent"; exit 127; }
echo "framework=$E2E_FRAMEWORK url=$BASE_URL"
page=$(curl -s --max-time 15 "$BASE_URL${E2E_PATH:-/login}")
echo "$page" | grep -qi "${E2E_TEXT:-jenkins}" && echo "PASS page contains '${E2E_TEXT:-jenkins}'" || { echo "FAIL page does not contain '${E2E_TEXT:-jenkins}'"; exit 1; }
