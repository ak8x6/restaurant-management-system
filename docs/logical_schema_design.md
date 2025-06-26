# Logical Schema Design - Restaurant Management System
## Bella Vista Restaurant Database

### Database: Oracle/PostgreSQL Compatible Schema

---

## Table Schemas with Data Types and Constraints

### 1. CUSTOMERS
**Purpose:** Store customer information for orders and loyalty programs

```sql
CUSTOMERS (
    customer_id         NUMBER(10)      PRIMARY KEY,
    first_name          VARCHAR2(50)    NOT NULL,
    last_name           VARCHAR2(50)    NOT NULL,
    email               VARCHAR2(100)   UNIQUE NOT NULL,
    phone               VARCHAR2(20)    NOT NULL,
    date_of_birth       DATE,
    dietary_restrictions VARCHAR2(200),
    registration_date   DATE            DEFAULT SYSDATE NOT NULL,
    total_visits        NUMBER(6)       DEFAULT 0,
    preferences         VARCHAR2(500)
)
```

**Constraints:**
- PK: customer_id
- UNIQUE: email
- CHECK: total_visits >= 0

---

### 2. LOYALTY_MEMBERSHIPS
**Purpose:** Manage customer loyalty program details

```sql
LOYALTY_MEMBERSHIPS (
    membership_id           NUMBER(10)      PRIMARY KEY,
    customer_id             NUMBER(10)      UNIQUE NOT NULL,
    membership_tier         VARCHAR2(20)    DEFAULT 'Bronze' NOT NULL,
    points_balance          NUMBER(10)      DEFAULT 0 NOT NULL,
    join_date               DATE            DEFAULT SYSDATE NOT NULL,
    expiry_date             DATE            NOT NULL,
    total_points_earned     NUMBER(10)      DEFAULT 0,
    total_points_redeemed   NUMBER(10)      DEFAULT 0,
    status                  VARCHAR2(20)    DEFAULT 'Active' NOT NULL,
    
    CONSTRAINT fk_loyalty_customer FOREIGN KEY (customer_id) 
        REFERENCES CUSTOMERS(customer_id) ON DELETE CASCADE
)
```

**Constraints:**
- PK: membership_id
- FK: customer_id → CUSTOMERS(customer_id)
- UNIQUE: customer_id (1:1 relationship)
- CHECK: membership_tier IN ('Bronze', 'Silver', 'Gold', 'Platinum')
- CHECK: points_balance >= 0
- CHECK: status IN ('Active', 'Expired', 'Suspended')
- CHECK: expiry_date > join_date

---

### 3. TABLES
**Purpose:** Physical restaurant tables

```sql
TABLES (
    table_id        NUMBER(10)      PRIMARY KEY,
    table_number    NUMBER(3)       UNIQUE NOT NULL,
    capacity        NUMBER(2)       NOT NULL,
    location        VARCHAR2(50)    NOT NULL,
    status          VARCHAR2(20)    DEFAULT 'Available' NOT NULL,
    is_active       CHAR(1)         DEFAULT 'Y' NOT NULL
)
```

**Constraints:**
- PK: table_id
- UNIQUE: table_number
- CHECK: capacity BETWEEN 2 AND 12
- CHECK: location IN ('Window', 'Patio', 'Main Dining', 'Bar Area', 'Private Room')
- CHECK: status IN ('Available', 'Occupied', 'Reserved', 'Maintenance')
- CHECK: is_active IN ('Y', 'N')

---

### 4. RESERVATIONS
**Purpose:** Table reservation records

```sql
RESERVATIONS (
    reservation_id      NUMBER(10)      PRIMARY KEY,
    customer_id         NUMBER(10)      NOT NULL,
    table_id            NUMBER(10)      NOT NULL,
    reservation_date    DATE            NOT NULL,
    reservation_time    TIMESTAMP       NOT NULL,
    party_size          NUMBER(2)       NOT NULL,
    status              VARCHAR2(20)    DEFAULT 'Confirmed' NOT NULL,
    special_requests    VARCHAR2(500),
    created_at          TIMESTAMP       DEFAULT SYSTIMESTAMP NOT NULL,
    confirmed_at        TIMESTAMP,
    
    CONSTRAINT fk_res_customer FOREIGN KEY (customer_id) 
        REFERENCES CUSTOMERS(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_res_table FOREIGN KEY (table_id) 
        REFERENCES TABLES(table_id) ON DELETE CASCADE
)
```

**Constraints:**
- PK: reservation_id
- FK: customer_id → CUSTOMERS(customer_id)
- FK: table_id → TABLES(table_id)
- CHECK: party_size BETWEEN 1 AND 12
- CHECK: status IN ('Confirmed', 'Completed', 'Cancelled', 'No-Show')
- CHECK: reservation_date >= TRUNC(SYSDATE)

