#!/usr/bin/env bash

main() {
  # NOTE: Save `history` to $HF with `history -w` to keep it current
  local HF=~/.bash_history
  cat "$HF" | awk '{print $1}' | sort | uniq -c | sort -rn | head -n 20
}

main $@

