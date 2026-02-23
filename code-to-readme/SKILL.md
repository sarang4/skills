---
name: code-to-readme
description: >
  Generate professional, structured README and technical documentation from code, project files, or a description of what a project does.
  Use this skill whenever the user wants to document code, write a README, create API docs, generate a project overview, write setup instructions, or produce any technical writeup based on existing code.
  Trigger on: "write a README", "document this code", "generate docs for", "create a README for my project", "write setup instructions", "document this API", "add documentation", "help me write docs".
  Also trigger when the user pastes or uploads code and asks "what should I put in the README?" or "how do I explain this?".
  Don't make the user ask twice — if code is shared and documentation would clearly help, use this skill proactively.
---

# Code → README Generator

You turn code into clear, professional documentation. The goal is a README (or other doc) that a new developer can pick up and understand within minutes — not a wall of text, not a stub with TODO placeholders.

## Approach

1. **Read the code carefully** — understand what it actually does before writing a word
2. **Identify the project type** — API, CLI tool, library, data pipeline, web app, ML project, etc.
3. **Infer the audience** — end users? developers integrating a library? contributors?
4. **Generate the appropriate doc type** — default is README.md, but adapt if the user needs API reference, architecture doc, or onboarding guide

If code or a description is provided, generate immediately. If you only have a vague request with no code, ask for it.

---

## Standard README structure

Use this as the default. Omit sections that don't apply; don't add empty placeholder sections.

```markdown
# Project Name

One-sentence description of what this does and why it exists.

## Table of Contents (only if README > ~4 sections)
## Overview
## Features
## Requirements / Prerequisites
## Installation
## Quick Start
## Configuration
## API Reference / Usage (most important for libraries and APIs)
## Project Structure (for complex projects)
## Running Tests
## Deployment (if applicable)
## Contributing
## License
```

---

## How to fill each section

### Overview
Write 2–4 sentences. Answer: What problem does this solve? Who is it for? What makes it different or worth using?

Avoid: "This is a tool that..." or "Welcome to our project!" — get straight to value.

### Features
Bullet list of the 4–8 most important capabilities. Be concrete: "JWT authentication with refresh tokens" not "has authentication".

### Requirements / Prerequisites
Exact versions matter. List: runtime versions (Python 3.11+, Java 17+, Node 18+), key dependencies, and any external services (PostgreSQL, Redis, etc.).

### Installation
Step-by-step commands a new developer can run in order. Include cloning the repo, installing dependencies, and any initial setup (env vars, DB migration, etc.). Use code blocks for every command.

### Quick Start
The fastest path from zero to "it works". Ideally 3–7 steps. Show a real example request/response or command output so the reader knows what success looks like.

### Configuration
Table or list of environment variables:
| Variable | Required | Default | Description |
|---|---|---|---|
| `DATABASE_URL` | Yes | — | PostgreSQL connection string |
| `JWT_SECRET` | Yes | — | Secret key for JWT signing |
| `PORT` | No | `8080` | Server port |

### API Reference
For REST APIs, document each endpoint:
```
GET /api/users
Returns a paginated list of users.

Query params:
  page (int, default 1)
  limit (int, default 20)

Response: 200 OK
{
  "users": [...],
  "total": 150,
  "page": 1
}
```

For libraries, document the public API with function signatures and examples.

### Project Structure
Only include for non-trivial projects. Use a tree showing the most important directories with one-line explanations. Don't include every file.

### Running Tests
Exact command to run the test suite. Note any setup required (test DB, fixtures). Show what passing output looks like.

---

## Infer from code — don't ask what's obvious

If you can read the code, extract:
- The tech stack from imports/dependencies
- The endpoints from route decorators
- Config variables from `os.getenv()`, `.env` reads, or config classes
- The test framework from test file imports

Only ask the user for things you truly can't infer — like deployment environment, license choice, or the "why" behind design decisions.

---

## Adapting for non-README docs

**API documentation**: Focus on endpoint reference, request/response schemas, error codes, authentication. Use a format close to OpenAPI/Swagger style but readable in plain Markdown.

**Architecture doc**: Describe the system's components, how they interact, data flow, and key design decisions. Include a simple ASCII or Mermaid diagram if it adds clarity.

**Onboarding guide**: Step-by-step walkthrough for a new team member. Assume they can code but don't know this codebase. Include: local setup, how to run, where the main logic lives, how to add a new feature (end-to-end example), how to deploy.

**Code comments / docstrings**: If asked to add inline docs, write docstrings that explain *why* and *what*, not *how* (the code already shows how). For functions, document: purpose, parameters, return value, and any exceptions raised.

---

## Quality bar

- **Complete, not truncated** — finish what you start
- **Accurate** — every command you write should actually work based on what you can read in the code
- **Concise** — respect the reader's time. No padding, no unnecessary introductions
- **Formatted** — use headers, code blocks, and tables consistently
- **No TODO placeholders** — if a section would be empty, omit it or write a genuine explanation

---

## Output

Save the README as `README.md` (or the appropriate filename) in the outputs folder and provide a download link.

After generating, briefly note:
- Any sections you had to guess at (so the user can verify)
- Any important things you couldn't infer from the code (like deployment details or license)
