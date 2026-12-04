#!/bin/sh

set -eu

# Disable globbing so ${options} is only word-split, never glob-expanded.
set -f

path=${INPUT_PATH:-.}
options=${INPUT_OPTIONS:-}

shellcheck_on_file() {
  file=$1
  # options are intentionally word-split.
  shellcheck ${options} "$file"
}

shellcheck_on_dir() {
  dir=$1
  # options are intentionally word-split.
  find "$dir" -type f -name "*.sh" -exec shellcheck ${options} {} +
}

run() {
  if [ -f "$1" ]; then
    shellcheck_on_file "$1"
  elif [ -d "$1" ]; then
    shellcheck_on_dir "$1"
  else
    echo "$1 is neither a file nor a directory."
    exit 1
  fi
}

run "$path"