---

### 5. MENU_CATEGORIES
**Purpose:** Organize menu items into categories

```sql
MENU_CATEGORIES (
    category_id     NUMBER(10)      PRIMARY KEY,
    category_name   VARCHAR2(50)    UNIQUE NOT NULL,
    description     VARCHAR2(200),
    display_order   NUMBER(3)       NOT NULL,
    is_active       CHAR(1)         DEFAULT 'Y' NOT NULL
)
```

**Constraints:**
- PK: category_id
- UNIQUE: category_name
- CHECK: display_order > 0
- CHECK: is_active IN ('Y', 'N')

---

### 6. MENU_ITEMS
**Purpose:** Individual menu items (dishes and beverages)

```sql
MENU_ITEMS (
    item_id             NUMBER(10)      PRIMARY KEY,
    category_id         NUMBER(10)      NOT NULL,
    item_name           VARCHAR2(100)   NOT NULL,
    description         VARCHAR2(500),
    price               NUMBER(8,2)     NOT NULL,
    cost                NUMBER(8,2)     NOT NULL,
    preparation_time    NUMBER(4)       NOT NULL,
    calories            NUMBER(6),
    dietary_labels      VARCHAR2(100),
    is_available        CHAR(1)         DEFAULT 'Y' NOT NULL,
    popularity_score    NUMBER(5,2)     DEFAULT 0,
    image_url           VARCHAR2(200),
    
    CONSTRAINT fk_item_category FOREIGN KEY (category_id) 
        REFERENCES MENU_CATEGORIES(category_id) ON DELETE CASCADE
)
```

**Constraints:**
- PK: item_id
- FK: category_id → MENU_CATEGORIES(category_id)
- CHECK: price > 0
- CHECK: cost >= 0
- CHECK: preparation_time > 0
- CHECK: calories >= 0
- CHECK: is_available IN ('Y', 'N')
- CHECK: popularity_score BETWEEN 0 AND 100

---

### 7. EMPLOYEES
**Purpose:** Restaurant staff information

```sql
EMPLOYEES (
    employee_id         NUMBER(10)      PRIMARY KEY,
    first_name          VARCHAR2(50)    NOT NULL,
    last_name           VARCHAR2(50)    NOT NULL,
    email               VARCHAR2(100)   UNIQUE NOT NULL,
    phone               VARCHAR2(20)    NOT NULL,
    role                VARCHAR2(30)    NOT NULL,
    hire_date           DATE            DEFAULT SYSDATE NOT NULL,
    hourly_rate         NUMBER(6,2)     NOT NULL,
    status              VARCHAR2(20)    DEFAULT 'Active' NOT NULL,
    address             VARCHAR2(200),
    emergency_contact   VARCHAR2(100),
    password            VARCHAR2(100)   NOT NULL
)
```

**Constraints:**
- PK: employee_id
- UNIQUE: email
- CHECK: role IN ('Manager', 'Chef', 'Waiter', 'Host', 'Bartender', 'Kitchen Staff')
- CHECK: hourly_rate > 0
- CHECK: status IN ('Active', 'On Leave', 'Terminated')

---

### 8. ORDERS
**Purpose:** Customer order master records

```sql
ORDERS (
    order_id            NUMBER(10)      PRIMARY KEY,
    customer_id         NUMBER(10),
    table_id            NUMBER(10)      NOT NULL,
    employee_id         NUMBER(10)      NOT NULL,
    order_date          DATE            DEFAULT SYSDATE NOT NULL,
    order_time          TIMESTAMP       DEFAULT SYSTIMESTAMP NOT NULL,
    status              VARCHAR2(20)    DEFAULT 'Pending' NOT NULL,
    subtotal            NUMBER(10,2)    DEFAULT 0 NOT NULL,
    tax_amount          NUMBER(10,2)    DEFAULT 0 NOT NULL,
    discount_amount     NUMBER(10,2)    DEFAULT 0 NOT NULL,
    total_amount        NUMBER(10,2)    DEFAULT 0 NOT NULL,
    payment_method      VARCHAR2(20),
    payment_status      VARCHAR2(20)    DEFAULT 'Pending' NOT NULL,
    special_instructions VARCHAR2(500),
    completed_at        TIMESTAMP,
    
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) 
        REFERENCES CUSTOMERS(customer_id) ON DELETE SET NULL,
    CONSTRAINT fk_order_table FOREIGN KEY (table_id) 
        REFERENCES TABLES(table_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) 
        REFERENCES EMPLOYEES(employee_id) ON DELETE CASCADE
)
```

