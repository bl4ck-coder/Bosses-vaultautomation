# Conventions

The shared contract that keeps this vault coherent as it grows. CLAUDE.md points here; agents apply it.

## Frontmatter schema (every note)
```yaml
---
type: concept | source | project | moc | daily
tags: []
created: YYYY-MM-DD
status: draft | filed
---
```

## Naming
- Human-readable titles. **No colons** in filenames (Windows stores post-colon text in a hidden alternate data stream — invisible to Obsidian).
- Folders: `00-Inbox` (raw) · `01-Projects` (status-bearing) · `02-Areas` (ongoing knowledge) · `03-Resources` (reference) · `MOC` (maps).

## Wikilinks
- Use `[[Note Title]]`, not markdown links. Link contextually, in the body, where relevant. Don't over-link.

## Tagging
- Lowercase, hyphenated. Keep the set small; let `/tag-garden` (Advanced — not in this release) prune.

## Rung-tags (epistemic honesty)
On load-bearing claims, mark confidence inline: `[verified]` (primary source / replicated), `[hypothesis]` (proposed, untested), `[speculation]` (idea-stage). Optional for non-research vaults.
