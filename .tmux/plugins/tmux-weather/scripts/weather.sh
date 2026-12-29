#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$CURRENT_DIR/helpers.sh"

get_weather() {
  local location=$(get_tmux_option "@tmux-weather-location" "Berlin")
  local format=$(get_tmux_option "@tmux-weather-format" "%c+%t+%w")
  local units=$(get_tmux_option "@tmux-weather-units" "m")

  if [ "$units" != "m" ] && [ "$units" != "u" ]; then
    units="m"
  fi

  local response
  response=$(curl -sf --max-time 5 "https://wttr.in/$location?$units&format=$format") || return 1
  [ -n "$response" ] || return 1
  echo "$response" | sed "s/[[:space:]]km/km/g"
}

main() {
  local update_interval=$((60 * $(get_tmux_option "@tmux-weather-interval" 15)))
  local current_time=$(date "+%s")
  local previous_update=$(get_tmux_option "@weather-previous-update-time")
  local delta=$((current_time - previous_update))

  if [ -z "$previous_update" ] || [ $delta -ge $update_interval ]; then
    local value
    if value=$(get_weather); then
      $(set_tmux_option "@weather-previous-update-time" "$current_time")
      $(set_tmux_option "@weather-previous-value" "$value")
    else
      # keep the previous value and retry in a minute
      $(set_tmux_option "@weather-previous-update-time" "$((current_time - update_interval + 60))")
    fi
  fi

  echo -n $(get_tmux_option "@weather-previous-value")
}

main
