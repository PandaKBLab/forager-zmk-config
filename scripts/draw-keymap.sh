#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

shield_dir=boards/shields/forager
output_dir=docs/keymap
config="$output_dir/keymap-drawer.yaml"
temp_dir=$(mktemp -d)
trap 'rm -f -- "$temp_dir"/forager.yaml "$temp_dir"/{base,navigation,symbols,adjust}.svg; rmdir -- "$temp_dir"' EXIT

keymap -c "$config" parse -z "$shield_dir/forager.keymap" -o "$temp_dir/forager.yaml"

draw_layer() {
  local filename=$1
  local name=$2

  keymap -c "$config" draw \
    --dts-layout "$shield_dir/forager.dtsi" \
    --output "$temp_dir/$filename.svg" \
    "$temp_dir/forager.yaml" \
    --select-layers "$name"
}

draw_layer base 'Base (Colemak-DH)'
draw_layer navigation Navigation
draw_layer symbols Symbols
draw_layer adjust Adjust

mv -- "$temp_dir"/{base,navigation,symbols,adjust}.svg "$output_dir/"
