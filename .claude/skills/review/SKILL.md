---
name: review
description: Resurface what compounds. Use for "review", "what did I add", "what should I revisit", "weekly review", "what's emerging". Surfaces recent additions, emerging clusters, stale-but-valuable notes, and open threads — then appends decisions to Meta/decisions.md.
---

# /review — the resurfacer

Turns accumulation into compounding. Steps:
1. **Recent:** list notes created/modified in the last 7 days (`git log --since='7 days ago' --name-only` or file mtimes). Summarize what landed.
2. **Emerging:** scan for concepts mentioned in 3+ notes that have no note of their own → suggest creating them (hand to Architect/Scribe).
3. **Revisit:** surface 2–3 notes not touched in 30+ days that connect to recent work (hand to Connector for relevance).
4. **Open threads:** read `Meta/continuity/continuous-thread.md`; restate the open threads + next move.
5. **Decisions:** if the session made load-bearing choices, append them to `Meta/decisions.md`.
Output: a short digest (Recent / Emerging / Revisit / Threads). Keep it scannable.
