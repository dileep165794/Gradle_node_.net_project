#!/bin/sh
# API test against $BASE_URL (the step sets it). Needs curl.
cd "$(dirname "$0")/.." || exit 1
. scripts/lib.sh
[ -n "$BASE_URL" ] || { echo "BASE_URL is empty"; exit 2; }
command -v curl >/dev/null || { echo "curl is not installed on this agent"; exit 127; }
code() { curl -s -o /dev/null -w '%{http_code}' --max-time 15 "$BASE_URL$1"; }
start_suite api reports/api
check "GET ${API_PATH:-/login} returns 200"  [ "$(code "${API_PATH:-/login}")" = "200" ]
check "unknown path returns 404"             [ "$(code /no-such-page-xyz)" = "404" ]
check "response time under 5s"               curl -s -o /dev/null --max-time 5 "$BASE_URL${API_PATH:-/login}"
finish_suite
