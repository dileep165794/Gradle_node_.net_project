#!/bin/sh
# Integration test: two modules working together + the environment the step passes in.
cd "$(dirname "$0")/.." || exit 1
. scripts/lib.sh
. src/calc.sh
. src/greeter.sh
start_suite integration reports/integration
check "greeter uses calc"                 [ "$(greet Bob 2 3)" = "Hello Bob, total=5" ]
check "CAVISSON_ENVIRONMENT is set"       [ -n "$CAVISSON_ENVIRONMENT" ]
check "CAVISSON_ENVIRONMENT_ID is set"    [ -n "$CAVISSON_ENVIRONMENT_ID" ]
echo "environment: $CAVISSON_ENVIRONMENT (id $CAVISSON_ENVIRONMENT_ID)"
finish_suite
