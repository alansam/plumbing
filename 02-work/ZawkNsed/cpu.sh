#!/usr/bin/env bash

main() {
  ps aux | awk 'NR == 1 {printf "%-20s %6s %6s %s\n", $1, $2, $3, $11}'
  ps aux | awk '$3 > 10 {printf "%-20s %6d %6.2f %s\n", $1, $2, $3, $11}'
}

main $@

