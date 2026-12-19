#!/bin/zsh

brew install --cask ghostty
brew install --cask font-jetbrains-mono-nerd-font
brew install starship zoxide neovim git lazygit fzf ripgrep fd tree-sitter
brew install zsh-autosuggestions zsh-syntax-highlighting

mkdir -p ~/.config/ghostty
[ -f ~/.config/ghostty/config.ghostty ] && cp ~/.config/ghostty/config.ghostty{,.bak}
cat > ~/.config/ghostty/config.ghostty <<'GHOSTTY'
theme = Catppuccin Mocha
font-family = JetBrainsMono Nerd Font
font-size = 16
macos-option-as-alt = right
macos-titlebar-style = tabs
window-padding-x = 6
window-padding-y = 4
scrollback-limit = 50000000
shell-integration-features = no-cursor
copy-on-select = clipboard
mouse-hide-while-typing = true
window-save-state = always
keybind = global:cmd+shift+space=toggle_quick_terminal
quick-terminal-position = top
quick-terminal-size = 40%
quick-terminal-screen = mouse
quick-terminal-autohide = true
keybind = cmd+shift+up=jump_to_prompt:-1
keybind = cmd+shift+down=jump_to_prompt:1
GHOSTTY

cp ~/.zshrc ~/.zshrc.bak 2>/dev/null
cat > /tmp/zshrc-block <<'ZSHRC'
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
alias cd='z'
source <(fzf --zsh)
export COLORTERM=truecolor
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
ZSHRC
cat /tmp/zshrc-block >> ~/.zshrc && source ~/.zshrc

mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null
git clone https://github.com/LazyVim/starter ~/.config/nvim
rm -rf ~/.config/nvim/.git
echo "Run: nvim, wait for bootstrap, then:"
echo "  :Lazy sync"
echo "  :TSUpdate"
echo "  :LazyHealth"
echo "  :LazyExtras"

ghostty +validate-config
nvim --version | head -1
echo "COLORTERM=$COLORTERM"
ls "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

