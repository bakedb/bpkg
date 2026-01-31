#!/bin/bash

# bpkg installation script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Installation directory
INSTALL_DIR="$HOME/.bkd"
BIN_DIR="$INSTALL_DIR/bin"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BLUE}Installing bpkg...${NC}"

# Check if bpkg script exists
if [ ! -f "$SCRIPT_DIR/bpkg" ]; then
    echo -e "${RED}Error: bpkg script not found in current directory${NC}"
    exit 1
fi

# Create directories
echo "Creating directories..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$BIN_DIR"
mkdir -p "$INSTALL_DIR/pkgs"

# Copy bpkg script
echo "Installing bpkg script..."
cp "$SCRIPT_DIR/bpkg" "$BIN_DIR/bpkg"
chmod +x "$BIN_DIR/bpkg"

# Copy pkglist file if it exists
if [ -f "$SCRIPT_DIR/bpkg.pkglist" ] && [ -s "$SCRIPT_DIR/bpkg.pkglist" ]; then
    echo "Installing package list..."
    cp "$SCRIPT_DIR/bpkg.pkglist" "$INSTALL_DIR/pkgs/bpkg.pkglist"
else
    # Create empty package list
    touch "$INSTALL_DIR/pkgs/bpkg.pkglist"
fi

# Create installed packages list
touch "$INSTALL_DIR/pkgs/installed.pkglist"

# Create config file
cat > "$INSTALL_DIR/config" << EOF
CHECK_INTERVAL=72
SYNC_INTERVAL=168
REMOTE_REPO=https://bpkg.bkd.lol/pkglist
EOF

# Add to PATH if not already there
echo "Updating PATH..."
updated=0

# Check if BIN_DIR is already in PATH (even for the current subshell)
if ! echo "$PATH" | grep -q "$BIN_DIR"; then
    # Bash
    if [ -f "$HOME/.bashrc" ]; then
        if ! grep -q "$BIN_DIR" "$HOME/.bashrc"; then
            echo "export PATH=\"\$PATH:$BIN_DIR\"" >> "$HOME/.bashrc"
            echo -e "${GREEN}Added to ~/.bashrc${NC}"
            updated=1
        fi
    fi

    # Zsh
    if [ -f "$HOME/.zshrc" ]; then
        if ! grep -q "$BIN_DIR" "$HOME/.zshrc"; then
            echo "export PATH=\"\$PATH:$BIN_DIR\"" >> "$HOME/.zshrc"
            echo -e "${GREEN}Added to ~/.zshrc${NC}"
            updated=1
        fi
    fi

    # Fish
    if command -v fish >/dev/null 2>&1; then
        if ! fish -c "echo \$fish_user_paths" | grep -q "$BIN_DIR"; then
            fish -c "set -Ua fish_user_paths $BIN_DIR"
            echo -e "${GREEN}Added to fish_user_paths via universal variable${NC}"
            updated=1
        fi
    fi
fi

if [ $updated -eq 1 ]; then
    echo -e "${YELLOW}Please restart your terminal or source your shell configuration to apply changes.${NC}"
else
    echo -e "${BLUE}PATH already up to date or no additional configuration needed.${NC}"
fi

echo -e "${GREEN}bpkg installed successfully!${NC}"
echo ""
echo "Usage:"
echo "  bpkg -h          # Show help"
echo "  bpkg -s          # Sync package list"
echo "  bpkg -l          # List installed packages"
echo ""
echo -e "${BLUE}Installation complete!${NC}"
