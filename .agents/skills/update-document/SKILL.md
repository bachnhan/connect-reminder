---
name: update-document
description: REQUIRED workflow — git diff → map to docs → update docs/ and root files. Use after code or doc changes that need documentation parity.
---

# Update Document

**Mandatory workflow.** Do not skip steps.

---

## Step 1 — Git diff (required)

Run **before** editing any doc:

```bash
git status -sb
git diff
```

**Output:** short bullet list of changed paths grouped as `code` | `docs` | `other`.

---

## Step 2 — Map diff → docs to update (required)

Using the table below, build an explicit **Doc update list** (file path + one-line reason).

| If diff touches… | Update (at minimum) |
|------------------|---------------------|
| `ConnectReminder/AppState.swift`, `ConnectReminder/Models.swift`, state definitions | `docs/schema/state-schema.md` |
| Animations, colors, theme variables, assets guidelines | `docs/development/conventions.md` |
| Build commands, verification rules | `docs/development/pre-commit-checklist.md` |
| New files, renames, deletions | `AGENTS.md`, `README.md`, `llms.txt` |

---

## Step 3 — Update matching docs (required)

1. Edit every file on the **Doc update list**.
2. Prefer **relative** Markdown links.
3. Update **`AGENTS.md`** and **`llms.txt`** when files are created, renamed, archived, or deleted.
4. If any documentation file in `docs/` or root is updated, also synchronize those updates into the consolidated **`llms-full.txt`** at the root of the repository so that the unified LLM Wiki remains fully accurate and up-to-date.

---

## Step 4 — Verification (required)

1. Verify that all markdown file links are valid and resolve correctly.
2. Run `xcodegen generate` and `xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build` to ensure the project compiles successfully.
