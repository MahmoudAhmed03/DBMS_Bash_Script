# Bash DBMS (`DBMS_Bash_Script`)

A lightweight, SQL-inspired **Database Management System (DBMS)** implemented entirely in **Bash**, featuring both an interactive Command-Line Interface (CLI) and a graphical interface powered by **Zenity**.

It stores databases as directories and tables as delimiter-separated flat files paired with `.meta` schema files, supporting data types, column constraints, `WHERE` filtering, and `ORDER BY` sorting.

---

## Table of Contents
- [Features](#features)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Usage](#installation--usage)
  - [CLI Mode](#cli-mode)
  - [GUI Mode (Zenity)](#gui-mode-zenity)
- [Supported SQL Syntax](#supported-sql-syntax)
  - [1. Database Operations](#1-database-operations)
  - [2. Table Operations](#2-table-operations)
  - [3. Data Manipulation & Queries](#3-data-manipulation--queries)
  - [4. General Commands](#4-general-commands)
- [Data Types, Constraints & Operators](#data-types-constraints--operators)
- [Storage Architecture](#storage-architecture)

---

## Features
- **Database Management:** Create, list, connect (`use`), and drop databases with confirmation prompts.
- **Schema & Constraints Enforcement:** Supports `int`, `float`, and `varchar` data types alongside `PRIMARY KEY`, `UNIQUE`, and `NOT NULL` constraints on both `INSERT` and `UPDATE`.
- **Full CRUD Support:** `CREATE`, `SELECT`, `INSERT`, `UPDATE`, and `DELETE` operations using familiar SQL-like syntax.
- **Advanced `SELECT` Queries:** Column projection (`*` or specific columns), `WHERE` filtering, `ORDER BY` (`ASC` / `DESC`) with type-aware sorting, and formatted tabular output via `column`.
- **Dual Interface (CLI & GUI):** Run queries interactively in the terminal via `main.sh` or through a graphical Zenity interface via `gui`.
- **Built-in Help:** Type `help` at any time to view the command reference.

---

## Project Structure

```text
DBMS_Bash_Script/
├── main.sh             # Main entry point & SQL command dispatcher (CLI & GUI backend)
├── gui              # Zenity graphical user interface
├── connect_database    # Handles 'use <db_name>' database connection
├── create_database     # Handles 'create database <db_name>'
├── list_database       # Handles 'show databases'
├── drop_database       # Handles 'drop database <db_name>'
├── create_table        # Parses table schemas, data types, and constraints
├── drop_table          # Deletes table data and metadata files
├── insert_data         # Validates types/constraints and appends rows
├── select_table        # Executes SELECT with WHERE, ORDER BY, and formatted output
├── update_table        # Updates matching rows while enforcing constraints
├── delete              # Deletes rows matching a WHERE condition
├── help                # Displays the built-in SQL syntax reference
└── dbms/               # Root directory storing all created databases and tables
```

---

## Prerequisites
- **Bash** (`4.0+` recommended)
- Standard GNU/Unix utilities: `awk`, `sed`, `sort`, `column` (`util-linux`)
- **Zenity** *(optional, required only for `gui`)*:
  ```bash
  # Debian / Ubuntu
  sudo apt install zenity

  # Fedora / RHEL
  sudo dnf install zenity
  ```

---

## Installation & Usage

1. **Clone the repository:**
   ```bash
   git clone https://github.com/MahmoudAhmed03/DBMS_Bash_Script.git
   cd DBMS_Bash_Script
   ```

2. **Create the `dbms` storage directory (if not already present) and grant execute permissions:**
   ```bash
   mkdir -p ./dbms
   chmod +x main.sh gui
   ```

### CLI Mode
Start the interactive SQL prompt in your terminal:
```bash
./main.sh
```

### GUI Mode (Zenity)
Launch the graphical query runner:
```bash
./gui
```
The GUI displays the currently active database, provides a text field for entering SQL queries (automatically stripping trailing semicolons), executes queries through `main.sh`, and renders formatted query results in a monospaced output window.

---

## Supported SQL Syntax

> **Note:** Commands are case-insensitive, and an optional single trailing semicolon (`;`) is supported.

### 1. Database Operations
```sql
-- Create a new database
create database company;

-- List all existing databases
show databases;

-- Connect to a database (required before running table queries)
use company;

-- Delete a database (prompts for confirmation)
drop database company;
```

### 2. Table Operations
```sql
-- Create a table (must define exactly ONE primary key)
create table employees (
    id int primary key,
    name varchar not null,
    email varchar unique,
    salary float
);

-- Drop an existing table (prompts for confirmation)
drop table employees;
```

### 3. Data Manipulation & Queries
```sql
-- Insert a row matching column order
insert into employees values (1, ahmed, ahmed@mail.com, 5500.5);

-- Select all columns
select * from employees;

-- Select specific columns with WHERE and ORDER BY
select name, salary from employees where salary >= 5000 order by salary desc;

-- Select with varchar filtering (requires quotes in WHERE)
select * from employees where name = 'ahmed';

-- Update records matching a condition (varchar values require quotes)
update employees set salary = 6200, name = 'omar' where id = 1;

-- Delete records matching a condition
delete from employees where salary < 3000;
```

### 4. General Commands
```sql
help    -- Display the built-in command reference
exit    -- Exit the DBMS
```

---

## Data Types, Constraints & Operators

### Data Types
| Type | Description | Validation Rule |
| :--- | :--- | :--- |
| `int` | Signed/unsigned integer | `^-?[0-9]+$` |
| `float` | Integer or decimal number | `^-?[0-9]+(\.[0-9]+)?$` |
| `varchar` | String text | Quoted (`'...'` or `"..."`) in `UPDATE` / `WHERE` |

### Constraints
- **`PRIMARY KEY`**: Required once per table; enforces uniqueness and `NOT NULL`.
- **`UNIQUE`**: Prevents duplicate non-empty values across rows.
- **`NOT NULL`**: Disallows empty values for the column.

### `WHERE` Clause Operators
- **Numeric (`int`, `float`):** `=`, `<>`, `>`, `>=`, `<`, `<=`
- **String (`varchar`):** `=` *(target value must be enclosed in single or double quotes)*

### Naming Rules
- **Database names:** Must start with `[a-z]` and contain only `[a-z0-9_-]`.
- **Table names:** Must start with `[a-z]` and contain only `[a-z0-9_]`.

---

## Storage Architecture
Each table `<table_name>` inside `./dbms/<database_name>/` consists of two colon-delimited (`:`) files:
1. **`<table_name>`** — Stores the column header on line 1 followed by data records:
   ```text
   id:name:email:salary
   1:ahmed:ahmed@mail.com:5500.5
   ```
2. **`<table_name>.meta`** — Stores the schema definition (`column_name:data_type:pk:unique:not_null`):
   ```text
   id:int:pk:unique:not_null
   name:varchar:::not_null
   email:varchar::unique:
   salary:float:::
   ```
