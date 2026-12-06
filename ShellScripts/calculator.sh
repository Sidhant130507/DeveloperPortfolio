#!/usr/bin/env bash
set -euo pipefail
read -r -p "Enter first number: " a
read -r -p "Enter operator (+, -, *, /): " op
read -r -p "Enter second number: " b

if ! [[ "$a" =~ ^-?[0-9]+([.][0-9]+)?$ && "$b" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
  echo "Please enter valid numbers."
  exit 1
fi

case "$op" in
  +) awk -v x="$a" -v y="$b" 'BEGIN { print "Result:", x+y }' ;;
  -) awk -v x="$a" -v y="$b" 'BEGIN { print "Result:", x-y }' ;;
  '*') awk -v x="$a" -v y="$b" 'BEGIN { print "Result:", x*y }' ;;
  /)
    if awk -v y="$b" 'BEGIN { exit (y == 0) ? 0 : 1 }'; then
      echo "Cannot divide by zero."
      exit 1
    fi
    awk -v x="$a" -v y="$b" 'BEGIN { print "Result:", x/y }'
    ;;
  *) echo "Unsupported operator."; exit 1 ;;
esac
