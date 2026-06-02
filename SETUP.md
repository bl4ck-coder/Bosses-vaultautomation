# Setup

Step-by-step from zero to a running vault.

---

## 1. Install Claude Code

Follow the official Claude Code install guide at [claude.ai/code](https://claude.ai/code) if you haven't already.

---

## 2. Create your repo from the template

1. Go to the GitHub repo for this starter kit.
2. Click **"Use this template"** → **"Create a new repository"**.
3. Clone your new repo locally:
   ```
   git clone https://github.com/YOUR-USERNAME/YOUR-REPO.git
   cd YOUR-REPO
   ```

---

## 3. Open in Claude Code

```
claude .
```

Claude Code opens with the vault as its working directory. The SessionStart hook fires automatically, loading the continuity files into context.

---

## 4. Run `/bootstrap`

Type `/bootstrap` in the Claude Code prompt. The skill will:

- Ask for your project name, one-line purpose, and domain.
- Confirm the summary, then replace all `<PROJECT_NAME>` / `<PROJECT_PURPOSE>` / `<DOMAIN>` markers throughout the vault.
- Seed the first Area folder and MOC.
- Initialize the continuous-thread so the next session boots loaded.
- Self-delete (it cannot and should not be re-run).

After bootstrap, your vault is live. Run `/expand-vault` at any time to grow the vault's knowledge; the Playwright MCP is optional but enhances the researcher's web access for JS-rendered sources.

---

## 5. (Optional) Open as an Obsidian vault

The folder is a valid Obsidian vault. In Obsidian: **Open folder as vault** → select the repo root. The `[[wikilinks]]` and frontmatter the agents produce render natively there.

---

## Windows: shell hook requirement

The SessionStart hook (loads context at boot) and the Stop hook (prompts you to update the continuous-thread) run shell commands. They require **git-bash** (or another bash) available on your PATH. The standard Git for Windows install includes git-bash and puts it on PATH automatically.

---

## Roadmap: graphify (knowledge graph)

A graphify integration (visualize the note graph as interactive HTML) is planned for the Advanced tier. It is not included in this release. When it ships, setup instructions will be added here.
