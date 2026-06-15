---
name: token-optimizer
description: Apply ACTION-FIRST and compact context. Read .agents/cursor-rules/token-optimized.mdc (canonical). Use when saving tokens, trimming prompts/RAG, or before suggest/Vertex payloads.
---

# Token Optimizer

**Canonical policy (single source):** [`.agents/cursor-rules/token-optimized.mdc`](../../cursor-rules/token-optimized.mdc) — read and follow it. Do not maintain a second copy in this skill.

| Editor | How it loads |
| --- | --- |
| **Cursor** | Symlinked as `.cursor/rules/token-optimized.mdc` (`alwaysApply`) |
| **Claude Code, Gemini, Codex, etc.** | Read the file above when this skill matches, or at session start |

## When to use this skill name

- User asks to reduce tokens, context size, or log noise
- Before editing **`docs/rag/`**, **`functions/assets/`**, or suggest/Vertex system prompts
- Trimming **callable** payloads (`suggestABPatternEdits`, etc.)

## Also pair with

- **`rag-doc-prompt-review`** — corpus / prompt injection edits
- **`pre-commit-check`** — full gate overrides “quiet build” in the canonical rule
