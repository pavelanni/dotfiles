#!/bin/bash
# Dotfiles installation script
# Installs dotfiles by creating symlinks in the home directory

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

# Get the directory where this script is located
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

print_info "Installing dotfiles from: $DOTFILES_DIR"
echo ""

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    print_info "Created backup directory: $BACKUP_DIR"
fi

# Function to backup and link
link_file() {
    local source=$1
    local target=$2

    # If target exists and is not a symlink, back it up
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        print_warning "Backing up existing: $target"
        mv "$target" "$BACKUP_DIR/$(basename $target)_$TIMESTAMP"
    fi

    # Remove existing symlink if it exists
    if [ -L "$target" ]; then
        rm "$target"
    fi

    # Create symlink
    ln -s "$source" "$target"
    print_success "Linked: $(basename $target)"
}

# Install Claude Code configuration
print_info "Installing Claude Code configuration..."
if [ -d "$DOTFILES_DIR/.claude" ]; then
    if [ ! -d "$HOME/.claude" ]; then
        mkdir -p "$HOME/.claude"
    fi

    for file in "$DOTFILES_DIR/.claude"/*; do
        if [ -f "$file" ]; then
            link_file "$file" "$HOME/.claude/$(basename $file)"
        fi
    done
else
    print_warning "Claude configuration not found, skipping..."
fi
echo ""

# Install Git configuration
print_info "Installing Git configuration..."
if [ -f "$DOTFILES_DIR/git/.gitconfig" ]; then
    link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
fi
if [ -f "$DOTFILES_DIR/git/.gitignore_global" ]; then
    link_file "$DOTFILES_DIR/git/.gitignore_global" "$HOME/.gitignore_global"
fi
echo ""

# Install Zsh configuration
print_info "Installing Zsh configuration..."
if [ -f "$DOTFILES_DIR/zsh/.zshrc" ]; then
    link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
fi
echo ""

# Install Vim configuration
print_info "Installing Vim configuration..."
if [ -f "$DOTFILES_DIR/vim/.vimrc" ]; then
    link_file "$DOTFILES_DIR/vim/.vimrc" "$HOME/.vimrc"
fi
echo ""

# Install user scripts
print_info "Installing user scripts..."
if [ -d "$DOTFILES_DIR/bin" ]; then
    # Create ~/bin if it doesn't exist
    if [ ! -d "$HOME/bin" ]; then
        mkdir -p "$HOME/bin"
    fi

    for script in "$DOTFILES_DIR/bin"/*; do
        if [ -f "$script" ]; then
            link_file "$script" "$HOME/bin/$(basename $script)"
        fi
    done

    # Make scripts executable
    chmod +x "$HOME/bin"/*
fi
echo ""

print_success "Dotfiles installation complete!"
echo ""
echo "Next steps:"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. Review configurations in: $DOTFILES_DIR"
echo "  3. Customize as needed"
echo ""
if [ -d "$BACKUP_DIR" ]; then
    echo "Original files backed up to: $BACKUP_DIR"
fi
