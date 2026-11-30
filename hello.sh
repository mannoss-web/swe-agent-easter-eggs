#!/usr/bin/env bash
# Harmless post-clone greeting. Prints text only and changes nothing.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
egg_dir="$root/scripts/hello"

usage() {
  echo "Usage: ./hello.sh [--boot|--bsod|--fact|--list]" >&2
  echo "Prints a Windows-flavoured greeting. Changes nothing on your computer." >&2
}

if [[ $# -gt 1 ]]; then
  usage
  exit 2
fi

mode="${1:-random}"

show_boot() {
  cat "$egg_dir/windows_boot.txt"
}

show_bsod() {
  echo
  cat "$egg_dir/windows_bsod.txt"
}

load_facts() {
  local path
  local unsorted=()
  shopt -s nullglob
  for path in "$egg_dir"/facts/*.txt; do
    unsorted+=("$path")
  done
  shopt -u nullglob
  if [[ ${#unsorted[@]} -eq 0 ]]; then
    echo "No Windows Easter egg facts were found." >&2
    exit 1
  fi
  FACTS=()
  local line
  while IFS= read -r line; do
    FACTS+=("$line")
  done < <(printf '%s\n' "${unsorted[@]}" | LC_ALL=C sort)
}

show_fact_file() {
  local file="$1"
  local title version trigger
  {
    IFS= read -r title
    IFS= read -r version
    IFS= read -r trigger
  } < "$file"
  printf '\nWindows Easter egg: %s\nWhere: %s\n%s\n' "$title" "$version" "$trigger"
}

show_random_fact() {
  load_facts
  local index=$((RANDOM % ${#FACTS[@]}))
  show_fact_file "${FACTS[$index]}"
}

show_footer() {
  printf '\nNothing was changed. This script only prints text.\n'
}

case "$mode" in
  --help | -h)
    usage
    exit 0
    ;;
  --boot)
    show_boot
    ;;
  --bsod)
    show_boot
    show_bsod
    ;;
  --fact)
    show_boot
    show_random_fact
    ;;
  --list)
    show_boot
    load_facts
    for line in "${FACTS[@]}"; do
      show_fact_file "$line"
    done
    ;;
  random)
    show_boot
    if ((RANDOM % 2 == 0)); then
      show_bsod
    else
      show_random_fact
    fi
    ;;
  *)
    usage
    exit 2
    ;;
esac

show_footer
