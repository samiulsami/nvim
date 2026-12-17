# Neovim Config Based on kickstart.nvim

#### Requirements
- ripgrep
- xclip/wl-clipboard
- fzf
- CMake
- rustup
- unzip

#### Build from Source and Configure

```bash
git clone https://github.com/neovim/neovim.git $HOME/neovim
cd $HOME/neovim
make CMAKE_BUILD_TYPE=RelWithDebInfo
sudo make install

# Setup plugins
git clone https://github.com/samiulsami/nvimconfig.git $HOME/.config/nvim
nvim
```

#### Set Neovim as Default Editor
```bash
echo "export EDITOR='nvim -f'" >> $HOME/.zshrc
git config --global core.editor 'nvim -f'
```
## Notes
- `<leader>` key is space
- Press `<leader>sk` to search keybinds
- Most plugin keybinds are defined in their respective `.lua` file in `./lua/plugins/*`
