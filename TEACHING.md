# Why It Works

The design has four moving parts. Understanding them makes the difference between a vault that piles up and one that compounds.

---

## 1. Context is the agent's mind

A language model starts every session with no memory of the last one. That's the default — and it's expensive: you spend the first ten minutes re-orienting the agent before it can do anything useful.

The continuity loop breaks this pattern. At the start of every session, a SessionStart hook fires and injects two files into context:

- `Meta/continuity/session-preamble.md` — the standing facts about the project (purpose, conventions, what's active).
- `Meta/continuity/continuous-thread.md` — a rolling "where I left off" log: what's happening now, open threads, and the next move.

At the end of every session, a Stop hook reminds the agent to update the thread before closing. The agent writes "we got to X, the next move is Y" — one paragraph, not an essay.

The result: the next session boots loaded. The agent picks up where the last one stopped, without you having to recap anything.

**Keeping the thread honest is the single highest-leverage habit in this system.** A stale thread breaks the loop.

---

## 2. The compounding loop

Raw capture is cheap. What makes a note valuable is its connections.

The loop is: capture → file → link → MOC → review.

- **Capture**: any thought, quote, or finding goes to `00-Inbox/` immediately. Friction here kills the system.
- **File**: the Sorter moves inbox notes to the right folder (`01-Projects/`, `02-Areas/`, `03-Resources/`) and adds frontmatter. Notes stop being piles and start being findable.
- **Link**: the Connector adds `[[wikilinks]]` between notes that share concepts. This is where the graph gets its edges.
- **MOC**: Maps of Content (`MOC/` folder) are notes that link to a cluster of related notes. They're the index into an Area. The Architect builds and maintains them. MOCs are what let you navigate a large vault without searching — you follow the structure.
- **Review**: `/review` (weekly) and `/vault-audit` (full audit) surface orphaned notes, broken links, stale content, and concepts that deserve their own note. Review closes the loop — it's what turns growth into refinement.

Notes that are only filed get searched. Notes that are filed, linked, and pointed to by a MOC get *used*.

---

## 3. Why subagents

A single do-everything prompt gets worse as the system grows. Context fills up with irrelevant capabilities, the routing decisions become ambiguous, and the agent starts hedging.

The crew design cuts this problem at the root. Each agent has a bounded role, a specific input/output contract, and its own context. The dispatcher routes your message to the right agent before the agent even starts. The agents chain through the dispatcher — the Sorter can signal that the Connector should link a new batch, and the dispatcher routes accordingly (agents suggest; they don't call each other directly) — but each step is handled by a focused agent with the right capabilities loaded.

The registry (`.claude/references/agents-registry.md`) is the routing table. It's also the contract: if you add a custom agent via the Architect, it gets a row in the registry, and the dispatcher starts routing to it immediately.

Skills (the `/` commands) are a tier above agents for complex multi-step workflows. The dispatcher checks skills first, before it checks agents. Skills run in the main conversation context, which lets them maintain multi-turn state and coordinate across agents in a single flow.

---

## 4. How to drive it

**Talk to it.** The dispatcher handles routing. You don't need to address agents by name. "Capture this idea: ..." goes to Scribe. "Find everything I've written about X" goes to Seeker. "Tidy up the inbox" triggers `/inbox-triage`.

**Let agents chain.** If Sorter suggests "Connector should link this note," say yes. The chaining is the system working as designed.

**Run `/review` weekly.** This is what prevents the vault from drifting — orphaned notes get caught early, before they multiply.

**Keep `CONVENTIONS.md` as the contract.** Frontmatter schema, naming rules, wikilink style, and epistemic tags all live there. Agents apply it automatically; if you want to change a convention, change it there first so every agent inherits the update.

**Update the continuous-thread at the end of every session.** One paragraph. "We did X. Open thread: Y. Next move: Z." This is not overhead — it's what makes the next session worth having.

---

## 5. The growth loop

Most knowledge systems are passive: they organize what you put in. This vault can also grow itself.

The mechanism is the growth loop, driven by three components:

- **Researcher** — reads `Meta/knowledge-map.md` (the vault's target domains and known gaps) and researches the highest-priority gap from authoritative external sources (papers, documentation, the web). Produces concept notes: 300–800 words, frontmatter, epistemic tags, sources cited.
- **Connector** — wires every new note into the existing knowledge graph (wikilinks, MOC entries). The Researcher creates; the Connector compounds.
- **`/expand-vault`** — runs that sequence as a loop: pick a gap → researcher creates a note → connector wires it → reflect on what landed and what's now visible → pick the next gap → repeat. Each pass leaves the vault more connected than before.

`/research-continue` resumes a previous researcher session without losing the queue or context.

The difference this produces: a notebook grows linearly — one note in, one note filed. A vault running the growth loop grows the *connections* between notes as fast as the notes themselves, which means the value of each new note compounds on top of all the notes before it. That is what turns a note-taking system into a knowledge base.

The growth engine ships by default and can be removed at bootstrap if the project doesn't need it.
