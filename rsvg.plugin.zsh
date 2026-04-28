#!/bin/zsh

# rsvg-convert Oh My Zsh Plugin

# ------------------------------------------------------------------------------
# Functions
# ------------------------------------------------------------------------------

# Help function
rsvg_help() {
  cat <<EOF
rsvg-convert Oh My Zsh Plugin - Usage:

  rsvg_help                Display this help message.
  rsvg_png <file> [flags]  Convert SVG to PNG (standard DPI).
  rsvg_dpi <file> [dpi]    Convert SVG to PNG with specified DPI (defaults to 300).
  rsvg_batch <dir>         Batch convert all SVGs in a directory.

Examples:
  rsvg_png icon.svg --background-color=white
  rsvg_dpi logo.svg 150
  rsvg_dpi logo.svg       # Defaults to 300 DPI
  rsvg_batch ./assets/

Requirements: rsvg-convert must be installed.
EOF
}

# PNG conversion function (standard DPI)
rsvg_png() {
  if [[ -z "$1" ]]; then
    echo "Error: No input file provided."
    echo "Usage: rsvg_png <file> [extra_flags]"
    return 1
  fi

  local input="$1"
  shift
  local output="${input%.*}.png"

  if [[ ! -f "$input" ]]; then
    echo "Error: File '$input' not found."
    return 1
  fi

  rsvg-convert "$input" "$@" --output="$output"
}

# DPI conversion function
rsvg_dpi() {
  if [[ -z "$1" ]]; then
    echo "Error: No input file provided."
    echo "Usage: rsvg_dpi <file> [dpi] [extra_flags]"
    return 1
  fi

  local input="$1"
  local dpi=""
  local extra_args=()

  # Check if the second argument is a number (the DPI)
  if [[ -n "$2" && "$2" =~ ^[0-9]+$ ]]; then
    dpi="$2"
    shift 2
    extra_args=("$@")
  else
    dpi="300"
    extra_args=("$@")
  fi

  local output="${input%.*}_dpi${dpi}.png"

  if [[ ! -f "$input" ]]; then
    echo "Error: File '$input' not found."
    return 1
  fi

  rsvg-convert "$input" "${extra_args[@]}" --dpi-x="$dpi" --dpi-y="$dpi" --output="$output"
}

# Batch conversion function
rsvg_batch() {
  local target_dir="${1:-.}"

  if [[ ! -d "$target_dir" ]]; then
    echo "Error: Directory '$target_dir' not found."
    return 1
  fi

  echo "Batch converting SVGs in $target_dir..."
  for svg in "$target_dir"/*.svg(N); do
    local output="${svg%.*}.png"
    echo "Converting $svg -> $output"
    rsvg-convert "$svg" --output="$output"
  done
}

# ------------------------------------------------------------------------------
# Autocompletion
# ------------------------------------------------------------------------------

# Attempt to load rsvg-convert completions if they exist
if command -v rsvg-convert &> /dev/null; then
    : 
fi
