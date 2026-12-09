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
    terminal-notifier terminal-notifier
    tmux tmux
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
    "$HOME/.claude/CLAUDE.md" "claude/CLAUDE.md"
    "$HOME/.claude/settings.json" "claude/settings.json"
    "$HOME/.config/nvim" "nvim"
    "$HOME/.tmux.conf" "tmux/tmux.conf"
    "$HOME/.zshrc" "zsh/zshrc"
    "$HOME/.zshenv" "zsh/zshenv"
    "$HOME/.zprofile" "zsh/zprofile"
)

for target src in ${(kv)links}; do
    echo "Linking $target -> $src..."
    # ~/.claude does not exist until Claude Code first runs
    mkdir -p -- "${target:h}"
    rm -rf -- "$target" && ln -sf "$RIG/config/$src" "$target"
done

# tmux plugin manager, loaded by the last line of tmux.conf (then prefix + I installs the plugins)
[[ -d "$HOME/.tmux/plugins/tpm" ]] || git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

# Bavella, the theme the configs read their colors from: a clone, so palette edits show without a release
BAVELLA="$HOME/Documents/Code/github.com/tun43p/bavella"
[[ -d "$BAVELLA" ]] || git clone https://github.com/tun43p/bavella "$BAVELLA"

# Claude Code theme, picked by "theme": "custom:bavella" in claude/settings.json
mkdir -p -- "$HOME/.claude/themes" && ln -sf "$BAVELLA/extras/claude/bavella.json" "$HOME/.claude/themes/bavella.json"

# Terminal profile: font, keyboard and Option as Meta from config/terminal, colors and name from Bavella.
# Rerun after a palette change: the new profile replaces the old one, in the open tabs too.
profile="${TMPDIR:-/tmp}/Bavella.terminal"
cp -f "$RIG/config/terminal/profile.terminal" "$profile"
/usr/libexec/PlistBuddy -c "Merge $BAVELLA/extras/terminal/Bavella.terminal" "$profile"
# importing next to an existing "Bavella" would add a "Bavella 1": move the old one aside first
osascript -e 'tell application "Terminal" to if exists settings set "Bavella" then set name of settings set "Bavella" to "Bavella (old)"'
# opening the file imports it, in a new window
open "$profile"
osascript <<'EOF'
tell application "Terminal"
	repeat until exists settings set "Bavella"
		delay 0.2
	end repeat
	set bavella to settings set "Bavella"
	set default settings to bavella
	set startup settings to bavella
	repeat with w in windows
		repeat with t in tabs of w
			if name of current settings of t is "Bavella (old)" then set current settings of t to bavella
		end repeat
	end repeat
	if exists settings set "Bavella (old)" then delete settings set "Bavella (old)"
end tell
EOF

# macOS takes a notification's icon from the bundle that sends it: scripts/claude-notify uses this
# ad-hoc signed copy of terminal-notifier carrying the Claude icon (asks for its own notification permission)
if [[ -d /Applications/Claude.app ]]; then
    notifier="$HOME/Applications/Claude Code Notifier.app"
    
    rm -rf -- "$notifier" && mkdir -p -- "${notifier:h}"
    cp -R "$(brew --prefix terminal-notifier)/terminal-notifier.app" "$notifier"
    rm -f "$notifier/Contents/Resources/Terminal.icns"
    cp /Applications/Claude.app/Contents/Resources/electron.icns "$notifier/Contents/Resources/icon.icns"
    
    for entry in "CFBundleIconFile icon" "CFBundleName 'Claude Code'" "CFBundleIdentifier fr.julienxx.oss.terminal-notifier.claude-code"; do
        /usr/libexec/PlistBuddy -c "Set :$entry" "$notifier/Contents/Info.plist"
    done

    codesign --force --sign - "$notifier"
fi

echo "Done!"
