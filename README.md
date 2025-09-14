<div align="center">

# 🍽️ Bella Vista — Restaurant Management System

**A full-stack restaurant operations platform engineered around an enterprise-grade Oracle 12c database.**

[![Oracle](https://img.shields.io/badge/Oracle-12c%20%2F%20XE-F80000?style=for-the-badge&logo=oracle&logoColor=white)](https://www.oracle.com/database/)
[![Node.js](https://img.shields.io/badge/Node.js-v14%2B-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express.js-4.x-000000?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES6%2B-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
[![SQL](https://img.shields.io/badge/PL%2FSQL-Advanced-4479A1?style=for-the-badge&logo=oracle&logoColor=white)](https://docs.oracle.com/database/121/LNPLS/toc.htm)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

</div>

---

## 📌 Project Overview

Bella Vista is a **production-inspired, full-stack restaurant management system** built for a university database systems course. The project focuses on designing, implementing, and securing a **relational database from the ground up** — then exposing it through a Node.js/Express REST API consumed by a multi-role web interface.

The system handles the full operational lifecycle of a casual dining restaurant: customer loyalty, table reservations, multi-role staff access, live order tracking, inventory management with reorder alerts, and supply chain oversight — all backed by an Oracle 12c database engineered for data integrity and security.

> **Why this project stands out:** Most student projects use a simple CRUD approach. This one implements **enterprise database design patterns** — including Oracle user-level RBAC, PL/SQL stored packages with structured exception handling, DML triggers for business automation, and role-scoped views that enforce the principle of least privilege.

---

## 📸 Screenshots

The screenshots below show the system running live against a real Oracle XE database instance.

### 1 — Server Startup
> The Node.js/Express API connects to Oracle on port `1521/XE` and confirms Oracle User Authentication mode is active.

![Server Startup — Express API connecting to Oracle XE on port 3001](docs/01-server-startup.png)

---

### 2 — Staff Login UI
> The animated login page. Credentials are sent to the Express API which opens a direct Oracle DB session — no application-level password storage.

![Login UI — bella_manager signing in through the Staff Login form](docs/02-login-ui.png)

---

### 3 — Oracle Authentication Request Log
> The server console logs each Oracle authentication attempt in real time, showing the forwarded Oracle username. The DB itself handles credential verification.

![Auth Request Log — server console showing Oracle login attempt for bella_manager](docs/03-auth-request-log.png)

---

### 4 — Manager Dashboard (Live Data)
> The `bella_manager` role dashboard querying the `MANAGER_MENU_PERFORMANCE` view. Each row shows item name, category, price, cost, **profit per item**, times ordered, total quantity sold, and total revenue — all computed live from the Oracle database.

![Manager Dashboard — Menu Performance view showing 13 records with profit analysis](docs/04-manager-dashboard.png)

---

## ✨ Key Features

| Feature | Details |
|---|---|
| 🔐 **Oracle-Native RBAC** | 5 dedicated Oracle DB users (`bella_manager`, `bella_chef`, `bella_waiter1`, `bella_host`, `bella_dbadmin`), each mapped to a role with its own privilege set and security profile |
| 🗄️ **3NF-Normalized Schema** | 12 fully normalized tables with 110+ attributes, 30+ `CHECK` constraints, and cascading referential integrity via foreign keys |
| 👁️ **Role-Scoped Views** | 17 database views (Waiter, Host, Chef, Manager, Admin) — each user can only `SELECT` data relevant to their role; the API enforces this at query time |
| ⚡ **PL/SQL Automation** | Stored package (`restaurant_package`) with `adjust_menu_price` and `adjust_hourly_rate` procedures; full exception handling with a dedicated `ERROR_LOG` audit table |
| 🔁 **DML Triggers** | `trg_update_customer_visits` auto-increments visit counters on order completion; `trg_calculate_order_total` auto-updates order totals on item insertion |
| 🏅 **Loyalty Program** | 4-tier membership engine (Bronze → Silver → Gold → Platinum) with points balance, redemption tracking, and expiry management |
| 📦 **Smart Inventory** | Per-ingredient reorder thresholds with tiered stock alerts (`OK` / `WARNING` / `LOW STOCK` / `REORDER NOW`) surfaced to Chef and Manager views |
| 🔒 **Oracle Security Profiles** | 3 distinct Oracle profiles (`restaurant_employee_profile`, `restaurant_manager_profile`, `restaurant_admin_profile`) with `FAILED_LOGIN_ATTEMPTS`, `PASSWORD_LIFE_TIME`, `IDLE_TIME`, and `SESSIONS_PER_USER` controls |
| 📊 **Performance Analytics** | Manager dashboard views expose daily sales, menu profitability (revenue minus cost per item), employee performance (30-day window), and customer lifetime value |
| 🌐 **REST API** | Node.js/Express backend with credential-forwarded Oracle authentication — the server never stores credentials; every request opens a scoped DB session |

---

## 🛠️ Technology Stack

### Backend
- **Runtime:** Node.js (v14+)
- **Framework:** Express.js 4.x
- **Database Driver:** `oracledb` v6 (Oracle's official Node.js driver)
- **Middleware:** `cors`, `body-parser`

### Database
- **Engine:** Oracle Database 12c / Oracle XE
- **Language:** SQL + PL/SQL (packages, triggers, cursors, views, sequences)
- **Security:** Oracle Profiles, Roles, Users, `GRANT`/`REVOKE` privilege model

### Frontend
- **Markup:** HTML5 (semantic)
- **Styling:** CSS3 (custom properties, CSS animations, glassmorphism)
- **Logic:** Vanilla JavaScript (ES6+, async/await, Fetch API)
- **Typography:** Google Fonts — *Playfair Display* + *Poppins*

---

## 🗂️ Project Structure

```
restaurant-management-system/
│
├── backend/
│   ├── server.js              # Express app — login, view routing, data endpoints
│   ├── package.json
│   └── .env.example           # Environment variable template
│
├── database/
│   ├── 01_create_tables.sql   # 12 normalized tables with all constraints
│   ├── 02_insert_sample_data.sql  # Rich sample dataset for all tables
│   ├── 03_create_views.sql    # 17 role-scoped views + GRANT statements
│   ├── 04_create_indexes.sql  # Performance indexes on FK and filter columns
│   ├── 05_triggers.sql        # 2 DML triggers for business automation
│   ├── 06_packages.sql        # PL/SQL package + cursor exercises
│   └── 07_security_setup.sql  # Profiles, roles, users, privilege grants
│
├── frontend/
│   ├── index.html             # Login page with animated UI
│   ├── script.js              # Login logic + role-based redirect
│   ├── style.css              # Login page styling & animations
│   ├── dashboard.html         # Role-aware dashboard shell
│   ├── dashboard.js           # Dynamic view loading via REST API
│   └── dashboard.css          # Dashboard layout & component styles
│
├── docs/
│   ├── requirement_analysis.md    # Business requirements documentation
│   ├── conceptual_er_diagram.md   # Conceptual ERD (entity-level design)
│   ├── logical_schema_design.md   # Logical schema (attribute-level)
│   └── er_diagram.svg             # Visual ERD diagram
│
├── .gitignore
├── LICENSE
└── README.md
```

---

## 🗄️ Database Architecture

### Schema (12 Tables)

The schema is organized into four functional domains:

```
┌─────────────────────────────────────────────────────────────────┐
│  CUSTOMER & LOYALTY         │  OPERATIONS                       │
│  ─────────────────────      │  ──────────────────────           │
│  CUSTOMERS (1)              │  TABLES (3)                       │
│  LOYALTY_MEMBERSHIPS (2)    │  RESERVATIONS (4)                 │
│                             │                                   │
│  MENU & ORDERS              │  STAFF & SUPPLY CHAIN             │
│  ─────────────────          │  ─────────────────────────        │
│  MENU_CATEGORIES (5)        │  EMPLOYEES (7)                    │
│  MENU_ITEMS (6)             │  SUPPLIERS (10)                   │
│  ORDERS (8)                 │  INGREDIENTS (11)                 │
│  ORDER_ITEMS (9)            │  RECIPE (12) ← N:M junction       │
└─────────────────────────────────────────────────────────────────┘
```

### Key Design Decisions

- **`RECIPE` as a N:M junction table** links `MENU_ITEMS` ↔ `INGREDIENTS` with a `quantity_required` attribute, enabling automatic stock deduction per order item.
- **`LOYALTY_MEMBERSHIPS` is a 1:1 satellite table** off `CUSTOMERS`, keeping the customer entity clean while holding the full loyalty state (tier, points, expiry, redemptions).
- **`ORDERS` uses `ON DELETE SET NULL`** for `customer_id` (walk-in orders exist without a customer record) but `ON DELETE CASCADE` for `table_id` and `employee_id` to maintain referential integrity.
- **All `CHAR(1)` flags** (`is_active`, `is_available`) use `IN ('Y','N')` check constraints rather than booleans, following Oracle best practices.

### Views by Role (17 total)

| Role | Views Available |
|---|---|
| **Waiter** | Active Orders, Menu Items, Customer Info, Table Status |
| **Host** | Reservations, Table Management, Customer List |
| **Chef** | Order Queue, Ingredient Stock (with alert levels), Menu Items, Recipe Info |
| **Manager** | Daily Sales, Menu Performance (profit per item), Customer Insights (LTV), Inventory Overview, Employee Performance |
| **Admin** | System Overview (record counts across all tables) |

### PL/SQL Package — `restaurant_package`

```sql
PACKAGE restaurant_package AS
    PROCEDURE adjust_menu_price  (p_item_id, p_inflation_rate, p_new_price OUT);
    PROCEDURE adjust_hourly_rate (p_role, p_inflation_rate, p_employees_updated OUT, p_total_increase OUT);
END;
```

Both procedures include:
- Input validation with structured error messages
- A centralized `ERROR_LOG` audit table (`IDENTITY` PK, timestamped, typed by `error_type`)
- Explicit `COMMIT` / `ROLLBACK` transaction control
- Handlers for `NO_DATA_FOUND`, `TOO_MANY_ROWS`, `VALUE_ERROR`, and `OTHERS`

---

## 🚀 Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) v14 or higher
- [Oracle Database 12c](https://www.oracle.com/database/) or [Oracle XE](https://www.oracle.com/database/technologies/xe-downloads.html) (free edition), running locally or remotely
- SQL*Plus or Oracle SQL Developer for executing scripts

### 1. Clone the Repository

```bash
git clone https://github.com/ak8x6/restaurant-management-system.git
cd restaurant-management-system
```

### 2. Database Setup

Connect to Oracle as `SYSDBA` and execute the scripts in order. Each script is idempotent (`CREATE OR REPLACE` is used throughout).

```sql
-- Run as SYSDBA or an account with DBA privileges:
@database/01_create_tables.sql
@database/02_insert_sample_data.sql
@database/03_create_views.sql
@database/04_create_indexes.sql
@database/05_triggers.sql
@database/06_packages.sql
@database/07_security_setup.sql
```

> **Note:** `07_security_setup.sql` creates the Oracle DB users and roles. Ensure the `REST` schema is your working schema, or adjust the `CREATE USER` statements to match your Oracle environment.

### 3. Backend Setup

```bash
cd backend
npm install
```

Copy the environment template and fill in your Oracle connection details:

```bash
cp .env.example .env
```

```env
PORT=3001
DB_USER=rest
DB_PASSWORD=your_schema_password
DB_CONNECTION_STRING=localhost:1521/XE
```

Start the API server:

```bash
npm start
# Output: 🚀 Bella Vista Login Server running on http://localhost:3001
```

### 4. Open the Application

Open `frontend/index.html` in your browser (no build step required).

**Default login credentials (created by `07_security_setup.sql`):**

| Role | Username | Password |
|---|---|---|
| Manager | `bella_manager` | `BellaManager2025!` |
| Waiter | `bella_waiter1` | `Waiter2025!` |
| Host | `bella_host` | `Host2025!` |
| Chef | `bella_chef` | `Chef2025!` |
| DB Admin | `bella_dbadmin` | `DBAdmin2025!` |

Each user is redirected to their role-specific dashboard on login. The dashboard automatically queries the API, which opens a scoped Oracle session using the user's own credentials — enforcing view-level permissions directly at the database layer.

---

## 🔐 Security Model

This project implements a **database-native security model** rather than application-level role checks:

```
User logs in with Oracle credentials
         │
         ▼
Express API forwards credentials to Oracle
         │
         ▼
Oracle authenticates & enforces role privileges
         │
         ▼
API queries only views the DB user has SELECT on
         │
         ▼
Frontend renders only data the role is permitted to see
```

- **Oracle Profiles** control password policies and session limits per role tier
- **`GRANT SELECT ON <view> TO <role>`** ensures each role can only query its authorized subset of data
- **Credential forwarding** means the backend never holds master credentials; every API request uses the authenticated user's own DB session
- **View abstraction** hides sensitive columns (e.g., `cost`, `hourly_rate`, `email`) from roles that don't need them

---

## 📐 Entity-Relationship Diagram

> See [`docs/er_diagram.svg`](docs/er_diagram.svg) for the full visual ERD, and [`docs/logical_schema_design.md`](docs/logical_schema_design.md) for the complete attribute-level schema documentation.

---

## 📋 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/login` | Authenticates against Oracle, returns session user info |
| `POST` | `/api/views` | Returns the list of views available to the authenticated user's role |
| `POST` | `/api/view-data` | Fetches data from a specific role-permitted view (up to 1000 rows) |
| `GET` | `/health` | Server health check |

All data endpoints require `{ username, password }` in the request body. The server opens a fresh Oracle connection per request and closes it on completion.

---

## 📚 Documentation

The `docs/` directory contains the full design process artifacts:

- **`requirement_analysis.md`** — Business requirements and data domain definitions
- **`conceptual_er_diagram.md`** — High-level entity relationships (Chen notation concepts)
- **`logical_schema_design.md`** — Full attribute listing, data types, constraints, and relationship mapping
- **`er_diagram.svg`** — Visual ERD exported for presentation

---

## 🧪 Sample Queries

A few queries to explore after setup:

```sql
-- Check stock alert levels (as Manager or Chef)
SELECT ingredient_name, quantity_in_stock, reorder_level, stock_status
FROM REST.MANAGER_INVENTORY_OVERVIEW
WHERE stock_status != 'ADEQUATE';

-- Analyze menu profitability
SELECT item_name, price, cost, profit_per_item, total_quantity_sold
FROM REST.MANAGER_MENU_PERFORMANCE
ORDER BY profit_per_item DESC;

-- View today's order queue (as Chef)
SELECT table_number, order_time, item_name, quantity, item_status
FROM REST.CHEF_ORDER_QUEUE
ORDER BY order_time;

-- Use the PL/SQL package to apply a price adjustment
DECLARE v_new_price NUMBER;
BEGIN
    restaurant_package.adjust_menu_price(1, 5, v_new_price);
    DBMS_OUTPUT.PUT_LINE('New price: $' || v_new_price);
END;
/
```

---

## 🎓 Academic Context

This project was developed as a **Database Systems** course project, with the objective of applying relational database theory to a realistic domain. Areas demonstrated:

- **Data Modelling** — Conceptual → Logical → Physical design progression
- **Normalization** — 1NF through 3NF applied across all 12 entities
- **Integrity Enforcement** — Primary keys, foreign keys, unique constraints, check constraints
- **Advanced SQL** — Multi-table joins, aggregations, window functions, `CASE` expressions in views
- **PL/SQL Programming** — Packages, procedures, triggers, cursors, exception handling, audit logging
- **Database Security** — Oracle users, roles, profiles, privilege management

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Built with ❤️ by [Ahmad Kassem](https://github.com/ak8x6)**

*Oracle SQL · PL/SQL · Node.js · Express · Vanilla JS*

</div>