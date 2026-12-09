# Mac setup

Wipe the Mac and set it back up with only what is needed.

## Before wiping

Back up what git does not hold, to encrypted storage:

- [ ] Git-ignored files of this repo: `config/zsh/zshenv` (API keys),
  `config/git/conf.d/` (identities, commit signing), `models/` (whisper
  models, or download them again)
- [ ] `~/.ssh`, which also holds the commit signing key
- [ ] Repos with uncommitted or unpushed work: commit and push, or copy

  ```sh
  for g in ~/Documents/Code/**/.git(/N); do
      d=${g:h}
      changes=$(git -C $d status --porcelain)
      unpushed=$(git -C $d log --branches --not --remotes --oneline)
      [[ -n $changes$unpushed ]] && echo $d
  done
  ```

- [ ] Git-ignored secrets in the repos

  ```sh
  find ~/Documents/Code -name node_modules -prune -o -type f \
      \( -name '.env*' -o -name '*.pem' -o -name '*.key' \) -print
  ```

- [ ] `~/Desktop`, `~/Downloads`, `~/Music`, audio projects and presets, the
  rekordbox library
- [ ] Deauthorize the audio licences (Ableton, Native Access, iZotope, Arturia,
  Spectrasonics...)

## Wipe

System Settings > General > Transfer or Reset > Erase All Content and Settings.
It asks for the Apple Account password, signs out of iCloud and turns off Find
My itself.

Restore nothing from Migration Assistant or Time Machine: the clutter would
come back with it.

## Set up

In Setup Assistant, on Create a Computer Account, set both Full Name and
Account Name to `tun43p`. It fills them in from the Apple Account name, and the
account name becomes the home folder, `/Users/tun43p`, which is hard to rename
later.

Then name the Mac (Setup Assistant calls it after the Full Name):

```sh
sudo scutil --set ComputerName m3tsys
sudo scutil --set LocalHostName m3tsys
sudo scutil --set HostName m3tsys
```

1. Command Line Tools, which bring git:

   ```sh
   xcode-select --install
   ```

2. Homebrew, then load it for this shell (`config/zsh/zprofile` does it from
   step 6 on):

   ```sh
   /bin/bash -c "$(curl -fsSL \
       https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   eval "$(/opt/homebrew/bin/brew shellenv)"
   ```

3. This repo:

   ```sh
   git clone https://github.com/tun43p/tun43p \
       ~/Documents/Code/github.com/tun43p/tun43p
   cd ~/Documents/Code/github.com/tun43p/tun43p
   ```

4. Put the backups back: the git-ignored files of this repo and `~/.ssh`
   (`chmod -R go-rwx ~/.ssh`). Commits are signed with SSH, the key set in
   `config/git/conf.d/`.

5. Packages and apps from the [Brewfile](../Brewfile):

   ```sh
   brew bundle
   ```

6. Configs: `./setup.sh` lists any package it needs that is missing, then links
   everything. Open a new terminal, then press `prefix + I` in tmux to install
   its plugins.

7. Mac App Store apps, by hand.

## New SSH key, then re-sign every commit

The restored `~/.ssh/github` has no passphrase: anyone holding the file can
sign as me. Replace it.

1. A new key with a passphrase, kept in the Keychain. Same path, so
   `config/git/conf.d/` needs no change:

   ```sh
   ssh-keygen -t ed25519 -C "<github email>" -f ~/.ssh/github
   ssh-add --apple-use-keychain ~/.ssh/github
   ```

2. Add `ssh-add --apple-load-keychain -q` to `config/zsh/zprofile`: git signs
   through the agent, which is empty after login until the first ssh
   connection.

3. On GitHub, add it for authentication and signing, then delete the old one:

   ```sh
   gh auth refresh -h github.com -s admin:public_key,admin:ssh_signing_key
   gh ssh-key add ~/.ssh/github.pub --type authentication
   gh ssh-key add ~/.ssh/github.pub --type signing
   gh ssh-key list
   gh ssh-key delete <old key id>
   ```

4. Re-sign every commit, in each repo only I push to. Every hash changes: open
   pull requests, forks, clones and pinned SHAs break. Only local branches and
   tags are rewritten, dates and merges are kept:

   ```sh
   FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch \
       --commit-filter 'git commit-tree -S "$@"' \
       --tag-name-filter cat -- --branches --tags
   git push --force-with-lease --all && git push --force --tags
   ```

## Brewfile

A `brew bundle dump` of the old Mac: trim it before step 5. Keep what
`setup.sh` requires, it says so if something is missing.

Afterwards, list what got installed outside the Brewfile, and add it there or
remove it (`--force` uninstalls):

```sh
brew bundle cleanup --file="$RIG/Brewfile"
```
