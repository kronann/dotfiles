#!/usr/bin/env bash
curr_workspace="$(hyprctl activeworkspace -j | jq -r ".id")"
dispatcher="$1"
shift ## The target is now in $1, not $2

if [[ -z "${dispatcher}" || "${dispatcher}" == "--help" || "${dispatcher}" == "-h" || -z "$1" ]]; then
  echo "Usage: $0 <dispatcher> <target>"
  exit 1
fi
if [[ "$1" == *"+"* || "$1" == *"-"* ]]; then ## Is this something like r+1 or -1?
  target="\"$1\"" ## $1 = workspace id since we shifted earlier.
elif [[ "$1" =~ ^[0-9]+$ ]]; then ## Is this just a number?
  target=$(((($curr_workspace - 1) / 10 ) * 10 + $1))
else
  target="\"$1\"" ## In case the target in a string, required for special workspaces.
fi

## Hyprland 0.55+ Lua config: `hyprctl dispatch DISPATCHER ARGS` (old 2-arg
## CLI form) is now parsed as a Lua expression, not a "dispatcher, args" pair
## — it must be a call to hl.dsp.*. Map the raw dispatcher names this script
## is actually called with to their Lua equivalent; fall back to the old
## 2-arg form for anything else.
case "${dispatcher}" in
  workspace)
    hyprctl dispatch "hl.dsp.focus({workspace = ${target}})"
    ;;
  movetoworkspacesilent)
    hyprctl dispatch "hl.dsp.window.move({workspace = ${target}, follow = false})"
    ;;
  *)
    hyprctl dispatch "${dispatcher}" "$1"
    ;;
esac