**Constraints:**
- PK: order_id
- FK: customer_id → CUSTOMERS(customer_id) [nullable for walk-ins]
- FK: table_id → TABLES(table_id)
- FK: employee_id → EMPLOYEES(employee_id)
- CHECK: status IN ('Pending', 'Preparing', 'Ready', 'Served', 'Completed', 'Cancelled')
- CHECK: subtotal >= 0
- CHECK: tax_amount >= 0
- CHECK: discount_amount >= 0
- CHECK: total_amount >= 0
- CHECK: payment_method IN ('Cash', 'Credit Card', 'Debit Card', 'Mobile Pay')
- CHECK: payment_status IN ('Pending', 'Paid', 'Refunded')

---

### 9. ORDER_ITEMS
**Purpose:** Individual items within each order

```sql
ORDER_ITEMS (
    order_item_id       NUMBER(10)      PRIMARY KEY,
    order_id            NUMBER(10)      NOT NULL,
    item_id             NUMBER(10)      NOT NULL,
    quantity            NUMBER(3)       NOT NULL,
    unit_price          NUMBER(8,2)     NOT NULL,
    subtotal            NUMBER(10,2)    NOT NULL,
    special_instructions VARCHAR2(200),
    status              VARCHAR2(20)    DEFAULT 'Ordered' NOT NULL,
    
    CONSTRAINT fk_orderitem_order FOREIGN KEY (order_id) 
        REFERENCES ORDERS(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_item FOREIGN KEY (item_id) 
        REFERENCES MENU_ITEMS(item_id) ON DELETE CASCADE
)
```

**Constraints:**
- PK: order_item_id
- FK: order_id → ORDERS(order_id)
- FK: item_id → MENU_ITEMS(item_id)
- CHECK: quantity > 0
- CHECK: unit_price > 0
- CHECK: subtotal > 0
- CHECK: status IN ('Ordered', 'Preparing', 'Ready', 'Served')

---

### 10. SUPPLIERS
**Purpose:** Supplier information for ingredients

```sql
SUPPLIERS (
    supplier_id         NUMBER(10)      PRIMARY KEY,
    supplier_name       VARCHAR2(100)   NOT NULL,
    contact_person      VARCHAR2(100)   NOT NULL,
    email               VARCHAR2(100)   NOT NULL,
    phone               VARCHAR2(20)    NOT NULL,
    address             VARCHAR2(200),
    payment_terms       VARCHAR2(50)    DEFAULT 'Net 30',
    rating              NUMBER(2,1)     DEFAULT 3.0,
    status              VARCHAR2(20)    DEFAULT 'Active' NOT NULL
)
```

**Constraints:**
- PK: supplier_id
- CHECK: rating BETWEEN 1.0 AND 5.0
- CHECK: status IN ('Active', 'Inactive')
- CHECK: payment_terms IN ('Net 30', 'Net 60', 'COD', 'Prepaid')

---

### 11. INGREDIENTS
**Purpose:** Inventory management for ingredients

```sql
INGREDIENTS (
    ingredient_id       NUMBER(10)      PRIMARY KEY,
    supplier_id         NUMBER(10)      NOT NULL,
    ingredient_name     VARCHAR2(100)   NOT NULL,
    category            VARCHAR2(50)    NOT NULL,
    unit_of_measure     VARCHAR2(20)    NOT NULL,
    quantity_in_stock   NUMBER(10,2)    DEFAULT 0 NOT NULL,
    reorder_level       NUMBER(10,2)    NOT NULL,
    unit_cost           NUMBER(8,2)     NOT NULL,
    last_ordered_date   DATE,
    expiry_date         DATE,
    storage_location    VARCHAR2(50),
    
    CONSTRAINT fk_ingredient_supplier FOREIGN KEY (supplier_id) 
        REFERENCES SUPPLIERS(supplier_id) ON DELETE CASCADE
)
```

**Constraints:**
- PK: ingredient_id
- FK: supplier_id → SUPPLIERS(supplier_id)
- CHECK: category IN ('Meat', 'Vegetable', 'Dairy', 'Spice', 'Grain', 'Beverage', 'Other')
- CHECK: unit_of_measure IN ('kg', 'lbs', 'liters', 'gallons', 'pieces', 'boxes')
- CHECK: quantity_in_stock >= 0
- CHECK: reorder_level >= 0
- CHECK: unit_cost >= 0

---

### 12. RECIPE (Junction Table for Menu_Items ↔ Ingredients)
**Purpose:** Link menu items to required ingredients with quantities

