#!/bin/bash
# Dotfiles Installation Script

set -e

echo "🚀 Installing dotfiles..."

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"

# Function to create symlink with backup
create_symlink() {
    local source=$1
    local target=$2

    if [ -e "$target" ]; then
        echo -e "${YELLOW}⚠️  Backing up existing $target to $target.backup${NC}"
        mv "$target" "$target.backup"
    fi

    mkdir -p "$(dirname "$target")"
    ln -sf "$source" "$target"
    echo -e "${GREEN}✓${NC} Linked $source -> $target"
}

# Install Claude Code MCP settings
echo ""
echo "📦 Setting up Claude Code MCP servers..."
if [ -f "$DOTFILES_DIR/claude-code/mcp_settings.json" ]; then
    create_symlink "$DOTFILES_DIR/claude-code/mcp_settings.json" "$HOME/.claude-code/mcp_settings.json"
    echo -e "${YELLOW}⚠️  Remember to update API keys and project IDs in ~/.claude-code/mcp_settings.json${NC}"
fi

# Install SSH config (if exists)
echo ""
echo "🔐 Setting up SSH config..."
if [ -f "$DOTFILES_DIR/ssh/config.example" ]; then
    if [ ! -f "$HOME/.ssh/config" ]; then
        echo -e "${YELLOW}ℹ️  Copy ssh/config.example to ~/.ssh/config and customize it${NC}"
    else
        echo -e "${YELLOW}ℹ️  SSH config already exists. Review ssh/config.example for useful patterns.${NC}"
    fi
fi

echo ""
echo -e "${GREEN}✅ Dotfiles installation complete!${NC}"
echo ""
echo "Next steps:"
echo "1. Update API keys and credentials in ~/.claude-code/mcp_settings.json"
echo "2. Review and customize SSH config if needed"
echo "3. Restart Claude Code to load MCP servers"
echo ""
