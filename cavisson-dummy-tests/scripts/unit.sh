#!/bin/sh
# Unit tests of the small functions in src/calc.sh. Set FORCE_FAIL=1 to see a failing run.
cd "$(dirname "$0")/.." || exit 1
. scripts/lib.sh
. src/calc.sh
start_suite unit reports/unit
check "add 2+3=5"        [ "$(add 2 3)" = "5" ]
check "multiply 4*5=20"  [ "$(multiply 4 5)" = "20" ]
check "is_even 8"        is_even 8
check "is_even 7 is false" sh -c '! . src/calc.sh; ! is_even 7'
[ "$FORCE_FAIL" = "1" ] && check "forced failure" [ 1 = 2 ]
finish_suite
