---
name: research-continue
description: >
  Resume the Researcher agent's work from where it left off. Reads the state file
  and research queue, shows what was done last and what's next, then launches
  the Researcher to continue.
  Triggers:
  EN: "continue researching", "resume research", "pick up where we left off", "research continue".
  ES: "continuar investigando", "retomar investigación", "seguir investigando".
---

# Research Continue — Resume Researcher Agent

You are resuming the Researcher agent's work. This skill bridges sessions by loading prior state and launching the Researcher with full context.

## Golden Rule: Language

**Always respond to the user in their language.** Match the language the user writes in.

---

## Process

### Step 1: Load State

Read these files in order:
1. `Meta/states/researcher.md` — last session's state, interpretations, and progress
2. `Meta/states/researcher-queue.md` — the full work queue with completion status
3. Check `00-Inbox/` for any notes with `status: draft` and `resume-from: true` in frontmatter — these are partial work from the previous session

### Step 2: Present Summary

Show the user:

```
Research Status

Last session: {{date}} — {{brief summary}}

Completed:
{{list of completed queue items}}

In progress:
{{any partial work or drafts}}

Next up:
1. {{next queue item}}
2. {{second queue item}}
3. {{third queue item}}

Domains: {{X}}/{{total}} complete
```

### Step 3: Confirm and Launch

Ask the user:
- "Continue with the next item in the queue?"
- Or: "Want to reprioritize or research something specific?"

Then launch the Researcher agent with the full context from the state file, so it can pick up exactly where the previous session left off.

### Step 4: Post-it Update

After the Researcher finishes, ensure the state file and queue are updated (the Researcher handles this internally via its checkpoint discipline).
