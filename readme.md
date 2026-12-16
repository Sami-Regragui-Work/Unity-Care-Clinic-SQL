# 🏥 Unity Care Clinic — SQL

The relational database design for Unity Care Clinic, a hospital management system: an entity-relationship diagram (ERD), a normalized MySQL schema of 9 tables, seed data (20 rows per table), and 20 query exercises covering CRUD, filtering, joins, aggregates, grouping and views.

---

## 📋 Table of Contents

-   [Overview](#overview)
-   [Key Features](#key-features)
-   [Technologies Used](#technologies-used)
-   [Project Structure](#project-structure)
-   [Demo](#demo)
-   [Installation](#installation)
-   [Performance Criteria](#performance-criteria)
-   [Implemented User Stories](#implemented-user-stories)
-   [Bonus Features](#bonus-features)
-   [Known Limitations](#known-limitations)
-   [Author](#author)
-   [Acknowledgments](#acknowledgments)
-   [License](#license)

---

## <div id="overview">🎯 Overview</div>

Unity-Care-Clinic-SQL models the core data of a clinic — departments, doctors, staff, patients, rooms, admissions, appointments, medications and prescriptions — and implements it as runnable MySQL scripts. It is the data layer that the later Unity Care Clinic application versions build on.

**Main objectives:**

-   Design a coherent ERD of the clinic's entities and relationships.
-   Normalize the model (3NF) so each fact is stored once.
-   Implement it in MySQL with primary keys, foreign keys, unique and check constraints.
-   Provide realistic seed data and a query set that exercises the model end to end.

---

## <div id="key-features">🛠 Key Features</div>

**1. Entity-Relationship Diagram**

-   Designed with dbdiagram.io, exported as PNG and PDF in `ERD/`.
-   9 entities with their attributes and one-to-many relationships.

**2. Normalized Schema (`ddl.sql`)**

-   Creates the `UCC` database and 9 tables: `departments`, `rooms`, `medications`, `patients`, `doctors`, `staff`, `admissions`, `appointments`, `prescriptions`.
-   Third normal form: department names/locations live only in `departments`, medication dosage only in `medications`, and link tables (`admissions`, `appointments`, `prescriptions`) hold only keys plus their own facts (dates, reason, instructions).
-   Integrity rules: unique emails/phone numbers/room numbers, `ENUM` types for gender and room type, a check that discharge is not before admission, a unique slot so a doctor cannot have two appointments at the same date and time, and foreign keys with `ON UPDATE CASCADE / ON DELETE RESTRICT`.

**3. Seed Data (`dml.sql`)**

-   20 rows per table with coherent cross-references (every doctor in a department, every prescription linking a patient, a doctor and a medication, …).
-   Re-runnable: it empties the tables first, so the seed always ends in the same state.

**4. Query Exercises (`dql.sql`)**

-   20 numbered exercises: INSERT/UPDATE/DELETE, SELECT, ORDER BY, LIMIT, WHERE with logical and special operators (BETWEEN), CASE expressions, aggregates (COUNT, AVG, MAX), GROUP BY with HAVING, multi-table JOINs (including LEFT JOIN counts that keep empty departments/rooms), and a view.
-   The `Active admissions` view lists patients currently admitted, including those with no discharge date yet.

---

## <div id="technologies-used">💻 Technologies Used</div>

-   **MySQL**: relational database (schema, constraints, views)
-   **SQL**: DDL (definition), DML (seed data), DQL (queries)
-   **dbdiagram.io**: ERD design and export
-   **Git**: versioning (GitHub)

---

## <div id="project-structure">📁 Project Structure</div>

```
📦 Unity-Care-Clinic-SQL
├── ERD/
│   ├── Unity-Care-Clinic-ERD.png   # ERD image
│   └── Unity-Care-Clinic-ERD.pdf   # ERD export
├── ddl.sql                         # database + 9 tables, keys and constraints
├── dml.sql                         # seed data, 20 rows per table
├── dql.sql                         # 20 query exercises
└── readme.md
```

**Descriptions:**

-   **ddl.sql**: creates database `UCC` and all tables. Safe to re-run (`IF NOT EXISTS`), though it does not alter tables that already exist.
-   **dml.sql**: inserts the seed data. Re-running resets the tables to the seed state — demo data only, it deletes existing rows.
-   **dql.sql**: the exercises, in order. Exercises 1, 17 and 18 change data (insert/delete/update); re-run `dml.sql` to restore the seed.

---

## <div id="demo">🖥 Demo</div>

![Unity Care Clinic ERD](ERD/Unity-Care-Clinic-ERD.png)

-   Open `ERD/Unity-Care-Clinic-ERD.png` (or the PDF) for the full diagram.
-   Run the three scripts as below and read each exercise's result set.

---

## <div id="installation">📥 Installation</div>

**Requirements:**

-   MySQL Server (8.x recommended; any recent 5.7+/8.x works for these scripts)
-   A MySQL client: the `mysql` command line, MySQL Workbench, or similar
-   No configuration files or credentials are stored in this repository — use your own local MySQL user

**Steps:**

1. Clone the repository
    ```bash
    git clone https://github.com/Sami-Regragui-Work/Unity-Care-Clinic-SQL.git
    cd Unity-Care-Clinic-SQL
    ```
2. Create the schema (this also creates the `UCC` database)
    ```bash
    mysql -u <your-user> -p < ddl.sql
    ```
3. Load the seed data
    ```bash
    mysql -u <your-user> -p < dml.sql
    ```
4. Run the query exercises
    ```bash
    mysql -u <your-user> -p < dql.sql
    ```
    Or open the three files in MySQL Workbench and execute them in the same order: `ddl.sql` → `dml.sql` → `dql.sql`.

To start over from a clean state, re-run `dml.sql`; to remove everything, `DROP DATABASE UCC;`.

---

## <div id="performance-criteria">⚙️ Performance Criteria</div>

-   ERD and DDL describe exactly the same 9 tables, columns and relationships
-   Foreign keys reject orphan rows (e.g. an appointment for a non-existent doctor)
-   Unique and check constraints reject duplicate contacts/room numbers, double-booked doctor slots, and discharge dates before admission
-   Seed loads 20 rows into every table and is reproducible on re-run
-   All 20 exercises execute against the seed, including joins, aggregates and the view

---

## <div id="implemented-user-stories">✅ Implemented User Stories</div>

**Design:**

-   Model patients, doctors, staff, departments, rooms, admissions, appointments, medications and prescriptions in an ERD with clear relationships.
-   Normalize the model to 3NF, avoiding duplicated facts across tables.

**Implementation:**

-   Create the database and tables with primary/foreign keys and constraints in `ddl.sql`.
-   Populate every table with coherent sample data in `dml.sql`.

**Querying:**

-   Filter, sort and limit result sets; combine conditions with AND/OR and BETWEEN.
-   Aggregate with COUNT/AVG/MAX, group with GROUP BY and filter groups with HAVING.
-   Join across appointments, doctors, patients, departments, rooms and admissions.
-   Insert, update and delete rows, and expose currently admitted patients through a view.

---

## <div id="bonus-features">🎉 Bonus Features</div>

-   `Active admissions` view for currently admitted patients
-   Double-booking protection for doctor appointment slots
-   LEFT JOIN reporting queries that include departments/rooms with zero counts
-   Re-runnable seed script that always restores the same dataset

---

## <div id="known-limitations">⚠️ Known Limitations</div>

-   `rooms.availability` is a manually maintained flag; it is not derived from admissions, and overlapping admissions for the same room are not prevented by the schema.
-   Doctors and staff are separate tables with overlapping contact fields; unifying them (one employees table with a role) would be a possible evolution.
-   No user accounts, roles, audit history or indexes beyond keys/uniques — those belong to the application layer built on top of this schema.
-   Seed data is fictional demo data, not real patient records.

---

## <div id="author">👤 Author</div>

Sami Regragui
Unity-Care-Clinic-SQL was created as a data-modeling and SQL challenge for the Unity Care Clinic platform during the YouCode training.

---

## <div id="acknowledgments">🙏 Acknowledgments</div>

-   Project supervision and support from the pedagogical team
-   dbdiagram.io for the ERD tooling
-   Open source SQL and database communities

---

## <div id="license">📄 License</div>

Educational and open for internal/professional/commercial adaptation with this README attached.

---

**Tech stack:** MySQL | SQL (DDL / DML / DQL) | dbdiagram.io | Git
**Goal:** A consistent, normalized hospital database ready to support the Unity Care Clinic application.
