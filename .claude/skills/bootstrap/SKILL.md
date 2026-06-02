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
3. Want the **growth engine** (researcher + `/expand-vault` + `/research-continue`)? It ships by default and can be pruned if the user doesn't want the vault to actively research and grow its own knowledge — yes/no. *(If no, remove the researcher agent and the two skills.)*
4. Want the **Advanced** tier? (synthesizer, critic, `/output`, agent-factory (`/create-agent`, `/manage-agent`), graphify, `/defrag`, `/tag-garden`, `/deep-clean`) — yes/no. *(Advanced — not in this release; record the answer and note what to enable when the user upgrades.)*
5. Want **Integrations**? (transcriber) — yes/no.

## 2 · Fill templated markers
Replace `<PROJECT_NAME>`, `<PROJECT_PURPOSE>`, `<DOMAIN>` in `CLAUDE.md` (and anywhere else they appear) with the interview answers. Seed `Meta/user-profile.md` (Name/Project/Domain/Preferences).

## 3 · Prune to the chosen tiers
Delete agent/skill folders the user declined. The growth engine (researcher + `/expand-vault` + `/research-continue`) ships by default — prune it only if the user explicitly opted out in the interview. Advanced and Integration tiers are not present in this release; skip if they weren't shipped.

## 4 · Regenerate the registry
Rewrite `.claude/references/agents-registry.md` so its agent + skill tables list ONLY the surviving roster. A dangling row mis-routes the dispatcher — this step is mandatory.

## 5 · Seed structure
- Write `MOC/HOME.md`: project name, purpose, and a link to the first Area.
- Create `02-Areas/<first-area-from-domain>/` with a starter `<area> MOC.md` (use `_templates/moc.md`).
- Initialize `Meta/continuity/continuous-thread.md`: set `updated:` to today; under "Now" write "Vault bootstrapped <date>; project = <name>"; under "Next move" write "Capture the first note into 00-Inbox/".
- Append the bootstrap choices to `Meta/decisions.md`.
- Seed `Meta/knowledge-map.md` — fill the Domains table with 2–4 starter domains derived from the user's project and domain answers (Coverage: none), so the researcher + `/expand-vault` have real gaps to work from on first run.

## 6 · Print the first move, then self-delete
Tell the user: "Your vault is live. Drop a thought in 00-Inbox/ or just talk to me — I'll capture, file, and link it." Then delete this skill folder:
`rm -rf .claude/skills/bootstrap`
