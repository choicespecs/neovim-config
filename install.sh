#!/usr/bin/env bash
set -euo pipefail

repo=https://github.com/choicespecs/neovim-config.git
config_root=${XDG_CONFIG_HOME:-"$HOME/.config"}
app_name=${NVIM_APPNAME:-nvim}

case "$app_name" in
  .|..|*/*) printf 'NVIM_APPNAME must be a single directory name.\n' >&2; exit 1 ;;
esac
config_dir="$config_root/$app_name"

if [[ $(uname -s) == Darwin ]]; then
  if ! command -v brew >/dev/null && [[ -x /opt/homebrew/bin/brew ]]; then
    export PATH="/opt/homebrew/bin:$PATH"
  fi
  if command -v brew >/dev/null; then
    packages=()
    for pair in nvim:neovim rg:ripgrep fd:fd tree-sitter:tree-sitter-cli node:node npm:node lazygit:lazygit; do
      if ! command -v "${pair%%:*}" >/dev/null; then
        package=${pair#*:}
        if [[ " ${packages[*]} " != *" $package "* ]]; then
          packages+=("$package")
        fi
      fi
    done
    if [[ ${#packages[@]} -gt 0 ]]; then
      brew install "${packages[@]}"
    fi
  fi
fi

missing=()
for tool in nvim git rg fd tree-sitter node npm curl unzip make cc; do
  if ! command -v "$tool" >/dev/null; then
    missing+=("$tool")
  fi
done
if [[ ${#missing[@]} -gt 0 ]]; then
  printf 'Install these prerequisites and rerun: %s\n' "${missing[*]}" >&2
  exit 1
fi
if ! nvim --clean --headless '+lua if vim.fn.has("nvim-0.12") == 0 then vim.cmd("cquit") end' +qa; then
  printf 'Neovim 0.12 or newer is required.\n' >&2
  exit 1
fi

mkdir -p "$config_root"
staging=$(mktemp -d "$config_root/.$app_name.install.XXXXXX")
trap 'rmdir "$staging" 2>/dev/null || true' EXIT
git clone "$repo" "$staging/config"

backup_dir=
if [[ -e "$config_dir" || -L "$config_dir" ]]; then
  backup_dir=$(mktemp -d "$config_root/.$app_name.backup.XXXXXX")
  mv "$config_dir" "$backup_dir/config"
  printf 'Previous configuration saved to %s\n' "$backup_dir/config"
fi

if ! mv "$staging/config" "$config_dir"; then
  if [[ -n "$backup_dir" && ! -e "$config_dir" && ! -L "$config_dir" ]]; then
    mv "$backup_dir/config" "$config_dir"
  fi
  exit 1
fi

printf 'Installed configuration at %s\n' "$config_dir"
printf 'Run nvim to install plugins and language tools on first launch.\n'
