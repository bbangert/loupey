#!/usr/bin/env bash
set -euo pipefail

# Activate mise in interactive shells (must happen here, after devcontainer
# features like common-utils have finished writing ~/.bashrc / ~/.zshrc)
echo 'eval "$(mise activate bash)"' >> ~/.bashrc
echo 'eval "$(mise activate zsh)"'  >> ~/.zshrc

# oh-my-zsh's interactive update prompt has no business in a devcontainer
echo "zstyle ':omz:update' mode disabled" >> ~/.zshrc

# Erlang/Elixir versions come from .tool-versions
mise install

# Export tool paths for the rest of this script (mise activate relies on
# prompt hooks which don't fire in non-interactive scripts)
eval "$(mise env)"
mix local.hex --force
mix local.rebar --force

export MIX_BUILD_ROOT="${MIX_BUILD_ROOT:-_build/devcontainer}"
mix deps.get

# The tailwind package's own downloader caps the TLS chain at depth 2, which
# GitHub's release host exceeds on this image (bad_cert,
# max_path_length_reached). Fetch the binary with curl first so
# `tailwind.install --if-missing` in `mix setup` finds it already there.
tw_bin=$(mix run --no-start -e 'IO.puts(Tailwind.bin_path())' | tail -n1)
tw_version=$(mix run --no-start -e 'IO.puts(Tailwind.configured_version())' | tail -n1)
if [ ! -x "$tw_bin" ]; then
  case "$(uname -m)" in
    aarch64 | arm64) tw_arch=arm64 ;;
    *) tw_arch=x64 ;;
  esac
  mkdir -p "$(dirname "$tw_bin")"
  curl -fsSL -o "$tw_bin" \
    "https://github.com/tailwindlabs/tailwindcss/releases/download/v${tw_version}/tailwindcss-linux-${tw_arch}"
  chmod +x "$tw_bin"
fi

# ecto.setup, tailwind/esbuild install + build
mix setup
