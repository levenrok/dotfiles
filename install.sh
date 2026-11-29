#!/usr/bin/env bash
# One-time script for installing dotfiles. Safe to run again.
#
#   bash install.sh
set -eou pipefail

BOLD=$'\033[1m'
UNBOLD=$'\033[22m'

log_info() { printf "\n== %s\n" "$*"; }
log_ok() { printf "\n\033[32m>> %s\033[0m\n" "$*"; }
log_warn() { printf "\n\033[33m** %s\033[0m\n" "$*" >&2; }
log_err() { printf "\n\033[31m!! %s\033[0m\n" "$*" >&2; }

USERNAME="levenrok"

for arg in "$@"; do
    case "$arg" in
    -h | --help)
        sed -n '2,4p' "$0" | sed 's/^# \{0,1\}//'
        exit 0
        ;;
    *)
        log_err "Unknown option: $arg. Bailing..." >&2
        exit 1
        ;;
    esac
done

log_info "Creating local binary path..."
mkdir -p "$HOME/.local/bin"

export PATH="$PATH:$HOME/.local/bin"

if command -v chezmoi >/dev/null 2>&1; then
    log_warn "${BOLD}chezmoi${UNBOLD} not found. Installing..."
    curl -fsLS https://get.chezmoi.io/lb
fi

if chezmoi verify >/dev/null 2>&1; then
    log_ok "Dotfiles already installed. Exiting..."
    exit 0
fi

log_info "Installing dotfiles..."
chezmoi init --apply "$USERNAME"

log_ok "Done (^_^)"
