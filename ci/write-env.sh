#!/usr/bin/env bash
# CI only: writes this repo's env files from the job's secrets (never logged). Called by the
# generated .github/workflows/daily.yml; this file is the repo-specific part of that workflow.
set -eu
[ -n "${GEMINI_API_KEY:-}" ] || echo "::warning::secret GEMINI_API_KEY is not set; the doc agents will fail"
# HARNESS: the real keys live in the pool on :8165 (tools/gemini_pool.py); dummy key + base URL here.
# CHANGED: pool port 8165 (was 8155, clashed with antigravity/react-native).
printf 'GEMINI_API_KEY=pool\nGOOGLE_API_KEY=pool\nGOOGLE_GEMINI_BASE_URL=http://localhost:8165\n' > backend/.env
