# Neovim config: container-minimal

Trimmed branch for Incus dev containers: Go, Rust, C/C++ and shell.
No Mason, Java, LeetCode or lazydev; every tool comes from the system package manager.

#### Requirements
- Neovim with `vim.pack` (tested on 0.14-dev)
- ripgrep, fd, fzf, git, tree-sitter-cli, rustup (stable; builds blink.cmp)
- LSP: gopls, rust-analyzer (`rustup component add rust-analyzer`)
- Format/lint: gofumpt, goimports (go-tools), clang-format (clang), rustfmt, clippy,
  shfmt, shellcheck, golangci-lint

#### Install into a container (from the host)
```bash
tar -C ~/.config --exclude=.git -c nvim | incus exec <name> -- tar -x -C /home/dev/.config
```
Plugins install on first start.

#### Clipboard
With a display: wl-clipboard. Without one (containers, SSH): copy-only OSC 52, so paste
with the terminal. `<leader>G` opens the line's Git web link, or copies it when there's
no display.

## Notes
- `<leader>` key is space
- `<leader>sk` searches keybinds
- Plugin keybinds live in `./lua/plugins/*`
