# heap-ntg2: Google Antigravity + vue

<!-- GENERATED from registry.json by 2-shared/qa-kit/registry.py. Do not edit: change the registry entry. -->

Docs QA harness for CopilotKit + Google Antigravity (vue): https://docs.copilotkit.ai/vue/google-antigravity. One route per doc page, doc code verbatim, one clip per page. The goal is to show doc defects; fixes that hide one are banned. Overview: [README.md](README.md).

## Rules

`.qa/` is the vendored copy of the shared tooling and rules (written by the sync script; never edit it here). Only the core is always loaded; open the pack for the job at hand.

@.qa/rules/CORE.md

- Building or changing a page, probing, findings: [.qa/rules/packs/build.md](.qa/rules/packs/build.md)
- Recorder actions, evidence, Notepad note: [.qa/rules/packs/clip.md](.qa/rules/packs/clip.md)
- Narration: [.qa/rules/packs/voice.md](.qa/rules/packs/voice.md)
- Doc drift and versions: [.qa/rules/packs/drift.md](.qa/rules/packs/drift.md)
- Report rows: [.qa/rules/packs/report.md](.qa/rules/packs/report.md)
- Reviewing clips: [.qa/rules/packs/review.md](.qa/rules/packs/review.md)

## This repo

- GitHub: `MMMustafakamran/heap-ntg2` (branch `main`), peer `copilotkit-antigravity-vue`.
- Ports (never 3000 / 8000):
  - **5140**: frontend (Vite)
  - **8140**: runtime (server.antigravity.ts)
  - **8141**: own Antigravity quickstart agent (backend/main.py)
  - **8142**: page agents
  - **8143**: page agents
  - **8144**: page agents
  - **8145**: page agents
  - **8146**: page agents
  - **8147**: page agents
  - **8148**: page agents
  - **8149**: page agents
  - **8164**: page agents
  - **8165**: Gemini key/model pool
- Keys: `GEMINI_API_KEY`, `GEMINI_POOL_KEYS`, `OPENAI_API_KEY`, `CPK_INTELLIGENCE_API_KEY`. Names in `.env.example`; values in gitignored env files locally and GitHub secrets in CI. Never print or commit them.
- Start everything: `bash start-all.sh`. Recorder: `autorecorder/` (`npm run record -- --pages=<id>`, `doctor`); `autorecorder/core/` is generated, never edited here.
- `assignment.json` is the single record per page: status, findings, clip and Loom link, and for a finding clip its doc evidence, Notepad note and level (`finding`).
