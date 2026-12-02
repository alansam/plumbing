#!/usr/bin/awk -f

BEGIN {
  printf "A %-12s %8s\n", "Group", "Totals"
  printf "B %-12s %8s\n", "------------", "--------"
}

{
  total[$2] += $3
}

END {
  for (d in total)
    printf "C %-12s %8d\n", d, total[d]
}

