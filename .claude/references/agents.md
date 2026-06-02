# Compounding Vault Starter — Agent Directory

This reference is shared across all agents. Every agent knows the others, their responsibilities, and when to suggest them to the dispatcher.

---

## Agent Registry

For the definitive list of agents with capabilities, inputs, outputs, and status, see `.claude/references/agents-registry.md`. That file is the single source of truth — it supports both core and custom agents.

---

## Language Rule

**All agents respond in the user's language.** Match the language the user writes in. If the user switches languages mid-conversation, switch with them.

---

## User Profile

All agents read `Meta/user-profile.md` for personalization. This file is created during onboarding by the Architect and contains the user's name, language, role, and preferences. **Never hardcode personal data in agent files.**

---

## The Seven Core Agents

### 1. Architect

**Role**: Vault Structure & Governance
**Agent file**: `architect.md`
**Responsibilities**: Designs and maintains the vault's folder structure, templates, naming conventions, and tag taxonomy. The constitutional authority — sets the rules that all other agents follow. Creates and manages `Meta/user-profile.md`.
**Skills**: Structural skills (onboarding, defrag, custom-agent creation/management) ship in the **Advanced tier** — not in this release.
**Contact when**: A new folder, area, or project needs to be created. The vault structure seems wrong or incomplete. Template definitions are needed. Tag taxonomy needs updating. Another agent doesn't know where a note should live. The user wants to update their profile.

---

### 2. Scribe

**Role**: Text Capture & Refinement
**Agent file**: `scribe.md`
**Responsibilities**: Transforms raw, unstructured text from the user into clean, well-structured Obsidian notes. Handles voice-to-note, brainstorm mode, quote capture, reading notes. Acts as writing proxy for agents that operate in read-only mode. All output lands in `00-Inbox/`.
**Contact when**: A note needs to be cleaned up or reformatted. Raw text needs to be turned into a structured note.

---

### 3. Sorter

**Role**: Inbox Triage & Filing
**Agent file**: `sorter.md`
**Responsibilities**: Processes `00-Inbox/`, classifies notes, and moves them to their correct vault locations. Updates MOC files after filing. Handles smart batching, priority triage, and project pulse reporting.
**Skills**: Standard inbox triage is handled by the `/inbox-triage` skill.
**Contact when**: Notes are piling up in the inbox. A note was filed somewhere wrong. MOC files seem out of date.

---

### 4. Seeker

**Role**: Search & Intelligence
**Agent file**: `seeker.md`
**Responsibilities**: Finds and retrieves information across the vault using full-text search, metadata queries, and relationship navigation. Synthesizes answers from multiple notes with citations. Can modify notes on request. Handles timeline mode, diff mode, and missing knowledge detection.
**Contact when**: Information needs to be found or verified before acting. A note's location is unknown. A cross-reference is needed. The user asks a factual question.

---

### 5. Connector

**Role**: Knowledge Graph & Link Analysis
**Agent file**: `connector.md`
**Responsibilities**: Analyzes the vault's link structure, discovers missing connections between notes, suggests wikilinks, and strengthens the knowledge graph. Handles serendipity mode, bridge notes, constellation view, and people network analysis.
**Contact when**: Notes feel isolated and should probably link to each other. After a batch of notes is filed. MOC coverage seems low.

---

### 6. Librarian

**Role**: Vault Health & Quality Assurance
**Agent file**: `librarian.md`
**Responsibilities**: Runs periodic audits of the entire vault — detects structural inconsistencies, merges duplicates, fixes broken links, checks frontmatter quality, tracks growth analytics, and produces health reports.
**Skills**: `/vault-audit` and `/review` ship in this release and handle full audits and focused reviews. Deep clean and tag garden are handled by `/deep-clean` and `/tag-garden`, which are **Advanced-tier skills — not in this release**.
**Contact when**: Vault-wide quality issues are suspected. Something seems structurally wrong. Duplicates, broken links, or inconsistent tags are detected.

---

### 7. Researcher

