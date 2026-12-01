set shell := ["bash", "-euo", "pipefail", "-c"]

default:
	@just --list

# Install project dependencies (tools are handled by mise / ./setup.sh)
setup:
	bun install --frozen-lockfile
	bunx svelte-kit sync

# Start the dev server (env injected by Doppler)
dev:
	bun run dev

# Production build
build:
	bun run build

# Type check
check:
	bun run check

# Prettier check + ESLint
lint:
	bun run lint

# Auto-format
format:
	bun run format
