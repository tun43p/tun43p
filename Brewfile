# [setup.sh]  setup.sh stops if it is missing
# [rig]       a config or script of this repo uses it
# no tag      nothing in this repo uses it

tap "anomalyco/tap"                     # nothing installed from it
tap "asmvik/formulae"                   # nothing installed from it
tap "ethereum/ethereum"                 # nothing installed from it
tap "felixkratz/formulae", "https://github.com/FelixKratz/homebrew-formulae" # nothing installed from it
tap "hashicorp/tap"                     # terraform
tap "imthaghost/scdl"                   # nothing installed from it
tap "jstkdng/programs"                  # nothing installed from it
tap "nikitabobko/tap"                   # nothing installed from it
tap "tun43p/tap"                        # zat
tap "typewhisper/tap"                   # nothing installed from it
tap "vjeantet/tap"                      # nothing installed from it

brew "autoconf"                         # build tool, dependency of php and pyenv: brew pulls it in itself
brew "awscli"                           # AWS CLI
brew "bash"                             # newer bash, scripts here run on macOS's /bin/bash
brew "bat"                              # cat with syntax highlighting
brew "bzip2"                            # compression library, macOS has its own
brew "carapace"                         # shell completions, not loaded in zshrc
brew "cloudflared"                      # Cloudflare Tunnel client
brew "cmake"                            # C/C++ build system
brew "cocoapods"                        # iOS dependencies (Flutter, Xcode projects)
brew "composer"                         # PHP dependencies
brew "deno"                             # JS/TS runtime
brew "exiftool"                         # image and video metadata
brew "eza"                              # [rig] ls replacement: zshrc ls/ll/la/lt aliases, ls breaks without it
brew "fastlane"                         # mobile app release automation
brew "fd"                               # [setup.sh] fzf file lists in zshrc, nvim telescope, mini and repo picker
brew "ffmpeg"                           # [setup.sh] scripts/transcribe
brew "fnm"                              # [rig] Node versions (zshrc); Mason needs npm for prettierd, eslint_d and the TS/JSON/YAML/bash LSPs
brew "fzf"                              # [setup.sh] zshrc keybindings, tmux, scripts/mux
brew "gawk"                             # GNU awk
brew "gcc"                              # GNU compiler, clang comes with Xcode
brew "gh"                               # [setup.sh] GitHub CLI, nvim which-key
brew "ghostscript"                      # PostScript and PDF interpreter
brew "git"                              # [setup.sh] newer than Apple's
brew "git-delta"                        # [setup.sh] diffs in git and lazygit
brew "git-filter-repo"                  # git history rewriting
brew "git-lfs"                          # [rig] lfs filter in gitconfig
brew "gnu-tar"                          # [rig] zprofile puts it first in PATH as tar
brew "go"                               # [rig] Go work; Mason builds gopls, gofumpt and golangci-lint with it
brew "harfbuzz"                         # text shaping library, dependency of ghostscript, openjdk, poppler, tectonic
brew "helm"                             # Kubernetes charts
brew "htop"                             # process viewer
brew "icu4c@76"                         # [rig] only zprofile compile flags
brew "ideviceinstaller"                 # install apps on iOS devices
brew "imagemagick"                      # image conversion
brew "jj"                               # Jujutsu, git-compatible VCS
brew "jpeg-xl"                          # JPEG XL tools
brew "jq"                               # [setup.sh] scripts/claude-notify, scripts/ipinfo (missing from the dump, added)
brew "just"                             # project task runner
brew "kind"                             # local Kubernetes in Docker
brew "kubernetes-cli"                   # kubectl
brew "lazygit"                          # [setup.sh] git TUI, opened from nvim
brew "leptonica"                        # image library, dependency of tesseract and ghostscript
brew "libpq"                            # [rig] zprofile puts psql in PATH; dependency of php
brew "libredwg"                         # DWG (AutoCAD) tools
brew "llama.cpp"                        # local LLMs, dependency of whisper.cpp
brew "luarocks"                         # Lua packages
brew "mermaid-cli"                      # Mermaid diagrams to images
brew "mkcert"                           # local HTTPS certificates
brew "neovim"                           # [setup.sh]
brew "openjdk@17"                       # [rig] zprofile JAVA paths; Android and Flutter builds, Mason's ktlint
brew "openssl@3"                        # [rig] zprofile compile flags, scripts/randhex (macOS's openssl works too)
brew "php"                              # PHP, dependency of composer
brew "poppler"                          # PDF tools (pdftotext...)
brew "pyenv"                            # [rig] Python versions: zshrc, zprompt, CLOUDSDK_PYTHON for gcloud
brew "pyenv-virtualenv"                 # pyenv plugin, not loaded in zshrc
brew "rclone"                           # cloud storage sync
brew "readline"                         # line editing library, dependency of many; zprofile compile flags
brew "ripgrep"                          # [setup.sh] scripts/search, nvim telescope
brew "rust"                             # Rust from brew, duplicates rustup
brew "rustup"                           # Rust toolchains
brew "scrcpy"                           # mirror and control an Android device
brew "solidity"                         # Solidity compiler
brew "sox"                              # audio conversion
brew "ta-lib"                           # technical analysis library (trading)
brew "tcl-tk"                           # Tk, for tkinter in Pythons built by pyenv
brew "tectonic"                         # LaTeX engine
brew "telnet"                           # telnet client
brew "tesseract"                        # OCR, dependency of ghostscript
brew "tmux"                             # [setup.sh]
brew "trash"                            # [rig] zshrc del alias
brew "tree-sitter"                      # dependency of neovim
brew "tree-sitter-cli"                  # [setup.sh] nvim-treesitter builds its parsers with it
brew "uv"                               # Python packages and tools
brew "watch"                            # rerun a command periodically
brew "wget"                             # downloader
brew "whisper.cpp"                      # [setup.sh] scripts/transcribe
brew "wimlib"                           # Windows images (Windows install USB)
brew "xcode-build-server"               # Xcode projects in nvim's sourcekit LSP
brew "zig"                              # Zig compiler
brew "zlib"                             # [rig] only zprofile compile flags, macOS has its own
brew "zoxide"                           # [setup.sh] smarter cd, scripts/mux
brew "zsh"                              # current login shell; a fresh Mac's /bin/zsh works too
brew "zsh-autosuggestions"              # [rig] zshrc
brew "zsh-syntax-highlighting"          # [rig] zshrc
brew "hashicorp/tap/terraform", trusted: true          # zshrc tf alias
brew "tun43p/tap/zat", trusted: true                   # your cat in Zig
brew "terminal-notifier"                # [setup.sh] scripts/claude-notify (missing from the dump, added)

