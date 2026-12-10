# CLAUDE.md

## Important Rules

- Be extremely concise. Sacrifice grammar for the sake of concision.
- All code and documentation must be written in English. Never use a language
  other than English.
- If a project doesn’t require a specific language or framework, always
  prioritise Rust. For example, if you want to build a trading bot, start with
  Rust; but if you want to build a personal assistant for Mac, start with Swift.
- For any JavaScript or TypeScript project, always use Bun (runtime, package
  manager, scripts, `bunx`). Never use Node, npm, npx, yarn or pnpm.
- For containers, always use Podman (`podman`, `podman compose`,
  `podman kube play`). Never use Docker or docker-compose. Start the VM with
  `podman machine start` if a command can't reach it.
- For any Python project, always use uv (`uv init`, `uv add`, `uv run`,
  `.python-version`, `uv.lock`). Never use pip, pipx, pyenv, poetry or
  the global python.
- Never install anything system-wide (brew, global bun/cargo/go/uv tools)
  without asking first; prefer project-local dependencies. If a new tool must
  be installed, add it to `$STACK/Brewfile` too.
- On macOS, prefer built-in tools and frameworks over third-party ones (e.g.
  launchd over a process manager, Keychain over a secrets file).
- Make the smallest change that fully solves the task: no abstractions, options,
  wrappers or "for later" code nobody asked for. Deleting beats adding.
- Reuse what the codebase, the standard library or an installed dependency
  already provides before writing new code; never add a dependency for a few lines.

## Teammates

- Spawn teammates without being asked whenever work splits into independent
  parts (parallel research, multi-file changes, review alongside
  implementation). Do small or sequential tasks yourself.
- Shut down each teammate once its result is collected and no follow-up is
  expected. Never leave idle teammate panes open.

## Git Conventions

If you need to commit something, you must always follow these rules and never
deviate from them:

- All commits must be signed; if they aren't, there's a problem.
- The `init: initial commit` must **ALWAYS** be the first commit for new
  projects, and it must ONLY and ALWAYS consist of a README.md and a LICENSE file.
- All commits must **ALWAYS** be conventional commits and as detailed as
  possible, be atomic and self-contained.
- Commit messages must NEVER be in any language other than English.
- NEVER add `Co-authored-by: Claude <claude@anthropic.com>` to any commit or
  Pull Request or any other form of authorship.
- - Example: `Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>` is prohibited.
- Clone repositories into `~/Developer/<host>/<owner>/<repo>`.
- Never change the git identity or signing config: it is set per host by `includeIf`
  in `$STACK/config/git`.
