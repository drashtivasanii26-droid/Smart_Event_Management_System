# 🎟️ SMART EVENT MANAGEMENT SYSTEM

### MySQL Database Design | Advanced SQL | Data Analytics

<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=24&pause=1000&color=00D9FF&center=true&vCenter=true&width=750&lines=SMART+EVENT+MANAGEMENT;DATABASE+DESIGN+%7C+SQL+ANALYTICS;TURNING+DATA+INTO+INSIGHTS" alt="Typing SVG" />

<br/>

<img src="https://img.shields.io/badge/MySQL-8.0-00758F?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL"/>
<img src="https://img.shields.io/badge/SQL-Advanced-orange?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL"/>
<img src="https://img.shields.io/badge/Database-Relational-blue?style=for-the-badge" alt="Database"/>
<img src="https://img.shields.io/badge/Project-Data_Analytics-6C63FF?style=for-the-badge" alt="Data Analytics"/>

<br/><br/>

**A Complete SQL-Based Database Management & Analytics Project**

[Overview](#-01-project-overview) • [Architecture](#-03-database-architecture) • [SQL Concepts](#-06-advanced-sql-toolkit) • [Analytics](#-08-business-intelligence--analytics) • [Outputs](#-10-sample-outputs--execution-results) • [Developer](#-15-developer-profile)

</div>

---

# ⚡ QUICK NAVIGATION

| No. | Section | Description |
|---:|---|---|
| 01 | [📌 Project Overview](#-01-project-overview) | Introduction and objectives |
| 02 | [📊 Project Dashboard](#-02-project-dashboard) | Project statistics |
| 03 | [🏗️ Database Architecture](#️-03-database-architecture) | ER diagram and relationships |
| 04 | [🗂️ Database Explorer](#️-04-interactive-database-explorer) | Six tables and sample records |
| 05 | [🛠️ Technology Stack](#️-05-technology-stack) | Tools and technologies |
| 06 | [⚡ Advanced SQL Toolkit](#-06-advanced-sql-toolkit) | SQL concepts |
| 07 | [💻 Code Implementation](#-07-code-implementation) | Development workflow |
| 08 | [📈 Business Analytics](#-08-business-intelligence--analytics) | Analytical objectives |
| 09 | [🔍 SQL Query Showcase](#-09-sql-query-showcase) | Practical SQL queries |
| 10 | [📸 Sample Outputs](#-10-sample-outputs--execution-results) | Query results and observations |
| 11 | [🧠 SQL Quick Reference](#-11-sql-quick-reference) | Commands and notes |
| 12 | [⚙️ Execution Guide](#️-12-project-execution-guide) | How to run the project |
| 13 | [📁 Repository Structure](#-13-repository-structure) | Project files |
| 14 | [🚀 Future Enhancements](#-14-future-enhancements) | Future improvements |
| 15 | [👩‍💻 Developer Profile](#-15-developer-profile) | About the developer |
---

# 📌 01. PROJECT OVERVIEW

**Smart Event Management System** is a MySQL-based relational database project designed to manage and analyze event-related operations efficiently.

The system maintains structured information about venues, organizers, attendees, events, ticket bookings, and payment transactions.

It demonstrates practical SQL implementation through database design, data manipulation, relational constraints, multi-table queries, and business-oriented data analysis.

### 🎯 Project Objectives

- 🏢 Manage event venues and seating capacities.
- 👨‍💼 Maintain organizer information.
- 👥 Store attendee registration details.
- 🎉 Manage event schedules and ticket pricing.
- 🎫 Track ticket bookings and booking statuses.
- 💳 Monitor payment transactions.
- 📊 Analyze event revenue and booking performance.
- 🔍 Extract meaningful insights using SQL queries.

> **Project Focus:** Database Management • Relational Database Design • Advanced SQL • Data Analytics

---

# 📊 02. PROJECT DASHBOARD

<div align="center">

| 🗄️ DATABASE TABLES | 📝 SAMPLE RECORDS | 🔗 RELATIONSHIPS | ⚡ SQL CATEGORIES |
|:---:|:---:|:---:|:---:|
| **06** | **47** | **05** | **12** |
| Tables | Records | Relationships | Categories |

</div>

### 📂 Database Overview

| No. | Table Name | Purpose | Records |
|---:|---|---|---:|
| 01 | 🎉 Events | Event Management | 6 |
| 02 | 🏢 Venues | Venue Management | 5 |
| 03 | 👨‍💼 Organizers | Organizer Management | 4 |
| 04 | 👥 Attendees | Attendee Management | 8 |
| 05 | 🎫 Tickets | Booking Management | 12 |
| 06 | 💳 Payments | Payment Management | 12 |
| | **TOTAL** | **6 Tables** | **47** |

---

# 🏗️ 03. DATABASE ARCHITECTURE

**Database Name:** `Smart_Event_Management_System`

The database consists of six interconnected tables connected through primary key and foreign key relationships.

### 🔗 Entity Relationship Diagram

```mermaid
erDiagram
    Events ||--o{ Tickets : contains
    Venues ||--o{ Events : hosts
    Organizers ||--o{ Events : manages
    Attendees ||--o{ Tickets : books
    Tickets ||--o{ Payments : receives

    Events {
        INT event_id PK
        VARCHAR event_name
        DATE event_date
        INT venue_id FK
        INT organizer_id FK
        DECIMAL ticket_price
        INT total_seats
        INT available_seats
    }

    Venues {
        INT venue_id PK
        VARCHAR venue_name
        VARCHAR location
        INT capacity
    }

    Organizers {
        INT organizer_id PK
        VARCHAR organizer_name
        VARCHAR contact_email
        VARCHAR phone_number
    }

    Attendees {
        INT attendee_id PK
        VARCHAR name
        VARCHAR email
        VARCHAR phone_number
    }

    Tickets {
        INT ticket_id PK
        INT event_id FK
        INT attendee_id FK
        DATE booking_date
        ENUM status
    }

    Payments {
        INT payment_id PK
        INT ticket_id FK
        DECIMAL amount_paid
        ENUM payment_status
        DATETIME payment_date
    }
```

### 🔗 Relationship Details

| Parent Table | Child Table | Relationship |
|---|---|---|
| Events | Tickets | One-to-Many |
| Venues | Events | One-to-Many |
| Organizers | Events | One-to-Many |
| Attendees | Tickets | One-to-Many |
| Tickets | Payments | One-to-Many |

### 🔐 Database Constraints

| Constraint | Applied To | Purpose |
|---|---|---|
| PRIMARY KEY | All six tables | Uniquely identifies each record |
| FOREIGN KEY | Events, Tickets, Payments | Maintains table relationships |
| UNIQUE | Tickets (`event_id`, `attendee_id`) | Prevents duplicate attendee bookings for the same event |
| ENUM | Tickets, Payments | Restricts status values to defined options |

---

# 🗂️ 04. INTERACTIVE DATABASE EXPLORER

Explore the structure and sample records of all six database tables.
<details>
<summary><b>🎉 TABLE 01 — EVENTS</b> | Event Management</summary>

**Description:** Stores event schedules, venue references, organizer references, and ticket information.

**Table Structure**

| Column | Data Type | Constraint |
|---|---|---|
| event_id | INT | PRIMARY KEY |
| event_name | VARCHAR(100) | — |
| event_date | DATE | — |
| venue_id | INT | FOREIGN KEY |
| organizer_id | INT | FOREIGN KEY |
| ticket_price | DECIMAL(10,2) | — |
| total_seats | INT | — |
| available_seats | INT | — |

**Sample Records**

| ID | Event Name | Date | Venue ID | Organizer ID | Price | Total Seats | Available Seats |
|---:|---|---|---:|---:|---:|---:|---:|
| 101 | Music Festival | 2027-01-15 | 1 | 1 | 1500 | 500 | 80 |
| 102 | Tech Conference | 2027-02-20 | 2 | 2 | 2000 | 300 | 180 |
| 103 | Business Summit | 2027-12-10 | 3 | 1 | 2500 | 700 | 100 |
| 104 | Food Festival | 2027-12-25 | 4 | 3 | 1000 | 400 | 250 |
| 105 | AI Workshop | 2027-03-18 | 5 | 4 | 1800 | 600 | 50 |
| 106 | Dance Competition | 2027-04-05 | 1 | 2 | 1200 | 500 | 350 |

</details>

<details>
<summary><b>🏢 TABLE 02 — VENUES</b> | Venue Management</summary>

**Description:** Stores venue names, locations, and seating capacities.

**Table Structure**

| Column | Data Type | Constraint |
|---|---|---|
| venue_id | INT | PRIMARY KEY |
| venue_name | VARCHAR(100) | — |
| location | VARCHAR(100) | — |
| capacity | INT | — |

**Sample Records**

| ID | Venue Name | Location | Capacity |
|---:|---|---|---:|
| 1 | Grand Palace | Rajkot | 500 |
| 2 | Royal Garden | Junagadh | 300 |
| 3 | City Convention Hall | Ahmedabad | 700 |
| 4 | Green Park | Surat | 400 |
| 5 | Sunrise Auditorium | Vadodara | 600 |

</details>

<details>
<summary><b>👨‍💼 TABLE 03 — ORGANIZERS</b> | Organizer Management</summary>

**Description:** Maintains organizer names and contact details.

**Table Structure**

| Column | Data Type | Constraint |
|---|---|---|
| organizer_id | INT | PRIMARY KEY |
| organizer_name | VARCHAR(100) | — |
| contact_email | VARCHAR(100) | — |
| phone_number | VARCHAR(15) | — |

**Sample Records**

| ID | Organizer Name | Email | Phone |
|---:|---|---|---|
| 1 | John Smith | john@gmail.com | 9876543210 |
| 2 | Priya Patel | priya@gmail.com | 9876543211 |
| 3 | Rahul Shah | rahul@gmail.com | 9876543212 |
| 4 | Neha Mehta | NULL | 9876543213 |

</details>

<details>
<summary><b>👥 TABLE 04 — ATTENDEES</b> | Attendee Management</summary>

**Description:** Stores attendee registration and contact information.

**Table Structure**

| Column | Data Type | Constraint |
|---|---|---|
| attendee_id | INT | PRIMARY KEY |
| name | VARCHAR(100) | — |
| email | VARCHAR(100) | — |
| phone_number | VARCHAR(15) | — |

**Sample Records**

| ID | Name | Email | Phone |
|---:|---|---|---|
| 1 | Drashti Vasani | drashti@gmail.com | 9000000001 |
| 2 | Janvi Patel | janvi@gmail.com | 9000000002 |
| 3 | Meshva Shah | NULL | 9000000003 |
| 4 | Mansi Joshi | mansi@gmail.com | 9000000004 |
| 5 | Janki Mehta | janki@gmail.com | 9000000005 |
| 6 | Riya Desai | riya@gmail.com | 9000000006 |
| 7 | Karan Shah | NULL | 9000000007 |
| 8 | Aarav Patel | aarav@gmail.com | 9000000008 |

</details>


<details>
<summary><b>🎫 TABLE 05 — TICKETS</b> | Ticket Booking Management</summary>

**Description:** Maintains ticket booking records and their statuses.

**Table Structure**

| Column | Data Type | Constraint |
|---|---|---|
| ticket_id | INT | PRIMARY KEY |
| event_id | INT | FOREIGN KEY |
| attendee_id | INT | FOREIGN KEY |
| booking_date | DATE | — |
| status | ENUM | — |

**Booking Status:** `Confirmed`, `Cancelled`, `Pending`

**Sample Records**

| Ticket ID | Event ID | Attendee ID | Booking Date | Status |
|---:|---:|---:|---|---|
| 201 | 101 | 1 | 2026-12-24 | Confirmed |
| 202 | 101 | 2 | 2026-12-25 | Confirmed |
| 203 | 101 | 3 | 2026-12-26 | Pending |
| 204 | 102 | 1 | 2026-12-27 | Confirmed |
| 205 | 102 | 4 | 2026-12-28 | Confirmed |
| 206 | 103 | 2 | 2026-12-24 | Confirmed |
| 207 | 103 | 5 | 2026-12-25 | Pending |
| 208 | 104 | 3 | 2026-12-26 | Confirmed |
| 209 | 104 | 6 | 2026-12-27 | Cancelled |
| 210 | 105 | 7 | 2026-12-28 | Confirmed |
| 211 | 106 | 8 | 2026-12-29 | Confirmed |
| 212 | 106 | 4 | 2026-12-29 | Pending |

</details>

<details>
<summary><b>💳 TABLE 06 — PAYMENTS</b> | Payment Management</summary>

**Description:** Tracks payment amounts, transaction statuses, and payment dates.

**Table Structure**

| Column | Data Type | Constraint |
|---|---|---|
| payment_id | INT | PRIMARY KEY |
| ticket_id | INT | FOREIGN KEY |
| amount_paid | DECIMAL(10,2) | — |
| payment_status | ENUM | — |
| payment_date | DATETIME | — |

**Payment Status:** `Success`, `Failed`, `Pending`

**Sample Records**

| Payment ID | Ticket ID | Amount | Payment Status | Payment Date |
|---:|---:|---:|---|---|
| 301 | 201 | 1500 | Success | 2026-12-24 10:30:00 |
| 302 | 202 | 1500 | Success | 2026-12-25 11:00:00 |
| 303 | 203 | 1500 | Pending | 2026-12-26 12:00:00 |
| 304 | 204 | 2000 | Success | 2026-12-27 10:00:00 |
| 305 | 205 | 2000 | Success | 2026-12-28 11:30:00 |
| 306 | 206 | 2500 | Success | 2026-12-24 12:00:00 |
| 307 | 207 | 2500 | Pending | 2026-12-25 13:00:00 |
| 308 | 208 | 1000 | Success | 2026-12-26 14:00:00 |
| 309 | 209 | 1000 | Failed | 2026-12-27 15:00:00 |
| 310 | 210 | 1800 | Success | 2026-12-28 16:00:00 |
| 311 | 211 | 1200 | Success | 2026-12-29 17:00:00 |
| 312 | 212 | 1200 | Pending | 2026-12-29 18:00:00 |

</details>

---

# 🛠️ 05. TECHNOLOGY STACK

| Technology | Purpose |
|---|---|
| 🐬 MySQL 8.0 | Relational Database Management |
| SQL | Data Querying and Manipulation |
| Primary Key | Unique Record Identification |
| Foreign Key | Table Relationships |
| Aggregate Functions | Statistical Analysis |
| Window Functions | Ranking and Cumulative Analysis |
| MySQL Workbench | SQL Development Environment |

---

# ⚡ 06. ADVANCED SQL TOOLKIT

**12 SQL Concept Categories Implemented**

<details>
<summary>01. 🗄️ Database Operations</summary>

`CREATE DATABASE` · `CREATE TABLE` · `ALTER TABLE` · `DROP TABLE`

</details>

<details>
<summary>02. 🔄 CRUD Operations</summary>

`INSERT` · `SELECT` · `UPDATE` · `DELETE`

</details>

<details>
<summary>03. 🎯 Filtering & Operators</summary>

`WHERE` · `HAVING` · `LIMIT` · `AND` · `OR` · `NOT`

</details>

<details>
<summary>04. ↕️ Sorting & Grouping</summary>

`ORDER BY` · `GROUP BY`

</details>

<details>
<summary>05. 📊 Aggregate Functions</summary>

`SUM()` · `AVG()` · `MAX()` · `MIN()` · `COUNT()`

</details>

<details>
<summary>06. 🔐 Database Constraints</summary>

`PRIMARY KEY` · `FOREIGN KEY` · `UNIQUE` · `NOT NULL`

</details>

<details>
<summary>07. 🔗 SQL Joins</summary>

`INNER JOIN` · `LEFT JOIN` · `RIGHT JOIN` · `FULL OUTER JOIN` using `UNION`

</details>

<details>
<summary>08. 🔍 Subqueries</summary>

Nested queries and multi-level data retrieval.

</details>

<details>
<summary>09. 📅 Date Functions</summary>

`MONTH()` · `DATEDIFF()` · `DATE_FORMAT()`

</details>

<details>
<summary>10. 🔤 String Functions</summary>

`UPPER()` · `TRIM()` · `COALESCE()`

</details>

<details>
<summary>11. 📈 Window Functions</summary>

`RANK()` · `SUM() OVER()`

</details>

<details>
<summary>12. 🔀 Conditional Expressions</summary>

`CASE` · `WHEN` · `THEN` · `ELSE`

</details>

---

# 💻 07. CODE IMPLEMENTATION

### 🧩 Database Development Workflow

| Stage | SQL Implementation |
|---|---|
| Database Initialization | CREATE DATABASE, USE |
| Table Creation | CREATE TABLE |
| Relationship Management | PRIMARY KEY, FOREIGN KEY |
| Data Insertion | INSERT INTO |
| Data Retrieval | SELECT |
| Data Modification | UPDATE |
| Data Removal | DELETE |
| Data Filtering | WHERE, HAVING |
| Data Aggregation | GROUP BY, Aggregate Functions |
| Data Combination | SQL JOIN |
| Advanced Analysis | Subqueries, Window Functions |

### 🔍 Query Implementation Techniques

**1. Multi-Table Joins**

Connects related information from Events, Tickets, Attendees, and Payments.

**2. Aggregate Calculations**

Calculates total revenue, average ticket prices, transaction counts, and booking statistics.

**3. Conditional Filtering**

Uses WHERE and HAVING to retrieve records based on specific conditions.

**4. Nested Queries**

Uses subqueries to perform comparisons and retrieve analytical results.

**5. Window-Based Analysis**

Uses RANK() and SUM() OVER() to perform ranking and cumulative calculations.

### 🛡️ Data Validation & Integrity

- Primary keys maintain unique record identification.
- Foreign keys maintain relationships between tables.
- UNIQUE constraints prevent duplicate event-attendee bookings.
- ENUM values restrict booking and payment statuses.
- NULL handling supports missing optional contact information.

---

# 📈 08. BUSINESS INTELLIGENCE & ANALYTICS

The project applies SQL to answer practical business questions.

| Analysis | Business Question |
|---|---|
| 💰 Revenue Analysis | How much successful payment revenue was generated? |
| 🎫 Booking Analysis | Which event has the most ticket records? |
| 👥 Attendee Analysis | How many attendees have bookings for each event? |
| 🏆 Performance Analysis | Which event generates the highest successful revenue? |
| 💳 Payment Analysis | How many transactions are successful, pending, or failed? |
| 📅 Event Analysis | Which events are scheduled on upcoming dates? |
| 🏢 Organizer Analysis | How many events are managed by each organizer? |
| 📊 Ranking Analysis | How can events be ranked by revenue? |

### 💡 Key Analytical Benefits

- Identify revenue-generating events.
- Compare ticket booking activity.
- Evaluate transaction statuses.
- Analyze attendee participation.
- Rank event performance.
- Support data-driven decision-making.

---

# 🔍 09. SQL QUERY SHOWCASE

### Query 01 — Event-wise Ticket Booking

```sql
SELECT
    e.event_name,
    COUNT(t.ticket_id) AS total_bookings
FROM Events e
LEFT JOIN Tickets t
    ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name
ORDER BY total_bookings DESC;
```

**Purpose:** Counts all ticket records associated with each event, regardless of booking status.

### Query 02 — Successful Revenue by Event

```sql
SELECT
    e.event_name,
    SUM(p.amount_paid) AS total_revenue
FROM Events e
JOIN Tickets t
    ON e.event_id = t.event_id
JOIN Payments p
    ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
ORDER BY total_revenue DESC;
```

**Purpose:** Calculates successful payment revenue for each event.

### Query 03 — Rank Events by Revenue

```sql
SELECT
    event_name,
    total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM (
    SELECT
        e.event_name,
        SUM(p.amount_paid) AS total_revenue
    FROM Events e
    JOIN Tickets t
        ON e.event_id = t.event_id
    JOIN Payments p
        ON t.ticket_id = p.ticket_id
    WHERE p.payment_status = 'Success'
    GROUP BY e.event_id, e.event_name
) AS revenue_data;
```

**Purpose:** Ranks events according to successful payment revenue.

### Query 04 — Payment Status Analysis

```sql
SELECT
    payment_status,
    COUNT(*) AS total_transactions
FROM Payments
GROUP BY payment_status;
```

**Purpose:** Counts transactions by payment status.

---

# 📸 10. SAMPLE OUTPUTS & EXECUTION RESULTS

Explore the separate output documentation containing sample SQL queries, formatted result tables, and analytical observations.

<div align="center">

<a href="./Output.txt">
  <img src="https://img.shields.io/badge/📊_VIEW-SAMPLE_OUTPUTS-0078D4?style=for-the-badge&logo=readthedocs&logoColor=white" alt="View Sample Outputs"/>
</a>

<br/><br/>

**CLICK HERE TO VIEW COMPLETE SAMPLE OUTPUTS**

<br/>

<sub>Opens the Sample_Outputs.md document directly on GitHub.</sub>

</div>

### 📂 Output Documentation Includes

| Output Section | Description |
|---|---|
| 🗄️ Database Overview | Database and table information |
| 🏢 Venue Records | Venue information |
| 👨‍💼 Organizer Records | Organizer information |
| 👥 Attendee Records | Attendee information |
| 🎉 Event Records | Event information |
| 🎫 Ticket Records | Booking information |
| 💳 Payment Records | Transaction details |
| 📊 Booking Analysis | Event-wise ticket counts |
| 💰 Revenue Analysis | Successful payment revenue |
| 🏆 Revenue Ranking | Ranking of events |
| 📈 Payment Analysis | Payment status summary |
| 💡 Key Observations | Analytical findings |

**Output File:** `Outputs.txt`

---

# 🧠 11. SQL QUICK REFERENCE

### 📌 Essential SQL Commands

<details>
<summary>🟢 Database & Table Commands</summary>

```sql
CREATE DATABASE database_name;

USE database_name;

SHOW TABLES;

DESCRIBE table_name;
```

</details>

<details>
<summary>🔵 CRUD Operations</summary>

```sql
-- INSERT
INSERT INTO table_name
VALUES (...);

-- SELECT
SELECT * FROM table_name;

-- UPDATE
UPDATE table_name
SET column_name = value
WHERE id = 1;

-- DELETE
DELETE FROM table_name
WHERE id = 1;
```

</details>

<details>
<summary>🟣 Filtering & Sorting</summary>

```sql
SELECT *
FROM table_name
WHERE condition
ORDER BY column_name DESC
LIMIT 5;
```

</details>

<details>
<summary>🟠 Aggregate Functions</summary>

```sql
SELECT
    COUNT(*) AS total_records,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount,
    MAX(amount) AS maximum_amount,
    MIN(amount) AS minimum_amount
FROM table_name;
```

</details>

<details>
<summary>🟡 GROUP BY & HAVING</summary>

```sql
SELECT
    category,
    COUNT(*) AS total
FROM table_name
GROUP BY category
HAVING COUNT(*) > 1;
```

</details>

<details>
<summary>🔴 JOIN Operations</summary>

```sql
SELECT *
FROM table1 t1
INNER JOIN table2 t2
    ON t1.id = t2.id;
```

</details>

<details>
<summary>🟤 Window Functions</summary>

```sql
SELECT
    name,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS ranking
FROM employees;
```

</details>

### 🔑 Important Database Terminology

| Term | Meaning |
|---|---|
| PK | Primary Key |
| FK | Foreign Key |
| DDL | Data Definition Language |
| DML | Data Manipulation Language |
| DQL | Data Query Language |
| DCL | Data Control Language |
| TCL | Transaction Control Language |
| NULL | Missing or unknown value |
| JOIN | Combines related table records |
| GROUP BY | Groups records for analysis |
| HAVING | Filters grouped results |
| WHERE | Filters individual records |

### ⌨️ Useful MySQL Workbench Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl + Enter` | Execute current statement |
| `Ctrl + Shift + Enter` | Execute script or selection, depending on editor |
| `Ctrl + S` | Save SQL file |
| `Ctrl + F` | Find text |
| `Ctrl + /` | Toggle comment, depending on editor |

---

# ⚙️ 12. PROJECT EXECUTION GUIDE

### 📋 Requirements

- MySQL 8.0 or compatible MySQL environment.
- MySQL Workbench or an online SQL editor.
- Project SQL file.

### 🚀 Step-by-Step Execution

**Step 01 — Create Database**

```sql
CREATE DATABASE IF NOT EXISTS Smart_Event_Management;

USE Smart_Event_Management;
```

**Step 02 — Create Tables**

Create parent tables before dependent tables.

**Step 03 — Insert Sample Data**

Insert records into all six tables.

**Step 04 — Execute SQL Operations**

Run CRUD, filtering, grouping, joins, and analytical queries.

**Step 05 — Analyze Results**

Review query outputs and identify useful business insights.

### Recommended Table Creation Order

```text
Events
   ↓
Venues
   ↓
Organizers
   ↓
Attendees
   ↓
Tickets
   ↓
Payments
```

---

# 📁 13. REPOSITORY STRUCTURE

```text
Smart_Event_Management/
│
├── Smart_Event_Management_System.sql
│
├── README.md
│
└── Outputs.txt
```

### 📌 Project File Description

| File | Description |
|---|---|
| `Smart_Event_Management.sql` | Complete SQL database implementation |
| `README.md` | Main project documentation |
| `Sample_Outputs.md` | SQL query outputs and result tables |

---

# 🚀 14. FUTURE ENHANCEMENTS

- 📊 Build an interactive analytics dashboard using Python.
- 🔄 Automate ticket availability updates.
- ⚙️ Implement stored procedures and triggers.
- 📈 Add advanced revenue reporting.
- 🐍 Integrate MySQL with Python for data analysis.
- 📉 Create visual reports using Matplotlib or Plotly.

---

# 🎓 LEARNING OUTCOMES

Through this project, I gained practical experience in:

- Designing relational database schemas.
- Implementing primary and foreign key relationships.
- Performing database CRUD operations.
- Writing complex SQL queries.
- Working with multi-table joins and subqueries.
- Applying aggregate and window functions.
- Analyzing event bookings and payment information.
- Extracting meaningful business insights.

---

# 👩‍💻 15. DEVELOPER PROFILE

<div align="center">

## ✨ Drashti Vasani

**BCA Semester 6 | Data Analytics & AI-ML Learner**

Passionate about SQL, Python, and Data Analytics. Interested in transforming structured data into meaningful insights through practical projects.

<br/>

<a href="https://github.com/drashtivasanii26-droid">
  <img src="https://img.shields.io/badge/GitHub-Explore_My_Projects-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
</a>

<a href="https://linkedin.com/in/drashti-vasani-9296aa432/">
  <img src="https://img.shields.io/badge/LinkedIn-Connect_With_Me-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"/>
</a>

</div>

---

<div align="center">

## 💙 THANK YOU FOR VISITING!

### Turning Data into Meaningful Insights

**LEARN • ANALYZE • BUILD • GROW**

⭐ If you find this project useful, consider giving this repository a star!

</div>

---

<sub>Developed with dedication by Drashti Vasani | MySQL Database & SQL Analytics Project</sub>