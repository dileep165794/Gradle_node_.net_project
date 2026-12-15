# needs calc.sh to be sourced first (scripts do that)
greet() { echo "Hello $1, total=$(add "$2" "$3")"; }
