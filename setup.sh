#!/usr/bin/env zsh

RIG="$HOME/Documents/Code/github.com/tun43p/tun43p"

# command -> Homebrew package providing it: everything config/ and scripts/ call
# (not checkable here: the cask font-hack-nerd-font, used by the Terminal profile)
typeset -A required=(
    claude claude-code
    delta git-delta
    fd fd
    ffmpeg ffmpeg
    fzf fzf
    gcloud gcloud-cli
    gh gh
    git git
    gpg gnupg
    jq jq
    lazygit lazygit
    nvim neovim
    pinentry-touchid jorgelbg/tap/pinentry-touchid
    rg ripgrep
    tree-sitter tree-sitter-cli
    whisper-cli whisper.cpp
    zoxide zoxide
)

missing=()
for cmd pkg in ${(kv)required}; do
    (( $+commands[$cmd] )) || missing+=($pkg)
done

if (( $#missing )); then
    echo "Missing packages, install them then run this script again:" >&2
    echo "  brew install $missing" >&2
    exit 1
fi

typeset -A links=(
    "$HOME/.gitconfig" "git/gitconfig"
    "$HOME/Library/Application Support/lazygit" "lazygit"
    "$HOME/.config/nvim" "nvim"
    "$HOME/.zshrc" "zsh/zshrc"
    "$HOME/.zshenv" "zsh/zshenv"
    "$HOME/.zprofile" "zsh/zprofile"
)

for target src in ${(kv)links}; do
    echo "Linking $target -> $src..."
    rm -rf -- "$target" && ln -sf "$RIG/config/$src" "$target"
done

echo "Done!"
