#!/bin/sh
set -eu

if [ "$#" -ne 1 ] || [ -z "$1" ]; then
  printf 'Usage: %s <repo-path>\n' "$0" >&2
  exit 1
fi
CDPATH= cd -- "$1"
if [ ! -f renovate.json ] && [ ! -f .github/renovate.json ]; then
  printf 'No renovate.json found in %s\n' "$PWD" >&2
  exit 1
fi

if ! command -v renovate >/dev/null 2>&1; then
  printf 'Install Renovate with: mise bootstrap packages apply brew:renovate\n' >&2
  exit 1
fi

if [ -z "${RENOVATE_GITHUB_COM_TOKEN:-${GITHUB_COM_TOKEN:-}}" ]; then
  if ! RENOVATE_GITHUB_COM_TOKEN=$(gh auth token --hostname github.com); then
    printf 'Authenticate with: gh auth login --hostname github.com\n' >&2
    exit 1
  fi
  export RENOVATE_GITHUB_COM_TOKEN
fi

export LOG_LEVEL="${LOG_LEVEL:-debug}"
exec renovate --platform=local --dry-run=lookup --onboarding=false
