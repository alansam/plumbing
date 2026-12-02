#!/usr/bin/awk -f

BEGIN {
  printf "%03d: %-10s %8s\n", NR, "Name", "Salary"
}

{
  printf "%03d: %-10s %8d\n", NR, $1, $3
}

END {
  print "Done"
}

