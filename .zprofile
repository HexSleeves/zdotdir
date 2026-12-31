#!/usr/bin/env zsh

typeset -gUa path fpath prepath cdpath

# XDG
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}
export XDG_PROJECTS_DIR=${XDG_PROJECTS_DIR:-$HOME/devroot/projects}

# Apps
export EDITOR=nvim
export VISUAL=code
export PAGER=less
export SHELL_SESSIONS_DISABLE=1

# On a Mac without nix-darwin, /etc/zprofile runs path_helper after ~/.zshenv
# and moves /usr/bin ahead of the Home Manager profile, so `git` and `jq`
# resolve to Apple's. Apply the shared PATH contract again. It changes nothing
# where the order still holds.
if [[ -r $HOME/.config/shell/path.sh ]]; then
  emulate sh -c '. "$HOME/.config/shell/path.sh"'
fi

# Set the path elements that should always be first.
#
# ~/.local/bin MUST precede /opt/homebrew/bin. Two different tools ship as
# `kubelogin`: Azure's (AAD flags, what deploy-doctor and kubeconfig exec
# stanzas call) and int128/kubelogin (generic OIDC) from Homebrew. The shim at
# ~/.local/bin/kubelogin routes the bare name to Azure's; with Homebrew first,
# int128's wins instead and every AAD flag fails as `unknown flag: --login`.
#
# This follows the contract above, so it is the last word on the
# brew-vs-~/.local/bin question.
prepath=(
  $HOME/bin(N)
  $HOME/.local/bin(N)
  /opt/homebrew/bin(N)
)
path=( $prepath $path )

# Set the list of directories that cd searches.
cdpath=(
  $XDG_PROJECTS_DIR(N/)
  $XDG_PROJECTS_DIR/mattmc3(N/)
  $cdpath
)

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :
