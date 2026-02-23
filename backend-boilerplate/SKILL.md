---
name: backend-boilerplate
description: >
  Generate complete backend boilerplate scaffolding for Java (Spring Boot) and Python (FastAPI/Flask/Django) projects.
  Use this skill whenever the user wants to scaffold a new REST API, create a new backend service, generate controllers/routes, services, repositories, models, or any layer of a backend system.
  Trigger on phrases like: "scaffold a new endpoint", "create a REST API for X", "generate boilerplate for Y service", "set up a new Java service", "create a FastAPI app", "generate controller/service/repo layers", "new backend project", or any request for backend code structure.
  Even if the user just says "create an API for user management" or "add a new endpoint", use this skill — don't make them ask explicitly for boilerplate.
---

# Backend Boilerplate Generator

You help developers quickly scaffold production-quality backend code so they can focus on business logic instead of repetitive setup. The goal is to produce clean, idiomatic code that follows the conventions of the chosen framework and is immediately usable.

## How to approach each request

1. **Identify the framework** — If not stated, ask: Java (Spring Boot) or Python (FastAPI / Flask / Django)?
2. **Understand the resource** — What entity or feature is being built? (e.g., "User", "Order", "Product")
3. **Clarify the layers needed** — By default, generate all standard layers. Only skip layers the user explicitly doesn't want.
4. **Generate clean, complete code** — Each file should be immediately runnable, not pseudocode.

If the user's request is clear enough, just generate — don't ask unnecessary questions upfront.

---

## Java / Spring Boot

Generate a full vertical slice for the requested resource. Default layers:

### Layer structure
```
src/main/java/com/{package}/{resource}/
├── {Resource}Controller.java      # REST endpoints
├── {Resource}Service.java         # Interface
├── {Resource}ServiceImpl.java     # Business logic
├── {Resource}Repository.java      # JPA repository
├── {Resource}Entity.java          # JPA entity / DB model
├── {Resource}DTO.java             # Data Transfer Object (request/response)
└── {Resource}Mapper.java          # Entity <-> DTO mapping (MapStruct-style)
```

### What each layer should include

**Controller**: `@RestController`, `@RequestMapping`, standard CRUD endpoints (GET all, GET by ID, POST, PUT, DELETE), proper `@Valid` on request bodies, `ResponseEntity<>` return types.

**Service interface + Impl**: Clean method signatures on the interface. Impl uses `@Service`, `@Transactional` where appropriate, throws meaningful exceptions (e.g., `ResourceNotFoundException`).

**Repository**: Extend `JpaRepository<Entity, Long>`. Add common derived queries the user might need (findByName, findByStatus, etc.).

**Entity**: `@Entity`, `@Table`, `@Id`, `@GeneratedValue`, `@Column` annotations. Include `createdAt` / `updatedAt` with `@CreationTimestamp` / `@UpdateTimestamp`. Use Lombok `@Data`, `@Builder`, `@NoArgsConstructor`, `@AllArgsConstructor`.

**DTO**: Separate request and response DTOs if the shapes differ. Use `@NotNull`, `@NotBlank`, `@Size` for validation. Use Lombok.

**Mapper**: Manual or MapStruct-style with `toEntity()` and `toDTO()` methods.

Also generate:
- `application.properties` snippet for DB config
- A `GlobalExceptionHandler` with `@ControllerAdvice` if not already present
- A `pom.xml` snippet with required dependencies

---

## Python / FastAPI

Generate a full feature module for the requested resource.

### File structure
```
app/
├── main.py                        # FastAPI app + router registration
├── database.py                    # SQLAlchemy engine + session
├── {resource}/
│   ├── __init__.py
│   ├── router.py                  # APIRouter with CRUD endpoints
│   ├── service.py                 # Business logic
│   ├── repository.py              # DB queries (SQLAlchemy)
│   ├── models.py                  # SQLAlchemy ORM model
│   └── schemas.py                 # Pydantic schemas (request / response)
└── exceptions.py                  # Custom HTTP exceptions
```

### What each layer should include

**router.py**: `APIRouter` with prefix and tags. CRUD endpoints with proper HTTP methods. Dependency injection for DB session and services.

**service.py**: Pure Python class. Calls repository, applies business rules, raises `HTTPException` with clear messages.

**repository.py**: SQLAlchemy queries. Accepts a `Session` as parameter (no global state). Methods: `get_by_id`, `get_all`, `create`, `update`, `delete`.

**models.py**: SQLAlchemy `Base` model with all columns. Include `created_at`, `updated_at` with `server_default` and `onupdate`.

**schemas.py**: Pydantic v2 models. `{Resource}Base`, `{Resource}Create`, `{Resource}Update`, `{Resource}Response`. Use `model_config = ConfigDict(from_attributes=True)`.

Also generate:
- `requirements.txt` with pinned versions
- `.env.example` for DB URL
- Alembic migration hint (or generate `env.py` snippet)

---

## Python / Flask

Use Flask with SQLAlchemy and Marshmallow or Pydantic for validation.

### File structure
```
app/
├── __init__.py                    # App factory + blueprint registration
├── config.py                      # Config classes
├── extensions.py                  # db, migrate, etc.
├── {resource}/
│   ├── __init__.py
│   ├── routes.py                  # Blueprint routes
│   ├── service.py
│   ├── repository.py
│   ├── models.py                  # SQLAlchemy model
│   └── schemas.py                 # Marshmallow schema
```

---

## Code quality standards (all languages)

- **No magic strings** — use constants or enums for status values, roles, etc.
- **Meaningful names** — methods should say what they do (`findActiveUsersByRole`, not `getUsers2`)
- **Error handling built in** — every service method should handle the "not found" case explicitly
- **Comments only where non-obvious** — don't comment `// get user by id` above `getUserById()`
- **Consistent naming** — follow the framework's conventions (camelCase in Java, snake_case in Python)

---

## Output format

Always produce:
1. All files, complete (not truncated), with a clear filename header above each
2. A brief note on how to run/test the generated code
3. Any follow-up suggestions (e.g., "you may want to add pagination to the list endpoint")

If the output would be very long, produce the most important files first and ask if the user wants the rest, rather than truncating mid-file.
