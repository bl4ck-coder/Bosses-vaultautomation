---
name: bootstrap
description: One-shot vault tailoring. Run ONCE after cloning the template. Use for "bootstrap", "set up this vault", "initialize", "tailor to my project". Interviews the user, fills the templated markers, prunes to the chosen tier, regenerates the registry, seeds the first MOC + Area, initializes the continuous-thread, then deletes itself.
---

# /bootstrap — tailor the kit to THIS project (run once)

> This skill self-deletes at the end. It must not be re-run.

## 1 · Interview (one pass, conversational)
Ask, then confirm a summary before acting:
1. Project name + one-line purpose.
2. Domain / field.
3. Want the **Advanced** tier? (researcher, synthesizer, critic, /output, /expand-vault, agent-factory, graphify) — yes/no. *(These are Advanced-tier skills — not in this release; record the answer and note what to enable when the user upgrades.)*
4. Want **Integrations**? (transcriber) — yes/no.

## 2 · Fill templated markers
Replace `<PROJECT_NAME>`, `<PROJECT_PURPOSE>`, `<DOMAIN>` in `CLAUDE.md` (and anywhere else they appear) with the interview answers. Seed `Meta/user-profile.md` (Name/Project/Domain/Preferences).

## 3 · Prune to the chosen tiers
Delete agent/skill folders the user declined. In Core, the shipped set is already minimal — if Advanced/Integrations weren't shipped yet, skip.

## 4 · Regenerate the registry
Rewrite `.claude/references/agents-registry.md` so its agent + skill tables list ONLY the surviving roster. A dangling row mis-routes the dispatcher — this step is mandatory.

## 5 · Seed structure
- Write `MOC/HOME.md`: project name, purpose, and a link to the first Area.
- Create `02-Areas/<first-area-from-domain>/` with a starter `<area> MOC.md` (use `_templates/moc.md`).
- Initialize `Meta/continuity/continuous-thread.md`: set `updated:` to today; under "Now" write "Vault bootstrapped <date>; project = <name>"; under "Next move" write "Capture the first note into 00-Inbox/".
- Append the bootstrap choices to `Meta/decisions.md`.

## 6 · Print the first move, then self-delete
Tell the user: "Your vault is live. Drop a thought in 00-Inbox/ or just talk to me — I'll capture, file, and link it." Then delete this skill folder:
`rm -rf .claude/skills/bootstrap`
