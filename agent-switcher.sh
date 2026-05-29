#!/usr/bin/env zsh

# This widget toggles between 'pi' and 'opencode'
# When you type your trigger command (e.g., 'acode'), hitting Shift-Tab swaps it.

# Keep track of active agent. Default is pi.
export ACTIVE_AGENT="pi"

toggle_agent() {
  if [[ "$ACTIVE_AGENT" == "pi" ]]; then
    export ACTIVE_AGENT="opencode"
    zle -M "Switched to OpenCode (NIM: gemma-4/kimi-k2.5, Skip Perms: true)"
  else
    export ACTIVE_AGENT="pi"
    zle -M "Switched to Pi Agent (NIM: gemma-4/kimi-k2.5)"
  fi
  # Update alias dynamically
  alias agent="$ACTIVE_AGENT"
  zle reset-prompt
}

zle -N toggle_agent
# Bind to Shift-Tab
bindkey '^[[Z' toggle_agent

# Set initial alias
alias agent="pi"

echo "Agent Switcher Loaded: Hit Shift-Tab to swap between Pi Agent and OpenCode."
echo "Use the command 'agent' to launch the currently active one."