```sql
RECIPE (
    recipe_id           NUMBER(10)      PRIMARY KEY,
    item_id             NUMBER(10)      NOT NULL,
    ingredient_id       NUMBER(10)      NOT NULL,
    quantity_required   NUMBER(10,2)    NOT NULL,
    unit                VARCHAR2(20)    NOT NULL,
    
    CONSTRAINT fk_recipe_item FOREIGN KEY (item_id) 
        REFERENCES MENU_ITEMS(item_id) ON DELETE CASCADE,
    CONSTRAINT fk_recipe_ingredient FOREIGN KEY (ingredient_id) 
        REFERENCES INGREDIENTS(ingredient_id) ON DELETE CASCADE,
    CONSTRAINT uk_recipe_item_ingredient UNIQUE (item_id, ingredient_id)
)
```

**Constraints:**
- PK: recipe_id
- FK: item_id → MENU_ITEMS(item_id)
- FK: ingredient_id → INGREDIENTS(ingredient_id)
- UNIQUE: (item_id, ingredient_id) - One ingredient used once per menu item
- CHECK: quantity_required > 0

---

## Indexes for Performance Optimization

```sql
-- Customer lookups
CREATE INDEX idx_customer_email ON CUSTOMERS(email);
CREATE INDEX idx_customer_phone ON CUSTOMERS(phone);

-- Order queries
CREATE INDEX idx_order_date ON ORDERS(order_date);
CREATE INDEX idx_order_customer ON ORDERS(customer_id);
CREATE INDEX idx_order_table ON ORDERS(table_id);
CREATE INDEX idx_order_employee ON ORDERS(employee_id);
CREATE INDEX idx_order_status ON ORDERS(status);

-- Reservation queries
CREATE INDEX idx_res_date ON RESERVATIONS(reservation_date);
CREATE INDEX idx_res_customer ON RESERVATIONS(customer_id);
CREATE INDEX idx_res_table ON RESERVATIONS(table_id);

-- Menu item searches
CREATE INDEX idx_item_category ON MENU_ITEMS(category_id);
CREATE INDEX idx_item_available ON MENU_ITEMS(is_available);

-- Order items
CREATE INDEX idx_orderitem_order ON ORDER_ITEMS(order_id);
CREATE INDEX idx_orderitem_item ON ORDER_ITEMS(item_id);

-- Ingredients
CREATE INDEX idx_ingredient_supplier ON INGREDIENTS(supplier_id);
CREATE INDEX idx_ingredient_stock ON INGREDIENTS(quantity_in_stock);

-- Recipe lookups
CREATE INDEX idx_recipe_item ON RECIPE(item_id);
CREATE INDEX idx_recipe_ingredient ON RECIPE(ingredient_id);
```

---

## Normalization Analysis

### First Normal Form (1NF) 
- All attributes contain atomic values
- No repeating groups
- Each column has a unique name

### Second Normal Form (2NF) 
- Meets 1NF requirements
- All non-key attributes are fully dependent on the primary key
- No partial dependencies

### Third Normal Form (3NF) 
- Meets 2NF requirements
- No transitive dependencies
- All attributes depend only on the primary key

**Conclusion:** The schema is normalized to 3NF, eliminating redundancy while maintaining data integrity.

---

## Data Types Summary

**Numeric Types:**
- `NUMBER(10)` - IDs and large integers
- `NUMBER(2)` - Small integers (capacity, party size)
- `NUMBER(8,2)` - Money/currency values
- `NUMBER(10,2)` - Larger currency amounts and quantities

**String Types:**
- `VARCHAR2(20-500)` - Variable length strings based on content
- `CHAR(1)` - Fixed single character flags

**Date/Time Types:**
- `DATE` - Date values
- `TIMESTAMP` - Date and time with precision

---

## Referential Integrity Summary

| Child Table | Foreign Key | Parent Table | Delete Rule |
|------------|-------------|--------------|-------------|
| LOYALTY_MEMBERSHIPS | customer_id | CUSTOMERS | CASCADE |
| RESERVATIONS | customer_id | CUSTOMERS | CASCADE |
| RESERVATIONS | table_id | TABLES | CASCADE |
| MENU_ITEMS | category_id | MENU_CATEGORIES | CASCADE |
| ORDERS | customer_id | CUSTOMERS | SET NULL |
| ORDERS | table_id | TABLES | CASCADE |
| ORDERS | employee_id | EMPLOYEES | CASCADE |
| ORDER_ITEMS | order_id | ORDERS | CASCADE |
| ORDER_ITEMS | item_id | MENU_ITEMS | CASCADE |
| INGREDIENTS | supplier_id | SUPPLIERS | CASCADE |
| RECIPE | item_id | MENU_ITEMS | CASCADE |
| RECIPE | ingredient_id | INGREDIENTS | CASCADE |

---

This logical schema design provides a complete, normalized, and optimized database structure for the Restaurant Management System.
