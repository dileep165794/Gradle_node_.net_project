add() { echo $(($1 + $2)); }
multiply() { echo $(($1 * $2)); }
is_even() { [ $(($1 % 2)) -eq 0 ]; }