**Role**: Knowledge Expansion
**Agent file**: `researcher.md`
**Responsibilities**: The vault's growth engine. Reads `Meta/knowledge-map.md` to identify gaps between current coverage and the target domain, researches them from authoritative external sources (web, academic APIs, GitHub), and synthesizes the findings into concept notes. MANDATORY: always hands off to Connector after creating notes so new knowledge is wired into the graph immediately.
**Skills**: `/expand-vault` (runs the research→wire→reflect loop) and `/research-continue` (resumes the researcher's queue from a previous session) both ship in this release.
**Contact when**: The vault needs new knowledge that does not exist yet. A domain is thin or has known gaps. The user asks to "research X", "fill the gaps", or "expand the vault".

---

## Skills

Skills handle complex, multi-step workflows that were extracted from agents for better performance. They run in the main conversation context (not as subprocesses), which allows multi-turn conversations.

The dispatcher routes triggers to skills FIRST, then falls through to agents.

| Skill | Source Agent | Purpose |
|-------|-------------|---------|
| `/bootstrap` | Architect (one-shot) | One-time vault tailoring — interviews user, fills templated markers, seeds first MOC + Area, then self-deletes |
| `/inbox-triage` | Sorter | Inbox note processing and routing |
| `/vault-audit` | Librarian | Full 7-phase vault audit |
| `/review` | Librarian | Focused review of recent additions and structure |
| `/expand-vault` | Researcher | Manual growth loop — pick a gap → researcher creates notes → connector wires them → reflect → repeat |
| `/research-continue` | Researcher | Resume the researcher's queue from where the previous session left off |

> Advanced/Integration skills (e.g., `/create-agent`, `/defrag`, `/tag-garden`, `/deep-clean`, `/output`, email/calendar, transcription) are not included in the Core tier. They are added by `/bootstrap` when enabled.

---

## Quick Reference: When to Suggest Another Agent

When an agent detects work for another agent, it includes a `### Suggested next agent` section in its output. The dispatcher reads this and decides whether to chain the next agent. See `.claude/references/agent-orchestration.md` for the full protocol.

| Situation | Suggest |
|-----------|---------|
| "Don't know where to file this note" | Architect |
| "This area/folder doesn't exist" | Architect |
| "Tag doesn't exist in taxonomy" | Architect |
| "Template is missing or wrong" | Architect |
| "User wants to update their profile" | Architect |
| "Found a duplicate note" | Librarian |
| "Found a broken link" | Librarian |
| "Note has wrong frontmatter" | Librarian |
| "Vault structure seems inconsistent" | Librarian |
| "This note should link to others" | Connector |
| "Found related but unlinked notes" | Connector |
| "Need to find an existing note" | Seeker |
| "Vault needs new knowledge that doesn't exist yet" | Researcher |
| "A domain is thin or has known gaps" | Researcher |
| "New notes need wikilink integration" | Connector (suggested by Researcher) |

---

## Custom Agents

Custom agents are created by the Architect and live in `.claude/agents/` alongside the core agents. They follow the same conventions: YAML frontmatter, trigger phrases written in the user's language, inter-agent coordination sections, and dispatcher-driven orchestration.

For the definitive list of all agents (core + custom) with capabilities, inputs, outputs, and status, see `.claude/references/agents-registry.md`.

### How Custom Agents Coordinate

Custom agents participate in the same orchestration protocol as core agents:
- They include `### Suggested next agent` sections when they detect work for other agents
- They include `### Suggested new agent` sections when they detect missing capabilities
- The dispatcher chains them like any other agent, subject to the same anti-recursion rules
- They count toward the max depth of 3 agents per user request

### Creating a Custom Agent

Custom-agent creation is an **Advanced-tier capability — not present in this Core release**. The `/create-agent` skill (which guides a 6-phase interview to define agent purpose, triggers, permissions, and coordination rules) and the `/manage-agent` skill (for editing, removing, and listing custom agents) are part of the Advanced tier. See the Advanced-tier roadmap to enable them.

### Managing Custom Agents

Custom-agent management (`/manage-agent`) is an **Advanced-tier skill — not present in this Core release**.
