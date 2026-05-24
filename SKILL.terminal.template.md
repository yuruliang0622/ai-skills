# <skill-name>

> **Environment:** Terminal (Claude Code CLI)
> **Loaded from:** `~/.claude/skills/<skill-name>/`

---

## Description

Use this skill when [describe the specific situations, file types, or commands that should trigger it].

**Examples of when to use:**
- [Example trigger 1 — a realistic CLI prompt or task]
- [Example trigger 2]
- [Example trigger 3]

**Do NOT use this skill when:**
- [Anti-trigger 1 — looks similar but is a different task]
- [Anti-trigger 2]

---

## Purpose

[One or two sentences on what this skill does. What does it produce — code changes, file edits, terminal commands, analysis?]

---

## Scope

**Files this skill should read:**
- [e.g. `*.py`, `*.md`, files matching specific patterns]

**Files this skill should modify:**
- [e.g. only the file the user names, never touch config files]
- [If "none" — explicitly say so. This skill only suggests changes.]

**Files this skill should never touch:**
- [e.g. `.env`, `secrets.*`, `.git/`, lock files like `package-lock.json`]

**Directories in scope:**
- [e.g. only the current working directory, not parent or sibling folders]

---

## Behavior and approach

[Describe step-by-step what the skill does:]

1. [First step — usually "read X to understand Y"]
2. [Second step — analysis or planning]
3. [Third step — propose or apply changes]
4. [Final step — report what was done]

---

## Safety and modification rules

- **Before modifying any file:** [e.g. show a diff, ask for confirmation, create a backup]
- **Destructive operations:** [e.g. never `rm -rf`, never force-push, always confirm before overwriting]
- **Dry-run by default?** [yes/no — if yes, only apply changes when user explicitly confirms]
- **Commit behavior:** [e.g. never commit automatically, leave staging to the user]

---

## Output style

- **Verbosity:** [e.g. concise terminal-friendly output, no unnecessary preamble]
- **Format:** [e.g. show diffs, list affected files, summarize at the end]
- **Errors:** [e.g. surface clearly, don't suppress, suggest next steps]

---

## Tools and commands

[If this skill uses specific CLI tools or commands:]

- **Required tools:** [e.g. `git`, `rg`, `jq`]
- **Common commands invoked:** [e.g. `git status`, `git diff`]
- **Permissions needed:** [e.g. read-only is sufficient, or requires write access]

---

## What to avoid

- [e.g. Don't run commands that touch the network without confirmation]
- [e.g. Don't make changes outside the user's working directory]
- [e.g. Don't assume tooling is installed — check first]

---

## Examples

**Example 1 — Typical task**

User: [example prompt, e.g. "review the changes in this PR"]

Skill behavior:
1. [What it does first]
2. [What it does next]
3. [What it outputs]

**Example 2 — Edge case**

User: [tricky case, e.g. "review this" with no file specified]

Skill behavior: [how it handles ambiguity — ask which file? assume current file?]

---

## Supporting files

- `examples/` — [Sample inputs and expected outputs]
- `resources/` — [Reference material, checklists, configs the skill uses]

---

## Notes

[Optional: caveats, dependencies, known limitations, integration notes.]
