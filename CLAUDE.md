# Chezmoi Dotfiles Repository

Putthipong's chezmoi-managed dotfiles.
Source dir on disk: `~/.local/share/chezmoi/` (after `chezmoi init`).
Target: `~/` (home directory).

## Chezmoi conventions

### Source-to-target naming
- `dot_` prefix → `.` (e.g. `dot_bashrc` → `~/.bashrc`)
- `private_` prefix → 0600 permissions
- `executable_` prefix → 0755 permissions
- `.tmpl` suffix → Go template, rendered by chezmoi at apply time
- `encrypted_` prefix → age-encrypted file
- Files without prefixes map directly to target paths

### Directory structure
```
.chezmoi.toml.tmpl   # chezmoi config template (init-time prompts)
.chezmoiignore       # files chezmoi should skip
dot_bashrc           # ~/.bashrc
dot_bash_aliases     # ~/.bash_aliases
dot_profile          # ~/.profile
dot_inputrc          # ~/.inputrc
dot_gitconfig.tmpl   # ~/.gitconfig (uses {{ .name }}, {{ .email }})
dot_claude/          # ~/.claude/ (Claude Code config)
setup/ubuntu/        # manual setup scripts (not run automatically)
```

### Templating
- `.tmpl` files use Go templates with chezmoi functions
- Values prompted at `chezmoi init` time live under `[data]` in
  `~/.config/chezmoi/chezmoi.toml`; reference them as `{{ .name }}` etc.
- `{{ .chezmoi.homeDir }}`, `{{ .chezmoi.os }}` are built-in

## Working in this repo

### Adding a new dotfile
```bash
chezmoi add ~/.config/foo/bar.toml        # plain file
chezmoi add --encrypt ~/.config/secret    # encrypted (needs age key)
```

### Testing changes
```bash
chezmoi diff           # see what would change
chezmoi apply -n -v    # dry run
chezmoi apply          # apply changes
chezmoi cd             # jump into source dir
```

### Updating from upstream
```bash
chezmoi update         # git pull + apply
```

## Conventions specific to this repo

- Editor: `nvim` (CLI). Override via `$EDITOR` in your shell if needed.
- Shell: bash with Omakub defaults sourced from `~/.local/share/omakub/`.
- Omakub is a prerequisite — `dot_bashrc` sources its file conditionally so
  the shell still loads on a machine without it, but most aliases / prompt
  niceties won't appear until Omakub is installed.

## Ignored in .chezmoiignore
- `/README.md`, `/CLAUDE.md` — repo-only docs, not applied to home
- `/setup/` — manual install scripts, not dotfiles
- `/.git/`, `/.gitignore` — VCS metadata
