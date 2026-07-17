# Neovim Configuration

## Prerequisites

Before cloning this config, you need:

### Required
- **Neovim** (v0.9+) — The editor itself
  ```bash
  # macOS
  brew install neovim
  
  # Ubuntu/Debian
  sudo apt install neovim
  ```

- **Git** — For cloning this repo and lazy.nvim's plugin management
  ```bash
  # Usually pre-installed on most systems
  git --version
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

1. **Clone into your nvim config directory:**

2. **Start Neovim:**
   ```bash
   nvim
   ```
   - lazy.nvim will bootstrap automatically
   - All plugins will install on first run
   - Mason will set up language servers as needed

Ready to go.
