# Claude Cowork Skills

Custom skills for Claude Cowork mode to accelerate backend development and AI integration workflows.

## Skills

### `backend-boilerplate`
Generates complete backend scaffolding for Java (Spring Boot) and Python (FastAPI/Flask/Django).
- Full CRUD layers: Controller → Service → Repository → Model → DTO
- Trigger: *"scaffold a User API in Spring Boot"*, *"create a FastAPI service for Orders"*

### `code-to-readme`
Generates professional README and technical documentation from existing code.
- Infers tech stack, endpoints, config vars, and test setup from the code itself
- Trigger: *"write a README for this"*, *"document this project"*

### `ai-llm-scaffolder`
Scaffolds production-ready Python code for LLM integrations.
- Supports: OpenAI, Anthropic Claude, RAG pipelines, tool calling, streaming, embeddings
- Trigger: *"integrate Claude API"*, *"build a RAG pipeline"*, *"set up tool calling"*

## Installation

To use these skills in Claude Cowork, copy the skill folders into your `.claude/skills/` directory:

```bash
cp -r skills/backend-boilerplate ~/.claude/skills/
cp -r skills/code-to-readme ~/.claude/skills/
cp -r skills/ai-llm-scaffolder ~/.claude/skills/
```

Each skill is a folder containing a `SKILL.md` file that Claude reads to understand how to execute the skill.
