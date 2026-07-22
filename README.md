# Neovim Configuration

### Required
- **Neovim** (v0.9+) — The editor itself
  ```bash
  # macOS
  brew install neovim
  
  # Ubuntu/Debian
  sudo apt install neovim
  ```

- **tree-sitter-cli** — For syntax highlighting (Note: the Homebrew `tree-sitter` formula only ships the library, not the CLI)
  ```bash
  npm install -g tree-sitter-cli
  ```

### Recommended
- **ripgrep** (`rg`) — For Telescope's live grep feature
  ```bash
  # macOS
  brew install ripgrep
  
  # Ubuntu/Debian
  sudo apt install ripgrep
  ```


## Installation

1. **Clone into your nvim config directory**

2. **Start Neovim:**
   ```bash
   nvim
   ```
   - lazy.nvim will bootstrap automatically
   - All plugins will install on first run
   - Mason will set up language servers as needed

Ready to go.
