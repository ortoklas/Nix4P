
#!/usr/bin/env bash

set -euo pipefail

monitor=$(hyprctl monitors -j | jq -c '[.[] | select(.focused == true)][0]')
workspace_id=$(jq -r '.activeWorkspace.id' <<< "$monitor")

clients=$(hyprctl clients -j | jq -c --argjson ws "$workspace_id" '[.[] | select(.workspace.id == $ws)]')
count=$(jq 'length' <<< "$clients")

(( count > 0 )) || exit 0

all_floating=$(jq -r 'all(.[]; .floating == true)' <<< "$clients")

if [[ "$all_floating" == "true" ]]; then
    # Return all windows to tiling
    while IFS= read -r address; do
        hyprctl dispatch "hl.dsp.focus({ window = 'address:$address' })" >/dev/null
        hyprctl dispatch "hl.dsp.window.float({ window = 'address:$address', action = 'toggle' })" >/dev/null
    done < <(jq -r '.[].address' <<< "$clients")

    exit 0
fi

# Monitor geometry in logical coordinates
monitor_x=$(jq -r '.x' <<< "$monitor")
monitor_y=$(jq -r '.y' <<< "$monitor")
monitor_width=$(jq -r '.width / .scale' <<< "$monitor")
monitor_height=$(jq -r '.height / .scale' <<< "$monitor")
reserved_top=$(jq -r '.reserved[1]' <<< "$monitor")

gap=16
margin=16

cols=$(awk -v n="$count" 'BEGIN { c=1; while (c*c<n) c++; print c }')
rows=$(( (count + cols - 1) / cols ))

cell_width=$(awk -v w="$monitor_width" -v c="$cols" -v g="$gap" -v m="$margin" 'BEGIN { print int((w-2*m-(c-1)*g)/c) }')
cell_height=$(awk -v h="$monitor_height" -v r="$rows" -v g="$gap" -v m="$margin" -v t="$reserved_top" 'BEGIN { print int((h-t-2*m-(r-1)*g)/r) }')

# Float only the currently tiled windows
while IFS= read -r address; do
    hyprctl dispatch "hl.dsp.focus({ window = 'address:$address' })" >/dev/null
    hyprctl dispatch "hl.dsp.window.float({ window = 'address:$address', action = 'toggle' })" >/dev/null
done < <(jq -r '.[] | select(.floating == false) | .address' <<< "$clients")

# Arrange all workspace windows into a grid
jq -r '.[].address' <<< "$clients" |
awk -v cols="$cols" -v cw="$cell_width" -v ch="$cell_height" \
    -v gap="$gap" -v margin="$margin" -v mx="$monitor_x" \
    -v my="$monitor_y" -v top="$reserved_top" '
{
    i=NR-1
    col=i%cols
    row=int(i/cols)
    x=mx+margin+col*(cw+gap)
    y=my+top+margin+row*(ch+gap)
    print $0 "|" x "|" y
}' |
while IFS='|' read -r address x y; do
    hyprctl dispatch "hl.dsp.focus({ window = 'address:$address' })" >/dev/null
    hyprctl dispatch "hl.dsp.window.resize({ window = 'address:$address', x = '"$cell_width"', y = '"$cell_height"', relative = false })" >/dev/null
    hyprctl dispatch "hl.dsp.window.move({ window = 'address:$address', x = '"$x"', y = '"$y"', relative = false })" >/dev/null
done
