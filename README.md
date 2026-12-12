# 💤 LazyVim — Omarchy edition (`omarchy` branch)

My [LazyVim](https://github.com/LazyVim/LazyVim) config, adapted for [Omarchy](https://omarchy.org) and with Claude instead of GitHub Copilot.

## What differs from `main`

- **Omarchy integration**: all Omarchy themes + live theme hot-reload (`lua/plugins/theme.lua` is a symlink to the current Omarchy theme), transparency, transparent lualine, SSH/tmux clipboard, no animated scrolling.
- **Claude instead of Copilot**:
  - `ai.copilot` / `ai.copilot-chat` extras → `ai.claudecode` ([claudecode.nvim](https://github.com/coder/claudecode.nvim)): `<leader>ac` toggle, `<leader>as` send selection, `<leader>ab` add buffer, `<leader>aa` / `<leader>ad` accept / deny diff.
  - [agentic.nvim](https://github.com/carlos-algms/agentic.nvim) uses `claude-agent-acp`: `<C-\>` toggle chat. Its diagnostics maps moved to `<leader>ax` / `<leader>aX` (`<leader>ad` belongs to claudecode).
- Linux paths only (no Windows `copilot.exe`).

## Install

```bash
mv ~/.config/nvim ~/.config/nvim.bak
git clone -b omarchy https://github.com/my-dooom/my-neovim-config ~/.config/nvim
npm i -g @agentclientprotocol/claude-agent-acp   # for agentic.nvim
nvim
```

Requires the `claude` CLI (Claude Code) logged in.
