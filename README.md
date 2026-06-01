# Compounding Vault Starter

A Claude Code + Obsidian vault that compounds from day 1 — for any project.

Most note-taking systems produce piles. This one produces a knowledge base that gets more useful the longer you use it: every capture is filed, every note is linked, every session boots loaded (not cold), and a crew of focused agents handles the mechanical work so you stay in flow.

---

## Quickstart

1. **Click "Use this template" on GitHub** — then clone your new repo locally.
2. **Open the folder in Claude Code** (`claude .` from the repo root).
3. **Run `/bootstrap`** and answer the short interview (project name, purpose, domain). The skill tailors the vault, seeds the first Area and MOC, then self-deletes.
4. **Start capturing.** Drop a file in `00-Inbox/` or just talk to the agent — it handles the rest.

> **Windows users:** the SessionStart and Stop hooks run shell commands via git-bash. Make sure git-bash (or another bash) is available on your PATH.

---

## What's inside

### 6 Core Agents

| Agent | Role |
|-------|------|
| **Architect** | Vault structure, MOCs, templates, naming conventions |
| **Scribe** | Captures raw text, voice dumps, ideas as clean notes in `00-Inbox/` |
| **Sorter** | Files inbox notes to the right location and updates MOCs |
| **Seeker** | Full-text search, answers with citations, surfaces knowledge gaps |
| **Connector** | Finds hidden links between notes; adds wikilinks across the graph |
| **Librarian** | Weekly health audits: broken links, orphans, duplicates, stale notes |

The dispatcher routes your message to the right agent automatically. Registry: `.claude/references/agents-registry.md`.

### 4 Core Skills

| Skill | What it does |
|-------|-------------|
| `/bootstrap` | One-shot vault setup (run once; self-deletes) |
| `/inbox-triage` | Batch-process everything in `00-Inbox/` |
| `/vault-audit` | Full 7-phase health audit |
| `/review` | Focused review of recent additions and structure |

---

## Tiers

**Core (this release):** the 6 agents + 4 skills above. Ready to use now.

**Advanced (coming in later releases):** researcher, synthesizer, critic, `/output`, `/expand-vault`, agent-factory, graphify (knowledge graph).

**Integrations (coming in later releases):** transcriber (meetings and recordings to structured notes).

---

## Fork-and-own

This is a seed, not a managed dependency. Fork it, own it — there is no update channel. The vault is yours from the moment you clone it; evolve it however your project demands.