cask "ableton-live-suite"               # music production
cask "android-studio"                   # Android and Flutter dev
cask "balenaetcher"                     # flash SD cards and USB drives
cask "battle-net"                       # games
cask "bettercapture"                    # screen recorder
cask "blender"                          # 3D
cask "claude"                           # Claude desktop; setup.sh takes its icon for claude-notify
cask "claude-code"                      # [setup.sh]
cask "cleanmymac"                       # disk cleaner
cask "crossover"                        # Windows apps
cask "discord"                          # chat
cask "docker-desktop"                   # Docker, needed by kind
cask "figma"                            # design
cask "flutter"                          # Flutter SDK
cask "font-hack-nerd-font"              # [rig] Terminal profile font, icons in eza, nvim, tmux
cask "gcloud-cli"                       # [setup.sh] scripts/gcp
cask "google-chrome"                    # [rig] CHROME_EXECUTABLE in zprofile (Flutter web)
cask "izotope-product-portal"           # iZotope plugins and licences
cask "ledger-wallet"                    # crypto wallet
cask "microsoft-teams"                  # meetings
cask "openvpn-connect"                  # VPN
cask "pgadmin4"                         # Postgres GUI
cask "raspberry-pi-imager"              # Raspberry Pi OS images
cask "rekordbox"                        # DJ
cask "sf-symbols"                       # Apple icons
cask "spotify"                          # music
cask "steam"                            # games
cask "surfshark"                        # VPN
cask "telegram"                         # chat
cask "touchdesigner"                    # visual programming
