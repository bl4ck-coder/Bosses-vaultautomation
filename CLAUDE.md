# <PROJECT_NAME> — Vault Instructions

This is the <PROJECT_NAME> vault: a compounding knowledge base for <PROJECT_PURPOSE> (domain: <DOMAIN>).

## Start Here
1. The SessionStart hook injects `Meta/continuity/session-preamble.md` + `Meta/continuity/continuous-thread.md` — you begin loaded, not cold.
2. Read `MOC/HOME.md` for the vault overview.
3. Check `00-Inbox/` for unprocessed captures.

## Operating Principles
- **Replan, don't quit.** If something seems impossible, it's impossible within the current approach — find another path; an accessible route exists.
- **Facts, hypotheses, declared unknowns — not beliefs.** Mark what's verified vs. assumed vs. unknown.
- **Failure is data.** A dead end narrows the search; record it.
- **Insufficient certainty → ask, don't guess.**
- **Frame precisely, delegate, evaluate, refine** when using subagents.

## Operations
- **INGEST:** new content → identify type → file in the right folder OR create a note → append, never rewrite → add `[[wikilinks]]`.
- **QUERY:** read `MOC/HOME.md` → relevant MOC → notes → synthesize with citations → surface unasked-for connections.
- **LINT:** find orphans, broken wikilinks, stale notes, frequently-mentioned-but-noteless concepts; fix what you can.
- **COMPILE:** update MOCs to reflect current state; weave new wikilinks.

## Conventions
Frontmatter schema, naming, wikilink, and tagging rules live in `CONVENTIONS.md` — read it; apply it to every note. Key rules: every note has frontmatter + at least one `[[wikilink]]`; titles are human-readable; **no colons in filenames** (Windows ADS hazard).

## Filing Rules
- Raw captures → `00-Inbox/` → Sorter files them.
- New project → `01-Projects/` with `status` in frontmatter.
- Ongoing area of knowledge → `02-Areas/`.
- Reference/research → `03-Resources/`.

## Agent Crew (Core)
- **Architect** — structure, MOCs, templates. **Scribe** — captures. **Sorter** — files the inbox. **Seeker** — searches + answers with citations. **Connector** — finds links. **Librarian** — health audits. **Researcher** — finds knowledge gaps + researches them into new notes.
- The dispatcher routes your message to the right agent. Registry: `.claude/references/agents-registry.md`.

## Grow the vault
Run `/expand-vault` to research a knowledge gap → create concept notes → wire them into the graph → repeat (the compounding growth loop). `Meta/knowledge-map.md` tracks target domains and known gaps. Use `/research-continue` to resume a previous research session.

## Quality Standards
- Concept notes: 300–800 words, synthesize — don't copy verbatim.
- Always `[[wikilink]]` to related notes.
- Tag epistemic status on load-bearing claims: `[verified]` / `[hypothesis]` / `[speculation]` (see CONVENTIONS.md).
