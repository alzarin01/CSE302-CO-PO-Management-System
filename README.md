# CO-PO Management System

An Oracle APEX web application for managing academic programs, courses, sections, instructors, students, and assessments — with **automated Course Outcome (CO) to Program Outcome (PO) attainment tracking**.

Built as the final project for **CSE302: Database Systems**, Summer 2025.

🔗 **Live App:** https://oracleapex.com/ords/r/2023-3-60-463/dbms-project02

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Database Design](#database-design)
  - [Entities](#entities)
  - [Relationships](#relationships)
  - [Normalization](#normalization)
- [Application Modules](#application-modules)
- [Reports & Analytics](#reports--analytics)
- [Getting Started](#getting-started)
- [Known Limitations](#known-limitations)
- [License](#license)

---

## Overview

The CO-PO Management System models a complete academic workflow inside Oracle APEX: departments run programs, programs offer courses, courses are taught in sections, students enroll in sections, and instructors grade assessments made up of individual assessment items. Each course defines Course Outcomes (COs), each program defines Program Outcomes (POs), and the system maps COs to POs so that attainment — how well students are meeting program-level learning goals — can be measured and reported automatically instead of tracked by hand in spreadsheets.

The project covers the full database lifecycle: conceptual design (ER model), logical design (relational model, normalized to 3NF), and implementation as a working Oracle APEX application with reports, forms, master-detail pages, charts, and PL/SQL triggers.

## Features

- **Full CRUD** on all core entities via APEX-generated and customized forms
- **CO–PO attainment mapping** through a dedicated `CO_PO_Map` junction table with per-mapping weights
- **Master-detail pages** for natural parent/child navigation (e.g., open a Program and see its POs and Students in one view)
- **Aggregate & multi-table reports** for cross-entity insights (enrollment counts, CO/PO distribution, instructor load)
- **Charts** (bar, pie, donut) for at-a-glance visual analytics
- **PL/SQL compound triggers** handling row-level and statement-level logic together (e.g., recalculating totals on mark entry)
- **Grading support** via a configurable `GradeScale` table (letter grade ↔ mark range)
- **Role-based login** structure for differentiating user access

## Tech Stack

| Layer | Technology |
|---|---|
| Application | Oracle APEX (Application Express) |
| Database | Oracle Database (SQL / PL/SQL) |
| Auth | Application Express authentication |
| PL/SQL features used | Compound Triggers, `%TYPE`, `%ROWTYPE`, `INDEX BY PLS_INTEGER`, `NVL`, `DUAL`, cursor `FOR` loops, `RAISE_APPLICATION_ERROR` |

## Database Design

### Entities

| Entity | Purpose |
|---|---|
| `Department` | Academic department; owns programs and instructors |
| `Program` | Degree program offered by a department |
| `PO` | Program Outcome — learning goal defined at the program level |
| `Course` | Course offered by the university |
| `CO` | Course Outcome — learning goal defined at the course level |
| `Semester` | Academic term (start date, end date, year) |
| `Section` | A specific offering of a course in a given semester |
| `Instructor` | Faculty member; linked to a department |
| `Student` | Enrolled student |
| `Enrollment` | Junction entity linking students to sections |
| `Assessment` | A graded component of a section (exam, assignment, project) |
| `AssessmentItem` | Individual question/item within an assessment (weak entity) |
| `GradeScale` | Defines letter-grade bands from mark ranges |

### Relationships

**One-to-Many**
- Department → Program, Department → Instructor
- Program → Student, Program → PO
- Course → CO, Course → Section
- Section → Assessment, Section → Semester
- Assessment → AssessmentItem
- Enrollment → Student_Mark

**Many-to-Many** (resolved via junction tables)
- Student ↔ Section (`Enrollment`)
- Instructor ↔ Section (`Teaches`)
- CO ↔ PO (`CO_PO_Map`)
- Student ↔ AssessmentItem (`Student_Mark`)

**Weak Entities**
- `AssessmentItem` depends on `Assessment` (composite key: `item_id` + `assessment_id`)
- `Teaches` depends on `Instructor` (composite key: `t_id` + `instructor_id`)
- `AssessmentItem_CO` (composite key: `a_item_co_id` + `item_id`)

### Normalization

The relational schema is normalized through **1NF, 2NF, and 3NF**:

- **1NF** — no repeating groups; every attribute is atomic; every relation has a defined primary key.
- **2NF** — no partial dependencies. Composite-key relations (`CO`, `CO_PO_Map`, `AssessmentItem_CO`, `Enrollment`, `Teaches`, `StudentMark`) have non-key attributes that depend on the *whole* key, not a subset.
- **3NF** — no transitive dependencies. Descriptive attributes depend only on their own relation's key (e.g., `Section`'s attributes depend on `section_id` alone, not on `Course` or `Semester` non-keys).

All mandatory many-to-many relationships are resolved through dedicated junction tables, which is what keeps the schema in 2NF/3NF rather than requiring further decomposition.

Full diagrams and the detailed normalization write-up are in the project report.

## Application Modules

| Module | Pages | Description |
|---|---|---|
| Interactive Reports & Forms | 17 report/form pairs | One report + one form per core table (Course, Section, Student, Instructor, CO, PO, Assessment, etc.) |
| Master-Detail Forms | 11 | Parent entity with its related child records on one page (e.g., Course → Section & Enrollment; Program → PO & Student) |
| Multi-Table & Aggregate Reports | 6 | Cross-table queries (e.g., CO count per course, PO count per course, instructor count per department) |
| Charts & Dashboards | 9 | Bar/pie/donut visualizations over the same underlying data |
| Authorization | — | User role and login setup |

## Reports & Analytics

Sample analytical questions the app answers out of the box:

- How many students are enrolled in each section?
- How many Course Outcomes does each course define?
- How many instructors does each department have?
- What are the total and average maximum marks per assessment type?
- How many assessment items map to each CO, and how many COs map to each PO?
- What is each student's total obtained mark across all assessment items?

## Getting Started

> This app was built and hosted on a shared Oracle APEX workspace for course submission. To run it in your own environment:

1. **Prerequisites**
   - Access to an Oracle Database (or Oracle Autonomous Database) with APEX installed
   - An APEX workspace with admin/developer access
2. **Import the application**
   - In APEX, go to **App Builder → Import**
   - Upload the application export file 
   - Install the associated schema objects (tables, triggers, sequences) first if provided as separate SQL scripts
3. **Run the data model scripts**
   - Execute table DDL, then sequences/triggers, then any seed data, in that order
4. **Set workspace credentials**
   - Update the schema/workspace connection details to match your own environment
5. **Launch**
   - Open the imported application from the App Builder and log in with your configured credentials



## Known Limitations

- Page-wise authorization is not implemented (all authenticated users share access).
- The Interactive Reports table lists 16 report/form pairs while the app includes a 17th (Student Mark) pair captured only in the screenshots.
- Built primarily for course submission/demo purposes rather than production deployment.



## License

Add a license if you intend this to be reused (e.g., MIT). Otherwise, note that this is a course project and not licensed for reuse.
