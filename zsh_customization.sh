#!/bin/zsh
# Prompt, ZLE & Completions — PROMPT, vcs_info, widgets, compdef

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

cd /tmp/zsh_prompt_demo

echo "=== Prompt, ZLE & Completions ==="
echo ""

# Basic PROMPT
echo "--- Basic PROMPT ---"
PROMPT='%n@%m %~ %# '
info "PROMPT='%n@%m %~ %# '"
info "Rendered:"
print -P "  $PROMPT"
echo ""
PROMPT='%F{cyan}%n%f@%F{green}%m%f %F{blue}%~%f %# '
info "With colors:"
print -P "  $PROMPT"
echo ""

# vcs_info
echo "--- vcs_info ---"
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats '%F{yellow}(%b)%f'
zstyle ':vcs_info:git:*' actionformats '%F{red}(%b|%a)%f'
vcs_info
info "zstyle formats: '%F{yellow}(%b)%f'"
info "Branch info:"
print -P "  ${vcs_info_msg_0_}"
echo ""

# RPROMPT
echo "--- RPROMPT ---"
RPROMPT='%F{240}%*%f'
info "RPROMPT='%F{240}%*%f' (current time, dim)"
info "Rendered:"
print -P "  $RPROMPT"
echo ""
info "Conditional exit code:"
print -P "  Success: %(?,%F{green}ok%f,%F{red}FAIL%f)"
echo ""

# ZLE widgets
echo "--- ZLE Widgets ---"
info "Widget lists — bindkey -l:"
bindkey -l | head -5
echo ""
info "Available widgets — zle -la:"
zle -la | head -10
echo ""
info "Custom widget pattern:"
echo "  my-widget() { BUFFER=\"ls -la\"; zle accept-line }"
echo "  zle -N my-widget"
echo "  bindkey '^X^L' my-widget"
echo ""

# Custom completion
echo "--- Custom Completion ---"
autoload -Uz compinit && compinit -u 2>/dev/null
_greet() {
    _arguments '1:command:(hello bye thanks)' '2:name:(Alice Bob Carol)'
}
compdef _greet greet
info "Completion function _greet defined"
info "compdef _greet greet — linked to command"
info "Verify: \$_comps[greet] = $_comps[greet]"
echo ""

# Production prompt
echo "--- Production Prompt ---"
vcs_info
PROMPT="%F{cyan}%n%f %F{blue}%~%f ${vcs_info_msg_0_} %(?,%F{green}\$%f,%F{red}\$%f) "
RPROMPT='%F{240}%D{%H:%M}%f'
info "Full prompt: user + dir + git branch + exit code"
info "RPROMPT: timestamp"
print -P "  $PROMPT"
print -P "  Right: $RPROMPT"

success "Prompt, ZLE & completions complete"

