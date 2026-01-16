#!/bin/bash
# Render all D2 diagrams for Docusaurus
# Dynamically creates output directories based on input structure
# 
# Usage: bash scripts/render-d2.sh [--theme THEME_NUMBER] [--sketch]
# 
# Input:  docs/diagrams/*/          (any subdirectory with .d2 files)
# Output: static/diagrams/*/        (mirrors input structure)
#
# Example:
#   docs/diagrams/overview/system.d2      → static/diagrams/overview/system.svg
#   docs/diagrams/architecture/api.d2     → static/diagrams/architecture/api.svg
#   docs/diagrams/shared/               (skipped - design system)
#
# Default theme: 0 (light)
# Sketch mode: off (use --sketch to enable)

set -e  # Exit on error

THEME=0
SKETCH=""

if [[ $1 == --theme ]]; then
  THEME=${2:-0}
  shift 2
fi

while [[ $# -gt 0 ]]; do
  case $1 in
    --theme)
      THEME="$2"
      shift 2
      ;;
    --sketch)
      SKETCH="--sketch"
      shift
      ;;
    *)
      shift
      ;;
  esac
done

echo "🎨 Rendering D2 diagrams with theme: $THEME"
if [[ -n $SKETCH ]]; then
  echo "✏️  Sketch mode: enabled"
fi
echo "📍 Source: docs/diagrams/"
echo "📍 Output: static/diagrams/"
echo ""

# Track rendering stats
RENDER_COUNT=0
CREATED_DIRS=0

# Find all .d2 files (excluding shared/)
find docs/diagrams -name "*.d2" -not -path "*/shared/*" 2>/dev/null | sort | while read file; do

  rel_path=${file#docs/diagrams/}
  
  # Remove .d2 extension
  output_name=${rel_path%.d2}
 
  output_dir="static/diagrams/$(dirname "$output_name")"
  
  # Create output directory if it doesn't exist
  if [ ! -d "$output_dir" ]; then
    mkdir -p "$output_dir"
    echo "  📁 Created: $output_dir"
  fi
  
  # Full output path
  output_file="${output_dir}/${output_name##*/}.svg"
  
  # Render diagram
  echo "  📄 Rendering: $rel_path"
  d2 --theme "$THEME" $SKETCH "$file" "$output_file"
done

echo ""
echo "✅ Rendering complete!"
echo "   📦 Output: static/diagrams/"