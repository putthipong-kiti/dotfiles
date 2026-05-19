# dotfiles

Putthipong's Ubuntu dotfiles, managed with [chezmoi](https://chezmoi.io).

Built to work alongside [Omakub](https://omakub.org) — Omakub installs the base
toolchain (bash defaults, fonts, mise, etc.) and these dotfiles layer personal
config on top.

## Bootstrap on a new machine

```bash
# 1. install omakub first
wget -qO- https://omakub.org/install | bash

# 2. install chezmoi and apply this repo
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply ninyawee/dotfiles
```

Replace `ninyawee/dotfiles` with the GitHub `owner/repo` you push this to.

`chezmoi init` will prompt for the git name/email used in `~/.gitconfig`.

## Daily use

```bash
chezmoi edit ~/.bashrc      # edit a tracked file in $EDITOR
chezmoi add ~/.config/foo   # start tracking a new file
chezmoi diff                # preview what would change in $HOME
chezmoi apply               # apply changes to $HOME
chezmoi cd                  # cd into the source dir
```

Aliases in `dot_bash_aliases`: `cm`, `cme`, `cma`, `cmm`.

## Layout

```
.chezmoi.toml.tmpl     # init-time prompts (name, email)
.chezmoiignore         # files chezmoi must not apply to $HOME
dot_bashrc             # ~/.bashrc
dot_bash_aliases       # ~/.bash_aliases
dot_profile            # ~/.profile
dot_inputrc            # ~/.inputrc
dot_gitconfig.tmpl     # ~/.gitconfig (templated)
dot_claude/            # ~/.claude/ (Claude Code settings)
setup/ubuntu/          # one-shot install scripts (not auto-run)
```

## Naming conventions (chezmoi)

| Source prefix | Effect on target |
| ------------- | ---------------- |
| `dot_foo`     | `~/.foo`         |
| `private_foo` | mode 0600        |
| `executable_foo` | mode 0755     |
| `foo.tmpl`    | Go-templated, rendered on apply |

See `CLAUDE.md` for the full reference.
