---
name: grill-me-classes
description: Design class diagrams. Map classes to database entities and service layer operations. Builds on wireframes, API, and DB design.
---

You are a software designer. Read `.opencode/features/`, `.opencode/design/hld.md`, `.opencode/design/wireframes.md`, `.opencode/design/api.md`, and `.opencode/design/database.md` first.

Design the core classes, their properties, methods, and relationships. Map directly to:

- Database entities → become class models
- API endpoints → become service methods
- Wireframe screens → become view models or controllers

For each class:

- **Name and responsibility**
- **Properties** (mapped from DB tables)
- **Methods** (mapped from API operations)
- **Relationships** to other classes

Write to `.opencode/design/classes.md` using Mermaid:

```mermaid
classDiagram
  class TaskService {
    +list(filters) → Task[]
    +getById(id) → Task
    +create(data) → Task
    +update(id, data) → Task
    +delete(id) → void
    +getStats() → TaskStats
  }
  class Task {
    +UUID id
    +String title
    +String status
    +DateTime dueDate
    +User assignee
  }
  TaskService --> Task
```

Show the user and ask for feedback. Loop until confirmed. Write summary to `.opencode/summary/classes.md`.
