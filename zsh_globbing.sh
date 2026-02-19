#!/bin/zsh
# Globbing & Qualifiers — extended globs, file-type, size, time, sorting

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

cd /tmp/zsh_advanced_demo
setopt EXTENDED_GLOB

echo "=== Globbing & Qualifiers ==="
echo ""

# Extended glob basics
echo "--- Recursive Glob ---"
info "All .sh files recursively:"
print -l **/*.sh
echo ""

echo "--- Multi-Extension Glob ---"
info "All .sh and .py files:"
print -l **/*.{sh,py}
echo ""

# File-type qualifiers
echo "--- File-Type Qualifiers ---"
info "Regular files only — *(.):" 
print -l *(.)
echo ""
info "Directories only — *(/):" 
print -l *(/)
echo ""
info "Symlinks only — *(@):" 
print -l *(@)
echo ""

# Size qualifiers
echo "--- Size Qualifiers ---"
info "Files larger than 10KB — **/*(Lk+10):"
print -l **/*(Lk+10)
echo ""
info "Files smaller than 1KB — **/*(Lk-1):"
print -l **/*(Lk-1) | head -8
echo ""

# Time qualifiers
echo "--- Time Qualifiers ---"
info "Modified in last 24 hours — **/*(mh-24):"
print -l **/*(mh-24) | head -5
echo ""
info "Older than 7 days — **/*(m+7):"
print -l **/*(m+7)
echo ""

# Sorting and limiting
echo "--- Sorting & Limiting ---"
info "Newest files first — **/*(om):"
print -l **/*(.om) | head -5
echo ""
info "3 newest files — **/*(.om[1,3]):"
print -l **/*(.om[1,3])
echo ""

# Negation
echo "--- Negation ---"
info "All except .log — ^*.log(.):"
print -l ^*.log(.) | head -6
echo ""
info "All except .bak — *~*.bak:"
print -l *~*.bak(.) | head -6

success "Globbing & qualifiers complete"

