#!/bin/zsh
# Setup demo environment for Lesson 30: Advanced Zsh Features
# This script creates ALL demo artifacts — demo scripts never create files

set -e

echo "Setting up Lesson 30 demo environment..."

# --- Clean up previous runs ---
rm -rf /tmp/zsh_advanced_demo /tmp/zsh_prompt_demo
echo "  Cleaned up previous demo data"

# --- 1. Create file tree for globbing demos ---
mkdir -p /tmp/zsh_advanced_demo/{src,tests,docs,logs,config}

# Shell scripts
cat > /tmp/zsh_advanced_demo/src/app.sh << 'SH'
#!/bin/zsh
echo "Main application"
SH

cat > /tmp/zsh_advanced_demo/src/utils.sh << 'SH'
#!/bin/zsh
echo "Utility functions"
SH

cat > /tmp/zsh_advanced_demo/src/deploy.sh << 'SH'
#!/bin/zsh
echo "Deploy script"
SH

cat > /tmp/zsh_advanced_demo/tests/test_app.sh << 'SH'
#!/bin/zsh
echo "Running tests..."
SH

cat > /tmp/zsh_advanced_demo/tests/test_utils.sh << 'SH'
#!/bin/zsh
echo "Testing utilities..."
SH

# Python files
cat > /tmp/zsh_advanced_demo/src/server.py << 'PY'
#!/usr/bin/env python3
print("Server running")
PY

cat > /tmp/zsh_advanced_demo/tests/test_server.py << 'PY'
#!/usr/bin/env python3
print("Testing server")
PY

# Text and markdown files
echo "Project notes and documentation." > /tmp/zsh_advanced_demo/docs/guide.md
echo "API reference documentation." > /tmp/zsh_advanced_demo/docs/api.md
echo "Quick start instructions." > /tmp/zsh_advanced_demo/docs/quickstart.txt
echo "Meeting notes from standup." > /tmp/zsh_advanced_demo/docs/notes.txt

# Config files
echo '{ "port": 3000, "debug": false }' > /tmp/zsh_advanced_demo/config/app.json
echo '{ "host": "localhost", "pool": 5 }' > /tmp/zsh_advanced_demo/config/db.json

# Log and backup files
echo "2025-02-01 INFO: App started" > /tmp/zsh_advanced_demo/logs/app.log
echo "2025-02-01 ERROR: Connection timeout" > /tmp/zsh_advanced_demo/logs/error.log
echo "Old configuration backup" > /tmp/zsh_advanced_demo/config/app.json.bak
echo "Old deploy script backup" > /tmp/zsh_advanced_demo/src/deploy.sh.bak

# Root-level files
echo "# Advanced Zsh Demo" > /tmp/zsh_advanced_demo/README.md
echo "TODO: finish refactoring" > /tmp/zsh_advanced_demo/TODO.txt

echo "  File tree created (20+ files)"

# --- 2. Create files with different sizes ---
# Small files (~100 bytes) — already done above
# Medium files (~15KB)
head -c 15000 /dev/urandom | base64 > /tmp/zsh_advanced_demo/docs/report.txt
head -c 12000 /dev/urandom | base64 > /tmp/zsh_advanced_demo/logs/access.log
# Large files (~200KB)
head -c 200000 /dev/urandom | base64 > /tmp/zsh_advanced_demo/logs/full_debug.log

echo "  Files with varied sizes created (100B to 200KB)"

# --- 3. Set different timestamps ---
# Files modified today — leave as is (default)
# Files modified 3 days ago
touch -t $(date -v-3d +%Y%m%d%H%M) /tmp/zsh_advanced_demo/docs/notes.txt
touch -t $(date -v-3d +%Y%m%d%H%M) /tmp/zsh_advanced_demo/logs/app.log
touch -t $(date -v-3d +%Y%m%d%H%M) /tmp/zsh_advanced_demo/config/app.json.bak
# Files modified 2 weeks ago
touch -t $(date -v-14d +%Y%m%d%H%M) /tmp/zsh_advanced_demo/docs/quickstart.txt
touch -t $(date -v-14d +%Y%m%d%H%M) /tmp/zsh_advanced_demo/logs/error.log
touch -t $(date -v-14d +%Y%m%d%H%M) /tmp/zsh_advanced_demo/src/deploy.sh.bak

echo "  Timestamps set (today, 3 days ago, 2 weeks ago)"

# --- 4. Create symlinks ---
ln -s src/app.sh /tmp/zsh_advanced_demo/current_app
ln -s docs/guide.md /tmp/zsh_advanced_demo/latest_docs

echo "  Symlinks created"

# --- 5. Create text files for brace expansion rename demo ---
touch /tmp/zsh_advanced_demo/{report_jan,report_feb,report_mar}.txt

echo "  Brace expansion demo files created"

# --- 6. Create git repo for vcs_info/prompt demo ---
mkdir -p /tmp/zsh_prompt_demo
cd /tmp/zsh_prompt_demo
git init -b main --quiet
git config user.name "Demo User"
git config user.email "demo@example.com"

echo "# Prompt Demo" > README.md
git add README.md
git commit -m "Initial commit" --quiet

echo "app code" > app.sh
git add app.sh
git commit -m "Add app" --quiet

git checkout -b feature/new-ui --quiet
echo "ui code" > ui.sh
git add ui.sh
git commit -m "Add UI component" --quiet

echo "  Git repo created at /tmp/zsh_prompt_demo (main + feature branch)"

# --- 7. Create greet script for completion demo ---
cat > /tmp/zsh_advanced_demo/greet << 'SH'
#!/bin/zsh
# A simple greet command with subcommands
case "$1" in
    hello)  echo "Hello, ${2:-World}!" ;;
    bye)    echo "Goodbye, ${2:-World}!" ;;
    thanks) echo "Thanks, ${2:-World}!" ;;
    *)      echo "Usage: greet {hello|bye|thanks} [name]" ;;
esac
SH
chmod +x /tmp/zsh_advanced_demo/greet

echo "  Greet command created for completion demo"

echo ""
echo "Demo environment ready!"
echo "  File tree: /tmp/zsh_advanced_demo/"
echo "  Git repo:  /tmp/zsh_prompt_demo/"
echo "  20+ files with varied types, sizes, timestamps, and symlinks"
