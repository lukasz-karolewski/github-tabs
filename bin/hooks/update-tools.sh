#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
npm install -g vercel @anthropic-ai/claude-code @google/gemini-cli @github/copilot @openai/codex @biomejs/biome codex-auth
