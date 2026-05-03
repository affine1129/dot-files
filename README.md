# dot-files

## VSCode User Settings (Codespaces)

This repository manages VSCode user-level files under the [vscode](vscode) directory.

- [vscode/settings.json](vscode/settings.json)
- [vscode/keybindings.json](vscode/keybindings.json)

### Manual sync

Copy these files into VSCode user data when you want to apply updates.

Linux / Codespaces:

```bash
cp /workspaces/dot-files/vscode/settings.json /home/codespace/.vscode-remote/data/User/settings.json
cp /workspaces/dot-files/vscode/keybindings.json /home/codespace/.vscode-remote/data/User/keybindings.json
```

macOS:

```bash
cp ~/dot-files/vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"
cp ~/dot-files/vscode/keybindings.json "$HOME/Library/Application Support/Code/User/keybindings.json"
```

### Policy

- Use vscode-neovim as the only modal editing extension.
- Do not add VSCodeVim (`vim.*`) keybinding settings when using this setup.
- Keep local Neovim mappings in [nvim/lua/keymaps.lua](nvim/lua/keymaps.lua) unchanged; VSCode-only behavior belongs in [nvim/lua/vscode_config.lua](nvim/lua/vscode_config.lua) and [vscode/keybindings.json](vscode/keybindings.json).