#!/bin/bash

# bpkg uninstallation script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

INSTALL_DIR="$HOME/.bkd"
BIN_DIR="$INSTALL_DIR/bin"

echo -e "${BLUE}Uninstalling bpkg...${NC}"

# Remove the installation directory
if [ -d "$INSTALL_DIR" ]; then
    echo "Removing installation directory: $INSTALL_DIR"
    rm -rf "$INSTALL_DIR"
    echo -e "${GREEN}Removed $INSTALL_DIR${NC}"
else
    echo -e "${YELLOW}Installation directory $INSTALL_DIR not found.${NC}"
fi

# Remove from PATH in shell configs
echo "Cleaning up PATH in shell configurations..."

# Bash
if [ -f "$HOME/.bashrc" ]; then
    if grep -q "$BIN_DIR" "$HOME/.bashrc"; then
        sed -i "\|export PATH=\"\$PATH:$BIN_DIR\"|d" "$HOME/.bashrc"
        echo -e "${GREEN}Removed from ~/.bashrc${NC}"
    fi
fi

# Zsh
if [ -f "$HOME/.zshrc" ]; then
    if grep -q "$BIN_DIR" "$HOME/.zshrc"; then
        sed -i "\|export PATH=\"\$PATH:$BIN_DIR\"|d" "$HOME/.zshrc"
        echo -e "${GREEN}Removed from ~/.zshrc${NC}"
    fi
fi

# Fish
if command -v fish >/dev/null 2>&1; then
    # Try to remove from fish_user_paths
    if fish -c "echo \$fish_user_paths" | grep -q "$BIN_DIR"; then
        # This is tricky with universal variables, but we can try to find the index and remove it
        fish -c "set -l index (contains -i $BIN_DIR \$fish_user_paths); if set -q index[1]; set -e fish_user_paths[\$index]; end"
        echo -e "${GREEN}Removed from fish_user_paths${NC}"
    fi
fi

echo -e "${GREEN}bpkg has been uninstalled successfully!${NC}"
echo -e "${YELLOW}Please restart your terminal or source your shell configuration to apply changes.${NC}"
