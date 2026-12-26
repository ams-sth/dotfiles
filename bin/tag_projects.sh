#!/bin/bash

# tag_projects.sh
# Applies macOS Finder tags to your Development folders
# Usage: chmod +x tag_projects.sh && ./tag_projects.sh

DEV_DIR="$HOME/Development"

# Requires 'tag' CLI tool — install via: brew install tag
if ! command -v tag &> /dev/null; then
  echo "❌ 'tag' CLI not found. Install it with:"
  echo "   brew install tag"
  exit 1
fi

apply_tag() {
  local folder="$DEV_DIR/$1"
  shift
  if [ -d "$folder" ]; then
    tag --set "$*" "$folder"
    echo "✅ $folder → $*"
  else
    echo "⚠️  Skipped (not found): $folder"
  fi
}

echo "🏷️  Tagging projects in $DEV_DIR..."
echo ""

# 🔴 Java
apply_tag "bookstoreAPI"   "Java"
apply_tag "java"           "Java"

# 🟠 Orange (C++)
apply_tag "cpp"            "Orange"
apply_tag "Qt"             "Orange"

# 🟡 Python
apply_tag "fastAPI"        "Python"
apply_tag "hangman"        "Python"
apply_tag "quantum-augmentation" "Python"
apply_tag "sentiment-analysis" "Mixed"

# 🔵 TypeScript
apply_tag "coffee-e"                  "Typescript"
apply_tag "digital-portfolio"         "Typescript"
apply_tag "it-code-fair-2026"         "Typescript"
apply_tag "IT-Code-Fair-CDU-2026"     "Typescript"
apply_tag "ratna-shrestha-nirman-sewa" "Typescript"
apply_tag "spot_the_difference"       "Typescript"

# 🟢 Green + 🔵 Blue (Dart + JS — mixed)
apply_tag "roaming-memoirs" "Mixed"

# ⚪ Grey (tooling)
apply_tag "zed-editor-extensions" "Others"

echo ""
echo "🎉 Done! Open Finder to verify."
