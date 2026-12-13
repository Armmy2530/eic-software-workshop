# Contributing to EIC Software Workshops

This repository holds slides, speaker guides, handouts, and practice sandboxes for team workshops. Follow these conventions so every workshop stays easy to teach, update, and export.

## Adding a New Workshop

1. Copy `workshops/_template/` to `workshops/<nn>-<topic>/` (e.g., `workshops/02-pixi-ros2/`).
2. Add `dev:<nn>`, `build:<nn>`, and `export:<nn>` scripts in the root `package.json`.
3. Update the workshop index table in `README.md`.
4. Work on a feature branch (e.g., `feat/workshop-02-pixi`) and open a Pull Request before merging into `main`.

## Documentation Rules

- **Every talk/segment needs a written doc** under `workshops/<nn>-<topic>/docs/` containing:
  - Learning goals ("After this segment, attendees can...")
  - Time budget (talk vs. live demo vs. attendee hands-on)
  - Exact live-demo commands and expected output
  - Hands-on exercise (if applicable)
  - Common failure modes and fixes
- **Shared tools and OS setup guides** belong under `docs/` at the repo root so multiple workshops can link to them without duplication.

## Slidev Authoring Rules

- Keep `slides.md` as the entry point pulling in segment files from `slides/` using `src: ./slides/<file>.md`.
- **One idea per slide**, ~6 lines max of on-slide text. Put talking points, Thai/English explanations, and timing cues inside HTML speaker notes (`<!-- ... -->`) at the end of each slide.
- **Never mix commands and output** inside the same fenced code block so attendees can copy commands cleanly.
- **PDF export safety:** Do not hide essential content behind interactive Vue components or animations that break in `npx slidev export`.
- **Always verify** by running `npm run build:<nn>` (and `npm run export:<nn>` when changing layouts/diagrams) before committing.

## Git Hygiene

- Do not commit `node_modules/`, `dist/`, `.slidev/`, or generated PDFs in `exports/`.
- Use clear commit messages (e.g., `docs(01): add setup clinic and wsl2 guide`, `slides(01): draft segment 01 setup clinic`).
