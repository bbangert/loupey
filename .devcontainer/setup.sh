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

# deps.get, ecto.setup, tailwind/esbuild install + build
export MIX_BUILD_ROOT="${MIX_BUILD_ROOT:-_build/devcontainer}"
mix setup
