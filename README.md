<div align="center">

# 🍽️ Bella Vista — Restaurant Operations Platform

**A full-stack restaurant management system built on Oracle 12c, with access control enforced by the database rather than the application.**

[![Oracle](https://img.shields.io/badge/Oracle-12c%20%2F%20XE-F80000?style=for-the-badge&logo=oracle&logoColor=white)](https://www.oracle.com/database/)
[![Node.js](https://img.shields.io/badge/Node.js-v14%2B-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express.js-4.x-000000?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES6%2B-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
[![SQL](https://img.shields.io/badge/PL%2FSQL-Packages%20%26%20Triggers-4479A1?style=for-the-badge&logo=oracle&logoColor=white)](https://docs.oracle.com/database/121/LNPLS/toc.htm)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

</div>

---

## 📌 What It Does

Bella Vista models the operational core of a casual-dining restaurant: table reservations, order capture and kitchen routing, menu and recipe composition, ingredient inventory with reorder thresholds, supplier records, staff data, and a four-tier customer loyalty programme.

Its defining architectural decision is that **authorisation lives in the database, not the application layer**. There is no application-side user table and no session-token system. Each staff member is a real Oracle database user with their own privilege set and password policy. The API forwards their credentials to Oracle, and Oracle decides what they are allowed to read. A waiter who requests a manager's revenue view is refused by the database engine — not by a conditional in JavaScript.

> **Repository scope:** this repo contains all three layers — the Oracle schema and PL/SQL (`database/`), the Express REST API (`backend/`), and the browser client (`frontend/`).

> **Current interface scope:** the schema and PL/SQL cover the full operational lifecycle. The web client on top of it is **read-only** — it authenticates staff and renders role-scoped dashboards. Order entry, reservations, and inventory writes are performed through SQL and the PL/SQL package, not through the API. See [Roadmap](#️-known-limitations--roadmap).

---

## 📸 Screenshots

Captured against a live Oracle XE instance.

### 1 — Server Startup
> The Express API starts and reports its Oracle target and authentication mode.

![Server Startup — Express API connecting to Oracle XE](docs/01-server-startup.png)

---

### 2 — Staff Login
> Credentials are posted to the API, which opens a direct Oracle session with them. Nothing is stored server-side.

![Login UI — bella_manager signing in through the Staff Login form](docs/02-login-ui.png)

---

### 3 — Oracle Authentication Log
> Each authentication attempt is logged with the forwarded Oracle username. Credential verification happens inside Oracle.

![Auth Request Log — server console showing Oracle login attempt for bella_manager](docs/03-auth-request-log.png)

---

### 4 — Manager Dashboard
> The `bella_manager` session querying `MANAGER_MENU_PERFORMANCE`: item, category, price, cost, profit per item, times ordered, quantity sold, and total revenue — computed in the database.

![Manager Dashboard — Menu Performance view showing profit analysis](docs/04-manager-dashboard.png)

---

## ✨ Capabilities

| Capability | Implementation |
|---|---|
| 🔐 **Oracle-native RBAC** | 5 Oracle database users (`bella_manager`, `bella_chef`, `bella_waiter1`, `bella_host`, `bella_dbadmin`), each granted one of 5 roles with its own privilege set |
| 🗄️ **Normalised schema** | 12 tables, 112 attributes, 42 `CHECK` constraints, and explicit referential actions on every foreign key |
| 👁️ **Role-scoped views** | 17 views partitioned across Waiter, Host, Chef, Manager, and Admin, each granted only to its own role |
| ⚡ **PL/SQL package** | `restaurant_package` — `adjust_menu_price` and `adjust_hourly_rate`, with validation, transaction control, and a typed `ERROR_LOG` audit table |
| 🔁 **DML triggers** | `trg_update_customer_visits` increments visit counts on order completion; `trg_calculate_order_total` maintains order subtotals and totals as items are added |
| 🏅 **Loyalty programme** | Bronze / Silver / Gold / Platinum tiers with points balance, earned and redeemed totals, and expiry enforced by a `CHECK` constraint |
| 📦 **Inventory thresholds** | Per-ingredient reorder levels surfaced as computed status labels — Chef view reports `OK` / `WARNING` / `LOW STOCK`; Manager view reports `ADEQUATE` / `LOW STOCK` / `REORDER NOW` |
| 🔒 **Password policies** | 3 Oracle profiles (`restaurant_employee_profile`, `restaurant_manager_profile`, `restaurant_admin_profile`) setting `FAILED_LOGIN_ATTEMPTS`, `PASSWORD_LIFE_TIME`, `IDLE_TIME`, and `SESSIONS_PER_USER` per tier |
| 📊 **Analytics views** | Per-employee daily sales, menu profitability, customer lifetime value, inventory status, and a rolling 30-day employee performance window |
| 🌐 **Credential-forwarding API** | Express opens a fresh Oracle connection per request using the caller's own credentials, then closes it in a `finally` block |

---

## 🛠️ Technology Stack

### Backend
- **Runtime:** Node.js (v14+)
- **Framework:** Express.js 4.x
- **Driver:** `oracledb` v6
- **Middleware:** `cors`, `body-parser`

### Database
- **Engine:** Oracle Database 12c / Oracle XE
- **Language:** SQL and PL/SQL — packages, triggers, explicit cursors, views, profiles
- **Security:** Oracle users, roles, profiles, and the `GRANT` / `REVOKE` privilege model

### Frontend
- **Markup:** semantic HTML5
- **Styling:** CSS3 — custom properties, animations, glassmorphism
- **Logic:** vanilla JavaScript (ES6+, `async`/`await`, Fetch API)
- **Type:** Google Fonts — *Playfair Display* and *Poppins*

---

## 🗂️ Project Structure

```
bella-vista-api/
│
├── backend/
│   ├── server.js              # Express app — login, view listing, view data
│   ├── package.json
│   └── .env.example           # Template (not yet wired up — see Roadmap)
│
├── database/
│   ├── 01_create_tables.sql       # 12 tables, all constraints
│   ├── 02_insert_sample_data.sql  # Sample dataset for every table
│   ├── 03_create_views.sql        # 17 role-scoped views + GRANTs
│   ├── 04_create_indexes.sql      # 3 targeted indexes
│   ├── 05_triggers.sql            # 2 DML triggers
│   ├── 06_packages.sql            # PL/SQL package, ERROR_LOG, cursor blocks
│   └── 07_security_setup.sql      # Profiles, roles, users, grants
│
├── frontend/
│   ├── index.html             # Login page
│   ├── script.js              # Login logic + role-based redirect
│   ├── style.css
│   ├── dashboard.html         # Role-aware dashboard shell
│   ├── dashboard.js           # Dynamic view loading via the API
│   └── dashboard.css
│
├── docs/
│   ├── requirement_analysis.md
│   ├── conceptual_er_diagram.md
│   ├── logical_schema_design.md
│   └── er_diagram.svg
│
├── .gitignore
├── LICENSE
└── README.md
```

---

## 🗄️ Database Design

### Schema (12 tables)

```
┌──────────────────────────────────────────────────────┐
│  CUSTOMER & LOYALTY         │  OPERATIONS                       │
│  ─────────────────────      │  ───────────────────────────  │
│  CUSTOMERS (1)              │  TABLES (3)                       │
│  LOYALTY_MEMBERSHIPS (2)    │  RESERVATIONS (4)                 │
│                             │                                   │
│  MENU & ORDERS              │  STAFF & SUPPLY CHAIN             │
│  ─────────────────          │  ───────────────────────────  │
│  MENU_CATEGORIES (5)        │  EMPLOYEES (7)                    │
│  MENU_ITEMS (6)             │  SUPPLIERS (10)                   │
│  ORDERS (8)                 │  INGREDIENTS (11)                 │
│  ORDER_ITEMS (9)            │  RECIPE (12) ← N:M junction       │
└─────────────────────────────┴────────────────────────────────┘
```

### Design decisions

- **`RECIPE` is an N:M junction** between `MENU_ITEMS` and `INGREDIENTS` carrying `quantity_required`, with a `UNIQUE (item_id, ingredient_id)` constraint preventing duplicate ingredient lines on one dish.
- **`LOYALTY_MEMBERSHIPS` is a 1:1 satellite** off `CUSTOMERS` (enforced by `customer_id UNIQUE NOT NULL`), keeping loyalty state out of the customer entity.
- **Referential actions are chosen per relationship, not applied uniformly.** `ORDERS.customer_id` uses `ON DELETE SET NULL` because walk-in orders legitimately have no customer; `table_id` and `employee_id` use `ON DELETE CASCADE`.
- **`CHAR(1)` flags with `IN ('Y','N')` constraints** rather than a numeric boolean, following Oracle convention.
- **Domain rules are constraints, not application checks** — table capacity `BETWEEN 2 AND 12`, `expiry_date > join_date`, `popularity_score BETWEEN 0 AND 100`, and enumerated status columns are all enforced in the schema.

### Views by role (17)

| Role | Views |
|---|---|
| **Waiter** (4) | Active Orders, Menu, Customer Info, Table Status |
| **Host** (3) | Reservations, Table Management, Customer List |
| **Chef** (4) | Order Queue, Ingredient Stock, Menu Items, Recipe Info |
| **Manager** (5) | Daily Sales, Menu Performance, Customer Insights, Inventory Overview, Employee Performance |
| **Admin** (1) | System Overview — record counts across 8 core tables |

Views also act as a column filter: `cost`, `hourly_rate`, and `email` are absent from the roles that have no business reading them.

### PL/SQL package — `restaurant_package`

```sql
PACKAGE restaurant_package AS
    PROCEDURE adjust_menu_price  (p_item_id, p_inflation_rate, p_new_price OUT);
    PROCEDURE adjust_hourly_rate (p_role, p_inflation_rate, p_employees_updated OUT, p_total_increase OUT);
END;
```

`adjust_menu_price` validates its inputs before touching data — null item ID, an inflation rate outside −100%..1000%, a non-existent item, and a result that would drive the price to zero or below are each rejected with a distinct error code. Failures are written to `ERROR_LOG` (identity PK, timestamp, procedure name, `SQLCODE`, and an `error_type` constrained to `SYSTEM` / `USER_DEFINED` / `BUSINESS_LOGIC` / `DATA_VALIDATION`) and the transaction is rolled back. Named handlers cover `NO_DATA_FOUND`, `TOO_MANY_ROWS`, `VALUE_ERROR`, a user-defined `invalid_price_adjustment`, and `OTHERS`.

`adjust_hourly_rate` applies a percentage adjustment across active employees, either for one role or all roles, and reports how many rows it touched and the total increase.

`06_packages.sql` also contains three standalone cursor blocks — a simple fetch loop, a parameterised cursor filtered by category, and a `FOR UPDATE OF` cursor that calls the package procedure and commits or rolls back based on operator confirmation.

---

## 🚀 Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) v14+
- [Oracle Database 12c](https://www.oracle.com/database/) or [Oracle XE](https://www.oracle.com/database/technologies/xe-downloads.html)
- SQL*Plus or Oracle SQL Developer

### 1. Clone

```bash
git clone https://github.com/ak8x6/bella-vista-api.git
cd bella-vista-api
```

### 2. Database setup

Run the scripts in order as `SYSDBA` (or an account with DBA privileges), against a **clean schema**:

```sql
@database/01_create_tables.sql
@database/02_insert_sample_data.sql
@database/03_create_views.sql
@database/04_create_indexes.sql
@database/05_triggers.sql
@database/06_packages.sql
@database/07_security_setup.sql
```

> **Re-running:** scripts `03`, `05`, and the package in `06` use `CREATE OR REPLACE` and are safe to re-run. Scripts `01`, `04`, `07`, and the `ERROR_LOG` table in `06` use plain `CREATE` — re-running them against an existing schema raises `ORA-00955` (name already used) or `ORA-01920` (user name conflict). Drop the objects first, or start from a fresh schema.

> `07_security_setup.sql` creates the Oracle users and roles and grants against the `REST` schema. If your working schema has a different name, adjust the `GRANT` statements accordingly.

### 3. Backend setup

```bash
cd backend
npm install
```

Connection settings are currently defined as constants at the top of `backend/server.js`:

```js
const PORT = 3001;
const connectString = 'localhost:1521/XE';
```

Edit these to match your Oracle instance, then start the server:

```bash
npm start
# 🚀 Bella Vista Login Server running on http://localhost:3001
```

> `backend/.env.example` is present but **not yet read by the application** — there is no `dotenv` wiring. Externalising this configuration is on the [roadmap](#️-known-limitations--roadmap).

### 4. Open the client

Open `frontend/index.html` in a browser — there is no build step.

**Local demo accounts** created by `07_security_setup.sql`:

| Role | Username | Password |
|---|---|---|
| Manager | `bella_manager` | `BellaManager2025!` |
| Waiter | `bella_waiter1` | `Waiter2025!` |
| Host | `bella_host` | `Host2025!` |
| Chef | `bella_chef` | `Chef2025!` |
| DB Admin | `bella_dbadmin` | `DBAdmin2025!` |

> ⚠️ These are throwaway credentials for a local Oracle XE instance and are published deliberately so the demo is reproducible. Change them in `07_security_setup.sql` before running this anywhere that is not your own machine.

---

## 🔐 Security Model

```
Staff submits Oracle credentials
         │
         ▼
Express forwards them to Oracle as a connection attempt
         │
         ▼
Oracle authenticates and applies the user's role privileges
         │
         ▼
API reads only the views that role holds SELECT on
         │
         ▼
Client renders whatever came back
```

- **No stored credentials.** The backend holds no master password and no user table. Every request opens a connection as the caller and closes it in a `finally` block.
- **Privilege separation by role.** `GRANT SELECT ON <view> TO <role>` is the only path to data; a role with no grant on a view cannot read it even if the API asked.
- **Password policy in the database.** Oracle profiles apply lockout thresholds, password lifetimes, idle timeouts, and concurrent session caps per tier.
- **Allow-listed identifiers.** `/api/view-data` interpolates a view name into its query, but only after checking it against a fixed server-side map — an unrecognised name is rejected with `403` before any SQL is built.

---

## 📋 API

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/login` | Opens an Oracle session with the supplied credentials; returns the authenticated session user |
| `POST` | `/api/views` | Returns the view list for the caller's role |
| `POST` | `/api/view-data` | Opens an Oracle session and reads one role-permitted view (`maxRows: 1000`) |
| `GET` | `/health` | Liveness check |

The API is read-only: it exposes no create, update, or delete endpoints.

---

## 🧪 Sample Queries

```sql
-- Ingredients at or near their reorder threshold (Manager)
SELECT ingredient_name, quantity_in_stock, reorder_level, stock_status
FROM REST.MANAGER_INVENTORY_OVERVIEW
WHERE stock_status != 'ADEQUATE';

-- Menu profitability, most-sold first
SELECT item_name, price, cost, profit_per_item, total_quantity_sold
FROM REST.MANAGER_MENU_PERFORMANCE
ORDER BY profit_per_item DESC;

-- Kitchen queue (Chef)
SELECT table_number, order_time, item_name, quantity, item_status
FROM REST.CHEF_ORDER_QUEUE
ORDER BY order_time;

-- Apply a 5% price adjustment through the package
DECLARE v_new_price NUMBER;
BEGIN
    restaurant_package.adjust_menu_price(1, 5, v_new_price);
    DBMS_OUTPUT.PUT_LINE('New price: $' || v_new_price);
END;
/
```

---

## 📐 Documentation

- **[`docs/requirement_analysis.md`](docs/requirement_analysis.md)** — business requirements and data domains
- **[`docs/conceptual_er_diagram.md`](docs/conceptual_er_diagram.md)** — entity-level design
- **[`docs/logical_schema_design.md`](docs/logical_schema_design.md)** — attribute-level schema, types, constraints
- **[`docs/er_diagram.svg`](docs/er_diagram.svg)** — visual ERD

---

## 🗺️ Known Limitations & Roadmap

Honest current state, for anyone reading the code:

- [ ] **Read-only API.** Writes happen in SQL and PL/SQL; there are no mutation endpoints. Order entry, reservation booking, and stock adjustment through the web client are not implemented.
- [ ] **Configuration is hardcoded.** `.env.example` exists but `dotenv` is not installed or required; `PORT` and `connectString` are constants in `server.js`.
- [ ] **`/api/views` does not verify the password.** It returns a role's view list based on the username alone, so the view *names* are discoverable without valid credentials. Actual view *data* is still protected — `/api/view-data` opens a real Oracle session. This endpoint should authenticate before responding.
- [ ] **Only 3 indexes exist.** `ORDERS.order_date`, `MENU_ITEMS.category_id`, and `RESERVATIONS.reservation_date`. Most foreign key columns are unindexed, which in Oracle allows parent-table DML to take share locks on the child table.
- [ ] **DDL scripts are not idempotent.** Tables, indexes, profiles, roles, and users use plain `CREATE`; there are no drop-if-exists guards.
- [ ] **`tax_amount` is never computed.** `trg_calculate_order_total` maintains `subtotal` and `total_amount`, but tax remains at its `DEFAULT 0` unless set manually, so totals currently equal subtotal minus discount.
- [ ] **`EMPLOYEES.password` is vestigial.** Authentication is Oracle-native, so this column is never read or written by the application and should be dropped.
- [ ] **`restaurant_limited_admin_role` holds `SELECT ANY TABLE`.** Broader than the least-privilege model the rest of the design follows; it should be narrowed to explicit grants.
- [ ] **`HOST_TABLE_MANAGEMENT.today_reservations` is misnamed.** It counts all confirmed reservations for a table, not just today's — the date predicate is missing.
- [ ] **No automated tests.** No schema assertions, PL/SQL unit tests, or API integration tests.

---

## 📄 License

Released under the MIT License. See [LICENSE](LICENSE).

---

<div align="center">

**Built by [Ahmad Kassem](https://github.com/ak8x6)**

*Oracle SQL · PL/SQL · Node.js · Express · Vanilla JS*

</div>
