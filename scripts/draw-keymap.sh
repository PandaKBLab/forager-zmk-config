#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

shield_dir=boards/shields/forager
output_dir=docs/keymap
config="$output_dir/keymap-drawer.yaml"
temp_dir=$(mktemp -d)
trap 'rm -f -- "$temp_dir"/forager.yaml "$temp_dir"/{base,arrows,numbers,functions,media,system,combos}.svg; rmdir -- "$temp_dir"' EXIT

keymap -c "$config" parse -z "$shield_dir/forager.keymap" -o "$temp_dir/forager.yaml"

draw_layer() {
  local filename=$1
  local name=$2

  keymap -c "$config" draw \
    --dts-layout "$shield_dir/forager.dtsi" \
    --output "$temp_dir/$filename.svg" \
    "$temp_dir/forager.yaml" \
    --keys-only --select-layers "$name"
}

draw_layer base 'Base (QWERTY)'
draw_layer arrows 'Arrows + Braces'
draw_layer numbers 'Numbers + Symbols'
draw_layer functions 'Functions + BT'
draw_layer media 'Media + Mouse'
draw_layer system System

keymap -c "$config" draw \
  --dts-layout "$shield_dir/forager.dtsi" \
  --output "$temp_dir/combos.svg" \
  "$temp_dir/forager.yaml" \
  --combos-only

mv -- "$temp_dir"/{base,arrows,numbers,functions,media,system,combos}.svg "$output_dir/"
