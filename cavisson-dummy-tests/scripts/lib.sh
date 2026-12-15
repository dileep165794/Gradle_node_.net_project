#!/bin/sh
# Tiny test helper: records results and writes a JUnit XML file. Needs only sh.
# usage: . scripts/lib.sh; start_suite NAME OUTDIR; check "name" command...; finish_suite
start_suite() { SUITE="$1"; OUT="$2"; mkdir -p "$OUT"; CASES=""; TOTAL=0; FAILED=0; }
check() {
  name="$1"; shift
  TOTAL=$((TOTAL+1))
  if "$@" >/dev/null 2>&1; then
    echo "PASS  $name"; CASES="$CASES<testcase classname=\"$SUITE\" name=\"$name\"/>"
  else
    echo "FAIL  $name"; FAILED=$((FAILED+1))
    CASES="$CASES<testcase classname=\"$SUITE\" name=\"$name\"><failure message=\"check failed\"/></testcase>"
  fi
}
finish_suite() {
  printf '<?xml version="1.0"?><testsuite name="%s" tests="%s" failures="%s">%s</testsuite>\n' \
    "$SUITE" "$TOTAL" "$FAILED" "$CASES" > "$OUT/TEST-$SUITE.xml"
  echo "$SUITE: $((TOTAL-FAILED))/$TOTAL passed -> $OUT/TEST-$SUITE.xml"
  [ "$FAILED" -eq 0 ]
}
