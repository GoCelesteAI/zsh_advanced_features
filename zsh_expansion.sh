#!/bin/zsh
# Expansion & Parameters — brace sequences, parameter flags, splitting, setopt

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

cd /tmp/zsh_advanced_demo

echo "=== Expansion & Parameters ==="
echo ""

# Brace sequences
echo "--- Brace Sequences ---"
info "Number range: {1..10}"
echo {1..10}
info "Letter range: {a..f}"
echo {a..f}
info "Zero-padded: {01..05}"
echo {01..05}
info "Step sequence: {1..20..4}"
echo {1..20..4}
echo ""

# Brace combinations
echo "--- Brace Combinations ---"
info "Cross product: {web,api,db}_{prod,staging}"
echo {web,api,db}_{prod,staging}
info "Quick backup: cp file{,.bak}"
echo "cp config/app.json{,.bak}"
info "Create dirs: mkdir -p project/{src,tests,docs}"
echo "mkdir -p project/{src,tests,docs}"
echo ""

# Parameter expansion flags
echo "--- Parameter Flags ---"
var="hello world"
info "Original: $var"
info "Uppercase \${(U)var}: ${(U)var}"
info "Lowercase \${(L)var}: ${(L)var}"
info "Capitalize \${(C)var}: ${(C)var}"
info "Length \${#var}: ${#var}"
echo ""

# Splitting and joining
echo "--- Split & Join ---"
sample_path="/usr/local/bin:/usr/bin:/bin"
info "Split path on colon — \${(s/:/)var}:"
parts=(${(s/:/)sample_path})
for p in $parts; do echo "  $p"; done
echo ""
arr=(one two three four)
info "Join array with comma — \${(j/,/)arr}:"
echo "  ${(j/,/)arr}"
info "Word count — \${#arr}:"
echo "  ${#arr} words"
echo ""

# Setopt options
echo "--- Setopt Options ---"
setopt NO_CASE_GLOB
info "NO_CASE_GLOB enabled — *.SH now matches .sh files:"
print -l src/*.SH
unsetopt NO_CASE_GLOB
echo ""
setopt NULL_GLOB
info "NULL_GLOB — *.xyz returns empty, no error:"
result=(*.xyz)
echo "  Result: '${result[*]}' (empty, no error)"
unsetopt NULL_GLOB
echo ""

# Practical: bulk rename pattern
echo "--- Practical: Bulk Rename ---"
info "Rename .txt to _backup.txt:"
for f in report_*.txt; do
    echo "  mv $f  ${f:r}_backup.${f:e}"
done

success "Expansion & parameters complete"

