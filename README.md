# ai-skills

A personal collection of skills for use with Claude. Skills are organized by the environment they run in: **desktop** (Claude.ai web/app) or **terminal** (Claude Code CLI).

## What's a skill?

A skill is a folder containing a `SKILL.md` file (the definition) plus any supporting examples or resources. The `SKILL.md` describes when Claude should activate the skill and how it should behave.

## Repository structure

```
ai-skills/
├── README.md                          # This file — index of all skills
├── install.sh                         # Syncs terminal skills to ~/.claude/skills/
├── skills-desktop/                    # Skills for Claude.ai (web/app)
│   └── <skill-name>/
│       ├── SKILL.md
│       ├── CHANGELOG.md
│       ├── examples/
│       └── resources/
├── skills-terminal/                   # Skills for Claude Code (CLI)
│   └── <skill-name>/
│       ├── SKILL.md
│       ├── CHANGELOG.md
│       ├── examples/
│       └── resources/
├── templates/
│   ├── SKILL.desktop.template.md      # Template for desktop skills
│   └── SKILL.terminal.template.md     # Template for terminal skills
└── .github/
    └── workflows/
        └── validate.yml               # Optional: validates SKILL.md on commit
```

## Skills in this collection

### Desktop skills (Claude.ai)

<!-- List desktop skills here with one-line descriptions -->
- [independent-thinking-coach](./desktop/independent-thinking-coach/) — daily critical thinking practice
- [interview-coach](./desktop/interview-coach/) — coding interview coach


### Terminal skills (Claude Code)

<!-- List terminal skills here with one-line descriptions -->

- _(none yet)_

## Usage

### For desktop skills (Claude.ai)

Desktop skills are used by copying their `SKILL.md` content into a Claude.ai Project's custom instructions, or wherever you manage skills in Claude.ai.

Workflow:
1. Open `skills-desktop/<skill-name>/SKILL.md`
2. Copy the contents
3. Paste into your Claude.ai Project's instructions
4. The skill is now active in that Project

### For terminal skills (Claude Code)

Terminal skills are installed to `~/.claude/skills/` so Claude Code can read them.

First-time setup:
```bash
git clone https://github.com/yuruliang0622/ai-skills.git
cd ai-skills
chmod +x install.sh
./install.sh
```

Updating skills:
```bash
cd ai-skills
git pull
./install.sh
```

### Adding a new skill

**Desktop skill:**
```bash
mkdir -p skills-desktop/<new-skill-name>
cp templates/SKILL.desktop.template.md skills-desktop/<new-skill-name>/SKILL.md
# Edit the SKILL.md to fill in content
# Update this README to list the new skill
```

**Terminal skill:**
```bash
mkdir -p skills-terminal/<new-skill-name>
cp templates/SKILL.terminal.template.md skills-terminal/<new-skill-name>/SKILL.md
# Edit the SKILL.md to fill in content
# Update this README to list the new skill
# Then sync to local: ./install.sh
```

## Conventions

- **Folder names:** lowercase, hyphen-separated, descriptive (`code-reviewer`, not `coach1`).
- **SKILL.md format:** every skill follows its environment's template.
- **Descriptions:** the most important part of any skill. Be specific about *when* the skill should and shouldn't trigger.
- **Changelogs:** optional but useful — short notes explaining why a skill changed.

## License

Personal use. Adapt as you like.
