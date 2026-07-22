

Employee Management System (SQL)



A normalized relational database design for managing employees, departments, salaries, roles, skills, and project assignments — built in MySQL.



**Overview:**



This project models a real-world Employee Management System, covering:

\- Employee records with department and manager relationships

\- Salary history tracking (not just current salary)

\- Role/designation history tracking

\- Employee skills (many-to-many)

\- Employee-project assignments (many-to-many)



The schema was designed from the ground up using normalization principles (1NF → 2NF → 3NF) to eliminate data redundancy and prevent insertion, update, and deletion anomalies.



**Schema Design:**



7 tables:



Table  and it's Purpose



Department - Department master data

Project - Project master data

Employees - Core employee data, with a self-referencing foreign key (`ManagerID`) to model reporting hierarchy |

Salary -  Salary history — one row per salary change, not just the current value |

EmployeeRole - Role/designation history — tracks promotions over time |

EmployeeSkills - Employee-skill mapping (composite key: EmpID + Skill) |

EmployeeProject - Employee-project assignments (many-to-many junction table) |



**Key design decisions**



\- Salary and Role are separate tables with `EffectiveDate` columns, rather than plain columns on `Employees`. This preserves history — a raise or promotion doesn't overwrite past data, so questions like "what was this employee's salary last year" remain answerable.

\- `ManagerID` is a self-referencing foreign key\*\* on `Employees` (references `Employees.EmployeeID`), avoiding a redundant separate `Manager` table, since managers are themselves employees.

\- `EmployeeSkills` and `EmployeeProject` are junction tables\*\* with composite primary keys, used to correctly model many-to-many relationships (one employee can have many skills/projects, and vice versa) without violating 1NF.

\- Department name and manager details are not duplicated\*\* inside `Employees` — they're normalized into their own tables and joined when needed, preventing update anomalies (e.g., renaming a department only requires one update, not one per employee).



**Files**



\- `schema.sql` — all `CREATE TABLE` statements, in dependency order

\- `data.sql` — sample data (`INSERT` statements), in dependency order

\- `queries.sql` — 8 queries demonstrating JOINs, aggregation, subqueries, and window/LIMIT-based ranking



\## How to run



```sql

CREATE DATABASE project;

USE project;

```



Then run `schema.sql`, followed by `data.sql`, followed by `queries.sql`.



&#x20;**Queries included**



**Core queries — multi-table relationships (JOINs, aggregation, subqueries)**



These demonstrate working with relationships across tables, not just single-table filtering:



1\. List all employees with their department name (JOIN)

2\. Employee-manager pairs (self-join on `Employees`)

3\. Average salary per department (JOIN + GROUP BY + AVG)

4\. Employee count per department (JOIN + GROUP BY + COUNT)

5\. Employees with / without project assignments (JOIN vs LEFT JOIN anti-join pattern)

6\. Each employee's current salary (subquery to find latest `EffectiveDate` per employee, filtering out historical rows)

7\. Employees with a specific skill (JOIN + WHERE)

8\. Highest-paid employee per department (based on current salary)



**Supplementary queries — single-table filtering and sorting**



Basic `WHERE` / `ORDER BY` queries demonstrating filtering, range conditions, and sorting:



9\. Employee name, email, and salary (single JOIN + column selection)

10\. Employees working in the IT department

11\. Employees earning more than 50,000

12\. Employees whose name starts with 'A'

13\. Employees whose salary is between 40,000 and 70,000

14\. Employees in the Finance or HR department

15\. Employees sorted by salary, descending



**Tech Stack**



MySQL 8.0, MySQL Workbench

