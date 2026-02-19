# Zsh Shell Tutorial — Lesson 30: Advanced Zsh Features (Series Finale)

Source code for [Zsh Shell Tutorial #30](https://youtube.com/@codegiz) — the final lesson in the 30-part series.

## Scripts

| Script | Description |
|--------|-------------|
| `setup_demo.sh` | Creates demo file tree with varied types, sizes, timestamps, symlinks, and a Git repo |
| `zsh_globbing.sh` | Extended globs, file-type qualifiers, size/time qualifiers, sorting, negation |
| `zsh_expansion.sh` | Brace sequences, cross products, parameter flags, split/join, setopt options |
| `zsh_customization.sh` | PROMPT/RPROMPT, vcs_info, ZLE widgets, custom completions, production prompt |

## Usage

```bash
# 1. Run setup to create demo environment
chmod +x *.sh
./setup_demo.sh

# 2. Run any demo script
./zsh_globbing.sh
./zsh_expansion.sh
./zsh_customization.sh
```

## Topics Covered

### Globbing & Qualifiers
- `**/*.sh` — recursive glob matching
- `*(.)` — regular files only
- `*(/)` — directories only
- `*(@)` — symlinks only
- `*(Lk+10)` — files larger than 10KB
- `*(mh-24)` — modified in last 24 hours
- `*(.om[1,3])` — 3 newest files, sorted
- `^*.log(.)` — negation (all except .log)

### Expansion & Parameters
- `{1..10}` — brace sequence expansion
- `{web,api}_{prod,staging}` — cross product expansion
- `${(U)var}` — uppercase parameter flag
- `${(s/:/)PATH}` — split on delimiter
- `${(j/,/)arr}` — join array with delimiter
- `setopt NO_CASE_GLOB` — case-insensitive matching
- `setopt NULL_GLOB` — no error for empty matches

### Prompt, ZLE & Completions
- `print -P '%n@%m %~'` — render prompt escapes
- `autoload -Uz vcs_info` — load Git branch info
- `zstyle ':vcs_info:git:*' formats '(%b)'` — configure branch format
- `RPROMPT='%*'` — right-side prompt with time
- `bindkey` / `zle -N` — create custom key bindings
- `compdef _greet greet` — custom tab completion

## Series Complete

This is Lesson 30, the final lesson in the Zsh Shell Tutorial series. 30 lessons from basic navigation to advanced features — you are a Zsh pro!

Taught by CelesteAI
