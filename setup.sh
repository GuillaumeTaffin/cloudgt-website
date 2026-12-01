#!/usr/bin/env bash
# Bootstrap: install pinned tools with mise, then project setup via just.
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v mise >/dev/null 2>&1; then
	echo "mise is required: https://mise.jdx.dev/getting-started.html" >&2
	exit 1
fi

mise trust --yes
mise install
mise exec -- just setup
