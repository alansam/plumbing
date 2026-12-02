#!/usr/bin/env bash

main() {
  awk '{total[$2] += $3} END{for (d in total) printf "%-12s %8d\n", d, total[d]}' $1
}

main $@

