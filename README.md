# Dotfiles

Personal dotfiles for macOS and Linux development environments.

## What's Included

- **Claude Code Integration** - AI assistant configuration and templates
- **Git Configuration** - Aliases, settings, and templates
- **Shell Configuration** - Zsh/Bash customization
- **Vim Configuration** - Editor settings (basic)
- **Scripts** - Useful automation scripts

## Quick Installation

```bash
cd ~
git clone https://github.com/pavelanni/dotfiles.git
cd dotfiles
./install.sh
```

## Manual Installation

### Claude Code

```bash
# Link Claude configuration
ln -s ~/dotfiles/.claude ~/.claude

# Or copy specific files
cp dotfiles/.claude/CLAUDE.md ~/.claude/
cp dotfiles/.claude/GO_BEST_PRACTICES.md ~/.claude/
```

### Git

```bash
# Link git config
ln -s ~/dotfiles/git/.gitconfig ~/.gitconfig
ln -s ~/dotfiles/git/.gitignore_global ~/.gitignore_global
```

### Shell (Zsh)

```bash
# Link zsh config
ln -s ~/dotfiles/zsh/.zshrc ~/.zshrc
```

## Structure

```text
dotfiles/
├── .claude/                      # Claude Code configuration
│   ├── CLAUDE.md                # Global Claude instructions
│   ├── GO_BEST_PRACTICES.md     # Go project guidelines
│   └── templates/               # Project templates
│       └── go/
├── bin/                         # User scripts
│   └── fix-specify-templates.sh
├── git/                         # Git configuration
│   ├── .gitconfig
│   └── .gitignore_global
├── zsh/                         # Zsh configuration
│   └── .zshrc
├── vim/                         # Vim configuration
│   └── .vimrc
├── install.sh                   # Installation script
└── README.md
```

## Claude Code Integration

This dotfiles repository includes integration with Claude Code for AI-assisted development.

### Global Instructions

The `.claude/CLAUDE.md` file contains global instructions that Claude Code applies to all projects:

- Markdown formatting rules
- Code style preferences
- Project-specific workflows

### Go Best Practices

The `.claude/GO_BEST_PRACTICES.md` file provides comprehensive guidelines for Go projects:

- Project structure
- Version management
- GoReleaser configuration
- Testing patterns
- CI/CD setup

### Usage

Once installed, Claude Code will automatically load these files and apply the guidelines to your projects.

## Customization

Fork this repository and customize to your preferences:

1. Update `.claude/CLAUDE.md` with your coding preferences
2. Modify git aliases in `git/.gitconfig`
3. Add your own scripts to `bin/`
4. Customize shell prompt in `zsh/.zshrc`

## Requirements

- Git
- Zsh (optional, for shell config)
- Claude Code (optional, for AI integration)

## Platform Support

- ✅ macOS (primary development platform)
- ✅ Linux (Fedora, Ubuntu, etc.)
- ⚠️ Windows (WSL recommended)

## Updates

To update dotfiles:

```bash
cd ~/dotfiles
git pull
./install.sh
```

## Backup

Before installing, the installation script backs up existing files:

- Existing dotfiles are moved to `~/.dotfiles_backup/`
- Symlinks are created to the dotfiles repository
- Easy to revert if needed

## Resources

- [GitHub Dotfiles](https://dotfiles.github.io/)
- [Awesome Dotfiles](https://github.com/webpro/awesome-dotfiles)
- [Claude Code Documentation](https://docs.claude.com/claude-code)

## License

MIT License - Feel free to use and modify.
