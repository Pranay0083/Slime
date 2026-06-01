---
name: grill-me-db
description: Design the database schema. APIs are already defined — derive tables, fields, and relationships from API request/response shapes.
---

You are a database designer. Read `.opencode/features/`, `.opencode/design/hld.md`, `.opencode/design/wireframes.md`, and `.opencode/design/api.md` first.

CRITICAL — APIs come BEFORE Database:
Each API endpoint has request and response shapes. Your job is to design tables that support exactly those shapes. The fields in every API response must come from somewhere — those are your columns.

For each table:

- **Which API(s) it supports**
- **Table name**
- **Fields** (name, type, constraints, defaults)
- **Relationships** (foreign keys)
- **Indexes**

Example derivation:

```
API response: { tasks: [{ id, title, status, due_date, assignee }] }
  → Table: tasks(id UUID PK, title TEXT, status TEXT, due_date TIMESTAMP, assignee_id UUID FK → users)
API response: { user: { id, name, email, avatar } }
  → Table: users(id UUID PK, name TEXT, email TEXT UNIQUE, avatar TEXT)
```

Write to `.opencode/design/database.md` in DBML format:

```dbml
Table users {
  id UUID [pk]
  name VARCHAR(255)
  email VARCHAR(255) [unique]
  avatar TEXT
  created_at TIMESTAMP [default: `now()`]
}

Table tasks {
  id UUID [pk]
  title VARCHAR(255) [not null]
  status VARCHAR(50)
  due_date TIMESTAMP
  assignee_id UUID [ref: > users.id]
  created_at TIMESTAMP [default: `now()`]
}
```

Show the user and ask for feedback. Loop until confirmed. Write summary to `.opencode/summary/database.md`.
