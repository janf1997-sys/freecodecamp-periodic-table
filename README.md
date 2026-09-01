# Periodic Table Database & CLI Search Engine

A command-line element search utility and relational database refactoring suite built with **PostgreSQL** and **Bash** as part of the freeCodeCamp **Relational Database Certification**.

The project involves database schema migration, data normalization, regex-based input handling, and formatted output reporting for chemical elements.

---

## 📌 Architecture & Query Workflow

```text
                     ┌──────────────────────────┐
                     │ User Runs ./element.sh   │
                     └─────────────┬────────────┘
                                   │
                 ┌─────────────────┴─────────────────┐
                 │                                   │
            (No Argument)                      (With Argument)
                 ▼                                   ▼
┌─────────────────────────────────┐ ┌─────────────────────────────────┐
│ Output Usage Prompt:            │ │ Determine Query Mode:           │
│ "Please provide an element as   │ │ • Atomic Number (Integer)       │
│  an argument."                  │ │ • Symbol / Name (String)        │
└─────────────────────────────────┘ └────────────────┬────────────────┘
                                                     │
                                                     ▼
                                    ┌─────────────────────────────────┐
                                    │ Multi-Table PostgreSQL Query    │
                                    │ (elements + properties + types) │
                                    └────────────────┬────────────────┘
                                                     │
                                   ┌─────────────────┴─────────────────┐
                                   │                                   │
                              (Found)                             (Not Found)
                                   ▼                                   ▼
┌──────────────────────────────────────────────┐ ┌────────────────────────────────────┐
│ Output Formatted Element Summary:            │ │ "I could not find that element in  │
│ Atomic number, name, symbol, type, mass,     │ │  the database."                    │
│ melting point, and boiling point.            │ └────────────────────────────────────┘
└──────────────────────────────────────────────┘
