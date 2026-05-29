#!/usr/bin/env zsh

# Default permission state
export AGENT_SKIP_PERMS=true
_pi_env_file="/Users/s3nik/Desktop/pi-config/.env.local"

_pi_load_env() {
  [[ -f "$_pi_env_file" ]] || return 0
  set -a
  source "$_pi_env_file"
  set +a

  if [[ -n "${NIM_API_KEY:-}" ]]; then
    export OPENAI_API_KEY="$NIM_API_KEY"
  fi
}

toggle_perms() {
  if [[ "$AGENT_SKIP_PERMS" == "true" ]]; then
    export AGENT_SKIP_PERMS=false
    zle -M "Agent Permissions: SAFE MODE (Prompts Enabled)"
  else
    export AGENT_SKIP_PERMS=true
    zle -M "Agent Permissions: DANGEROUS MODE (Skipping Permissions)"
  fi
  zle reset-prompt
}

zle -N toggle_perms
# Bind Ctrl+Y to toggle permissions mode (Shift-Tab conflicts with Pi's thinking level)
bindkey '^Y' toggle_perms

opencode() {
  _pi_load_env

  local yolo=false
  if [[ "$AGENT_SKIP_PERMS" == "true" ]]; then
    yolo=true
  fi

  if (( $# > 0 )) && [[ -d "$1" ]]; then
    OPENCODE_YOLO="$yolo" command opencode "$@"
  else
    OPENCODE_YOLO="$yolo" command opencode "$PWD" "$@"
  fi
}

pi() {
  _pi_load_env

  if (( $# > 0 )) && [[ -d "$1" ]]; then
    command pi "$@"
  else
    command pi "$PWD" "$@"
  fi
}

echo "Permissions Toggler Loaded: Hit Ctrl+Y to swap between SAFE mode and DANGEROUS mode for OpenCode."
