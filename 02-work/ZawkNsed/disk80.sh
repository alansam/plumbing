#!/usr/bin/env bash

main() {
  df -h | awk 'NR > 1 && $5 + 0 > 80'
}

main $@

