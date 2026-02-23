# Claude Cowork — Custom Skills

Custom skills for Claude Cowork to accelerate backend development and AI integration workflows.

---

## Folder Structure

Your Cowork working directory lives at:

```
/Users/sarang.shravagi/codes/claude/
├── .claude/
│   └── skills/                        ← Cowork reads active skills from here
│       ├── backend-boilerplate/
│       │   └── SKILL.md
│       ├── code-to-readme/
│       │   └── SKILL.md
│       └── ai-llm-scaffolder/
│           └── SKILL.md
│
└── skills/                            ← This repo (source of truth for git)
    ├── README.md
    ├── .gitignore
    ├── install.sh
    ├── backend-boilerplate/
    │   └── SKILL.md
    ├── code-to-readme/
    │   └── SKILL.md
    └── ai-llm-scaffolder/
        └── SKILL.md
```

The `skills/` folder is your git-tracked source of truth.
The `.claude/skills/` folder is where Cowork actually reads them from at runtime.

---

## Skills

### `backend-boilerplate`
Generates complete backend scaffolding for Java (Spring Boot) and Python (FastAPI / Flask / Django).
- Full CRUD layers: Controller → Service → Repository → Model → DTO → Mapper
- **Trigger:** *"scaffold a User API in Spring Boot"*, *"create a FastAPI service for Orders"*, *"generate controller and service for Product"*

### `code-to-readme`
Generates professional README and technical documentation directly from code.
- Infers tech stack, API endpoints, config vars, and test setup from the code itself
- **Trigger:** *"write a README for this"*, *"document this project"*, *"generate docs for my API"*

### `ai-llm-scaffolder`
Scaffolds production-ready Python code for LLM and AI integrations.
- Supports: OpenAI, Anthropic Claude, RAG pipelines, tool/function calling, streaming, embeddings, vector stores
- **Trigger:** *"integrate Claude API into my app"*, *"build a RAG pipeline"*, *"set up tool calling"*, *"add streaming responses"*

---

## Installation

### Option 1 — Run the install script (recommended)

From inside the `skills/` directory:

```bash
cd /Users/sarang.shravagi/codes/claude/skills
chmod +x install.sh
./install.sh
```

This copies all skills into `.claude/skills/` so Cowork picks them up immediately.

### Option 2 — Symlink (auto-syncs edits without reinstalling)

```bash
SKILLS_REPO=/Users/sarang.shravagi/codes/claude/skills
SKILLS_ACTIVE=/Users/sarang.shravagi/codes/claude/.claude/skills

ln -sf "$SKILLS_REPO/backend-boilerplate" "$SKILLS_ACTIVE/backend-boilerplate"
ln -sf "$SKILLS_REPO/code-to-readme"      "$SKILLS_ACTIVE/code-to-readme"
ln -sf "$SKILLS_REPO/ai-llm-scaffolder"   "$SKILLS_ACTIVE/ai-llm-scaffolder"
```

With symlinks, any edit you make inside `skills/` is live in Cowork instantly — no reinstall needed.

### Option 3 — Manual copy

```bash
cp -r /Users/sarang.shravagi/codes/claude/skills/backend-boilerplate \
      /Users/sarang.shravagi/codes/claude/.claude/skills/

cp -r /Users/sarang.shravagi/codes/claude/skills/code-to-readme \
      /Users/sarang.shravagi/codes/claude/.claude/skills/

cp -r /Users/sarang.shravagi/codes/claude/skills/ai-llm-scaffolder \
      /Users/sarang.shravagi/codes/claude/.claude/skills/
```

---

## Adding a New Machine

Clone the repo into your Cowork working directory and run the install script:

```bash
cd /Users/<your-username>/codes/claude
git clone <your-repo-url> skills
cd skills && ./install.sh
```

---

## Updating a Skill

1. Edit the `SKILL.md` file inside `skills/<skill-name>/`
2. If using symlinks — change is live immediately in Cowork
3. If using copy — re-run `./install.sh` to push the update to `.claude/skills/`
4. Commit and push:

```bash
cd /Users/sarang.shravagi/codes/claude/skills
git add .
git commit -m "update: <what changed and why>"
git push origin main
```
