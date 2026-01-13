#!/bin/bash

# Antigravity Extensions Installation Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXTENSIONS_FILE="$SCRIPT_DIR/extensions.txt"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Find antigravity command
ANTIGRAVITY_CMD=""
if command -v antigravity &> /dev/null; then
    ANTIGRAVITY_CMD="antigravity"
elif [ -f "$HOME/.antigravity-server/bin/antigravity" ]; then
    ANTIGRAVITY_CMD="$HOME/.antigravity-server/bin/antigravity"
else
    log_error "Antigravity not found!"
    log_info "Please install Antigravity first"
    exit 1
fi

log_info "Found Antigravity at: $ANTIGRAVITY_CMD"
echo ""

# Check if extensions file exists
if [ ! -f "$EXTENSIONS_FILE" ]; then
    log_error "Extensions file not found: $EXTENSIONS_FILE"
    exit 1
fi

# Read extensions and install
log_info "Installing extensions from: $EXTENSIONS_FILE"
echo ""

installed_count=0
skipped_count=0
failed_count=0

while IFS= read -r line; do
    # Skip comments and empty lines
    if [[ "$line" =~ ^#.*$ ]] || [[ -z "$line" ]]; then
        continue
    fi

    extension=$(echo "$line" | xargs)  # Trim whitespace

    if [ -z "$extension" ]; then
        continue
    fi

    log_info "Installing: $extension"

    if $ANTIGRAVITY_CMD --install-extension "$extension" --force 2>&1; then
        log_success "Installed: $extension"
        ((installed_count++))
    else
        log_error "Failed to install: $extension"
        ((failed_count++))
    fi

    echo ""
done < "$EXTENSIONS_FILE"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Installation Summary"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${GREEN}✓ Installed: $installed_count${NC}"
if [ $failed_count -gt 0 ]; then
    echo -e "${RED}✗ Failed: $failed_count${NC}"
fi
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if [ $installed_count -gt 0 ]; then
    log_info "Please restart Antigravity to activate the extensions"
fi
