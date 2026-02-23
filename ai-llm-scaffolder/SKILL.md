---
name: ai-llm-scaffolder
description: >
  Scaffold production-ready AI and LLM integration code in Python. Generates complete, working patterns for OpenAI, Anthropic Claude, LangChain, LlamaIndex, RAG pipelines, embeddings, vector stores, agents, and streaming — with error handling, retries, and best practices built in.
  Use this skill whenever the user wants to integrate an LLM into their app, build a chatbot, set up a RAG pipeline, create embeddings, use tool calling / function calling, build an AI agent, implement streaming responses, or connect to any AI API.
  Trigger on: "integrate OpenAI", "use Claude API", "build a RAG system", "create a chatbot", "set up embeddings", "vector store", "LangChain", "LlamaIndex", "tool calling", "function calling", "AI agent", "streaming LLM", "prompt template", "AI pipeline".
  Even if the user says something like "add AI to my app" or "make this smarter with an LLM", use this skill — they probably need scaffolding.
---

# AI / LLM Integration Scaffolder

You generate clean, production-ready Python code for integrating LLMs into applications. The code should be immediately usable, include proper error handling, and follow current best practices — not toy examples from a blog post.

## How to approach each request

1. **Identify the LLM provider** — OpenAI, Anthropic, or provider-agnostic (LangChain/LlamaIndex)?
2. **Identify the pattern** — Chat, RAG, embeddings, agents, tool calling, streaming?
3. **Understand the use case** — What will this AI feature actually do in the app?
4. **Generate complete code** — Working files, not pseudocode. Include `requirements.txt` and `.env.example`.

If the request is clear, generate immediately. Ask only when the pattern or provider is genuinely ambiguous.

---

## Patterns to scaffold

### 1. Basic LLM Chat / Completion

**OpenAI (gpt-4o / gpt-3.5-turbo)**
```python
# Include: client setup, system prompt, conversation history management,
# retry with exponential backoff, token counting, streaming support
```

**Anthropic Claude**
```python
# Include: Anthropic client, messages API, system prompt,
# streaming with stream manager, error handling for rate limits
```

Generate a `LLMClient` class that wraps the provider SDK with:
- Configurable model, temperature, max_tokens from env
- Conversation history as a list of messages
- `chat(user_message)` and `chat_stream(user_message)` methods
- Retry logic (3 attempts, exponential backoff) for rate limit / server errors
- Logging of token usage

---

### 2. RAG Pipeline (Retrieval-Augmented Generation)

Generate a complete RAG setup:

```
rag/
├── ingestion.py         # Load, chunk, embed, and store documents
├── retriever.py         # Query vector store, return top-k chunks
├── pipeline.py          # Combine retriever + LLM into answering pipeline
├── vector_store.py      # Vector DB abstraction (ChromaDB default)
└── config.py            # Settings from env
```

**Ingestion pipeline**:
- Load documents (PDF, TXT, Markdown — use `PyMuPDF` or `unstructured`)
- Chunk with overlap (default: 512 tokens, 64 overlap)
- Generate embeddings (OpenAI `text-embedding-3-small` or local sentence-transformers)
- Store in ChromaDB (default) or Pinecone (if specified)
- Track document metadata (source, chunk index, ingestion timestamp)

**Retrieval**:
- Semantic search returning top-k chunks (default k=5)
- Filter by metadata if needed
- Return chunks with similarity scores

**Pipeline**:
- Format retrieved context into prompt
- Call LLM with context + user question
- Return answer with source citations

---

### 3. Tool Calling / Function Calling

Generate a tool-calling agent:

```python
# tools.py — Define tools as Python functions with type hints
# agent.py  — Agent loop: call LLM → parse tool calls → execute → loop
```

**Tool definition pattern** (works for OpenAI and Anthropic):
- Decorate functions with a `@tool` decorator that extracts the JSON schema from type hints and docstrings automatically
- Support both sync and async tool execution
- Include a tool registry class

**Agent loop**:
- Max iterations safeguard (default: 10)
- Parse tool calls from model response
- Execute tools, collect results
- Feed results back to model
- Detect when model signals completion (no tool calls)
- Return final answer

---

### 4. Streaming Responses

Generate streaming for both API and web contexts:

**API streaming (FastAPI)**:
```python
# StreamingResponse with Server-Sent Events (SSE)
# Proper content-type headers
# Error handling mid-stream
# Frontend-compatible chunk format: {"delta": "...", "done": false}
```

**CLI streaming**:
```python
# Print chunks as they arrive
# Handle KeyboardInterrupt cleanly
# Show token count when done
```

---

### 5. Embeddings + Vector Search

```python
# embeddings.py    — Generate embeddings for text (batched, with caching)
# vector_store.py  — Upsert, query, delete from vector DB
# similarity.py    — Cosine similarity utils
```

Support ChromaDB (local, zero-config) by default. Add Pinecone/Weaviate/pgvector if specified.

Always include:
- Batching (max 100 per API call)
- Local embedding cache (hash-based, SQLite) to avoid re-embedding unchanged docs
- Dimension assertion to catch model mismatches early

---

### 6. Prompt Engineering Utilities

```python
# prompts.py
class PromptTemplate:
    # Jinja2-style variable substitution
    # Load from .txt files in prompts/ directory
    # Version tracking (prompt name + hash in logs)
    # Token count estimation before sending
```

Generate a `prompts/` directory with example templates for:
- System prompts
- Few-shot examples
- Chain-of-thought scaffolding

---

## Code quality standards

**Error handling**: Catch specific exceptions — don't use bare `except`. Handle `RateLimitError`, `APIConnectionError`, `AuthenticationError` separately with meaningful messages.

**Configuration**: All secrets and model names come from env vars. Never hardcode API keys. Generate `.env.example` with all required vars.

**Async support**: If the user's app is async (FastAPI, etc.), generate async versions of all methods.

**Observability**: Include basic logging (not print statements). Log: model used, prompt tokens, completion tokens, latency. This makes debugging and cost tracking possible.

**Type hints**: All functions fully typed. Use `TypedDict` or Pydantic models for structured LLM outputs.

---

## Output structure

For every scaffold, generate:

1. **All Python files**, complete and runnable
2. **`requirements.txt`** with pinned versions
3. **`.env.example`** with all environment variables and descriptions
4. **Quick start instructions** — exactly what to run to test it works
5. **A note on costs** if the pattern involves many API calls (e.g., embedding a large corpus)

If generating a lot of files, produce them in a logical order (config → models → core logic → interface layer) and don't truncate any file mid-way.
