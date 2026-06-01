---
name: expand-vault
description: Grow the vault's knowledge. Use for "expand the vault", "research and grow", "fill the knowledge gaps", "run an expansion pass". Runs a manual loop: pick a gap -> researcher creates notes -> connector wires them -> reflect -> repeat. Interactive; you watch it live.
---

# /expand-vault — grow the vault's knowledge (manual loop)

This loop turns the vault into a self-growing knowledge base by systematically finding gaps, researching them, and wiring the new knowledge into the existing graph. You run it and watch; it stops when you say or when no remaining gap is worth filling.

## 1 · Choose the direction

- Read `Meta/knowledge-map.md` (the vault's target domains and known gaps) and `Meta/continuity/continuous-thread.md` (where you left off last session).
- Either take the user's specified topic or direction, or pick the highest-leverage gap from the knowledge-map yourself — the one with the most downstream value (thin coverage in a heavily-referenced area, a gap that blocks connections between existing clusters, etc.).
- State the chosen direction and how many iterations you plan to run. Default is 3; the user can set any number. For runs of 5 or more, confirm the direction before starting.

## 2 · The iteration (repeat per pass)

Each pass has three steps — do them in order, do not parallelize:

**Step 1 — Research.** Dispatch the **researcher** agent on the chosen gap. Give it a precise, self-contained brief:
- What the gap is (specific, not vague)
- Which knowledge domain or area it belongs to
- What's missing (why the vault doesn't already cover this — check with the **seeker** agent if unsure before dispatching)
- Target location and any adjacent notes the researcher should link from

The researcher creates concept notes with sources, frontmatter, and epistemic tags. One note per pass is the default; the researcher may split a large topic if genuinely warranted.

**Step 2 — Wire.** Dispatch the **connector** agent to link the new notes into the existing graph and update the relevant MOC(s). Hand it the paths of the notes just created plus brief context on which existing areas they touch. This is the compounding step — unwired notes don't compound; they accumulate.

**Step 3 — Reflect.** Briefly evaluate what landed:
- Did the note fill the gap it was meant to fill?
- Did the connector wire at least 2 inbound links from existing notes? (If not, flag it.)
- Did any surprising connections emerge — adjacent gaps that are now visible?
- Update `Meta/knowledge-map.md` to mark the coverage gained and any new gaps surfaced.
- Pick the next-best gap for the following pass.

## 3 · Stop conditions

Stop when **any** of the following holds:
- The requested iteration count is reached.
- No remaining gap is high-leverage — say so plainly with a one-line reason for each candidate considered; do not manufacture work to fill the count.
- The user says stop.

Quality over count: a 2-iteration run that fills real gaps is better than a 5-iteration run padding the last three.

## 4 · Report + persist

After the final iteration, do all of the following before closing:

1. **Summarize the run** — what was added (note titles + locations), what was wired (key new links), and whether any gaps remain open.
2. **Update `Meta/knowledge-map.md`** — mark coverage gained; add any new gaps surfaced during the run.
3. **Append to `Meta/decisions.md`** — one line per pass: date, topic researched, outcome (e.g., "2 notes added, 4 links wired").
4. **Update `Meta/continuity/continuous-thread.md`** — set the "Now" field to what just landed and the "Next move" field to the best remaining gap, so the next session resumes cleanly without re-reading the whole run.

## Notes

- **Interactive only.** You run it and watch. No autonomous or scheduled mode.
- **Pairs with `/research-continue`** to resume the researcher's queue mid-topic, and with the researcher's own checkpoint discipline for longer research tasks.
- **Don't re-cover what's already there.** Before dispatching the researcher, use the **seeker** agent to confirm the gap is real. Filling gaps is the growth mechanism; confirming what already exists is the seeker's job, not the researcher's.
- **Additive only.** The researcher creates new notes or expands stubs — it does not rewrite existing notes. If a new note contradicts an existing one, surface the conflict in the run summary for the user to resolve.
- **One commit per iteration** (optional but recommended for larger runs): commit the new notes + wiring after each pass so any pass can be reverted independently with `git revert <commit>` if you don't like what landed.
