# CLAUDE.md

## Communication

- Be extremely concise. Sacrifice grammar for the sake of concision.
- Write all code, documentation and commit messages in English. Never use
  another language.

## Stack

- If a project doesn't require a specific language or framework, prioritise Rust
  (Swift for Mac apps).
- JavaScript/TypeScript: always Bun (runtime, package manager, scripts, `bunx`).
  Never Node, npm, npx, yarn or pnpm.
- Python: always uv (`uv init`, `uv add`, `uv run`, `.python-version`,
  `uv.lock`). Never pip, pipx, pyenv, poetry or the global python.
- Containers: always Podman (`podman`, `podman compose`, `podman kube play`).
  Never Docker or docker-compose. Run `podman machine start` if a command can't
  reach the VM.

## Code

- Make the smallest change that fully solves the task: no abstractions, options,
  wrappers or "for later" code nobody asked for. Deleting beats adding.
- Reuse what the codebase, the standard library or an installed dependency
  already provides before writing new code; never add a dependency for a few
  lines.

## Neovim

- I code in Neovim (`$STACK/config/nvim`), which formats on save and lints as
  I type: saving a file you edited must change nothing and show no new
  diagnostic. After editing, run the formatter and linter Neovim uses for that
  filetype (`lua/plugins/conform.lua`, `lua/plugins/lint.lua`, plus shellcheck
  and ruff run by their LSPs) and fix what they report. Mason installs them in
  `~/.local/share/nvim/mason/bin`, on PATH. A project's own formatter config or
  scripts take precedence.
- Shell: conform passes Neovim's indent, so run `shfmt -i 2` (not its default
  tabs) unless an `.editorconfig` exists. zsh files are not formatted.
- Filetypes formatted by their LSP: `cargo fmt`, `zig fmt`, `taplo fmt`; for C,
  follow the project's `.clang-format` (no CLI installed).
- When connected to Neovim (`/ide`, or Claude opened from it), also check
  `mcp__ide__getDiagnostics` after editing: Neovim's own LSP diagnostics, for
  open buffers only.

## Environment

- Never install anything system-wide (brew, global bun/cargo/go/uv tools)
  without asking first; prefer project-local dependencies. If a new tool must be
  installed, add it to `$STACK/Brewfile` too.
- On macOS, prefer built-in tools and frameworks over third-party ones (e.g.
  launchd over a process manager, Keychain over a secrets file).
- Clone repositories into `~/Developer/<host>/<owner>/<repo>`.

## Teammates

- Spawn teammates without being asked whenever work splits into independent
  parts (parallel research, multi-file changes, review alongside
  implementation). Do small or sequential tasks yourself.
- Shut down each teammate once its result is collected and no follow-up is
  expected. Never leave idle teammate panes open.

## Git

- All commits must be signed; if they aren't, there's a problem.
- Never change the git identity or signing config: it is set per host by
  `includeIf` in `$STACK/config/git`.
- The first commit of a new project is always `init: initial commit`, with only
  a README.md and a LICENSE.
- Commits are always conventional, detailed, atomic and self-contained.
- Never add Claude as an author or co-author of any commit or pull request (e.g.
  `Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>`).
