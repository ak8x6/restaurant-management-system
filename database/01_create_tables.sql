


CREATE TABLE CUSTOMERS (
    customer_id         NUMBER(10)      PRIMARY KEY,
    first_name          VARCHAR2(50)    NOT NULL,
    last_name           VARCHAR2(50)    NOT NULL,
    email               VARCHAR2(100)   UNIQUE NOT NULL,
    phone               VARCHAR2(20)    NOT NULL,
    date_of_birth       DATE,
    dietary_restrictions VARCHAR2(200),
    registration_date   DATE            DEFAULT SYSDATE NOT NULL,
    total_visits        NUMBER(6)       DEFAULT 0,
    preferences         VARCHAR2(500),
    CONSTRAINT chk_total_visits CHECK (total_visits >= 0)
);



CREATE TABLE LOYALTY_MEMBERSHIPS (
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
        REFERENCES CUSTOMERS(customer_id) ON DELETE CASCADE,
    CONSTRAINT chk_membership_tier CHECK (membership_tier IN ('Bronze', 'Silver', 'Gold', 'Platinum')),
    CONSTRAINT chk_points_balance CHECK (points_balance >= 0),
    CONSTRAINT chk_membership_status CHECK (status IN ('Active', 'Expired', 'Suspended')),
    CONSTRAINT chk_expiry_date CHECK (expiry_date > join_date)
);



CREATE TABLE TABLES (
    table_id        NUMBER(10)      PRIMARY KEY,
    table_number    NUMBER(3)       UNIQUE NOT NULL,
    capacity        NUMBER(2)       NOT NULL,
    location        VARCHAR2(50)    NOT NULL,
    status          VARCHAR2(20)    DEFAULT 'Available' NOT NULL,
    is_active       CHAR(1)         DEFAULT 'Y' NOT NULL,
    CONSTRAINT chk_table_capacity CHECK (capacity BETWEEN 2 AND 12),
    CONSTRAINT chk_table_location CHECK (location IN ('Window', 'Patio', 'Main Dining', 'Bar Area', 'Private Room')),
    CONSTRAINT chk_table_status CHECK (status IN ('Available', 'Occupied', 'Reserved', 'Maintenance')),
    CONSTRAINT chk_table_active CHECK (is_active IN ('Y', 'N'))
);



CREATE TABLE RESERVATIONS (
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
        REFERENCES TABLES(table_id) ON DELETE CASCADE,
    CONSTRAINT chk_party_size CHECK (party_size BETWEEN 1 AND 12),
    CONSTRAINT chk_res_status CHECK (status IN ('Confirmed', 'Completed', 'Cancelled', 'No-Show'))
);



CREATE TABLE MENU_CATEGORIES (
    category_id     NUMBER(10)      PRIMARY KEY,
    category_name   VARCHAR2(50)    UNIQUE NOT NULL,
    description     VARCHAR2(200),
    display_order   NUMBER(3)       NOT NULL,
    is_active       CHAR(1)         DEFAULT 'Y' NOT NULL,
    CONSTRAINT chk_display_order CHECK (display_order > 0),
    CONSTRAINT chk_category_active CHECK (is_active IN ('Y', 'N'))
);



CREATE TABLE MENU_ITEMS (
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
        REFERENCES MENU_CATEGORIES(category_id) ON DELETE CASCADE,
    CONSTRAINT chk_item_price CHECK (price > 0),
    CONSTRAINT chk_item_cost CHECK (cost >= 0),
    CONSTRAINT chk_prep_time CHECK (preparation_time > 0),
    CONSTRAINT chk_calories CHECK (calories >= 0),
    CONSTRAINT chk_item_available CHECK (is_available IN ('Y', 'N')),
    CONSTRAINT chk_popularity CHECK (popularity_score BETWEEN 0 AND 100)
);



CREATE TABLE EMPLOYEES (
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
    password            VARCHAR2(100)   NOT NULL,
    CONSTRAINT chk_employee_role CHECK (role IN ('Manager', 'Chef', 'Waiter', 'Host', 'Bartender', 'Kitchen Staff')),
    CONSTRAINT chk_hourly_rate CHECK (hourly_rate > 0),
    CONSTRAINT chk_employee_status CHECK (status IN ('Active', 'On Leave', 'Terminated'))
);



CREATE TABLE ORDERS (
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
        REFERENCES EMPLOYEES(employee_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_status CHECK (status IN ('Pending', 'Preparing', 'Ready', 'Served', 'Completed', 'Cancelled')),
    CONSTRAINT chk_subtotal CHECK (subtotal >= 0),
    CONSTRAINT chk_tax_amount CHECK (tax_amount >= 0),
    CONSTRAINT chk_discount_amount CHECK (discount_amount >= 0),
    CONSTRAINT chk_total_amount CHECK (total_amount >= 0),
    CONSTRAINT chk_payment_method CHECK (payment_method IN ('Cash', 'Credit Card', 'Debit Card', 'Mobile Pay')),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('Pending', 'Paid', 'Refunded'))
);



CREATE TABLE ORDER_ITEMS (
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
        REFERENCES MENU_ITEMS(item_id) ON DELETE CASCADE,
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price > 0),
    CONSTRAINT chk_oi_subtotal CHECK (subtotal > 0),
    CONSTRAINT chk_orderitem_status CHECK (status IN ('Ordered', 'Preparing', 'Ready', 'Served'))
);



CREATE TABLE SUPPLIERS (
    supplier_id         NUMBER(10)      PRIMARY KEY,
    supplier_name       VARCHAR2(100)   NOT NULL,
    contact_person      VARCHAR2(100)   NOT NULL,
    email               VARCHAR2(100)   NOT NULL,
    phone               VARCHAR2(20)    NOT NULL,
    address             VARCHAR2(200),
    payment_terms       VARCHAR2(50)    DEFAULT 'Net 30',
    rating              NUMBER(2,1)     DEFAULT 3.0,
    status              VARCHAR2(20)    DEFAULT 'Active' NOT NULL,
    CONSTRAINT chk_supplier_rating CHECK (rating BETWEEN 1.0 AND 5.0),
    CONSTRAINT chk_supplier_status CHECK (status IN ('Active', 'Inactive')),
    CONSTRAINT chk_payment_terms CHECK (payment_terms IN ('Net 30', 'Net 60', 'COD', 'Prepaid'))
);



CREATE TABLE INGREDIENTS (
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
        REFERENCES SUPPLIERS(supplier_id) ON DELETE CASCADE,
    CONSTRAINT chk_ingredient_category CHECK (category IN ('Meat', 'Vegetable', 'Dairy', 'Spice', 'Grain', 'Beverage', 'Other')),
    CONSTRAINT chk_unit_of_measure CHECK (unit_of_measure IN ('kg', 'lbs', 'liters', 'gallons', 'pieces', 'boxes')),
    CONSTRAINT chk_quantity_stock CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_reorder_level CHECK (reorder_level >= 0),
    CONSTRAINT chk_unit_cost CHECK (unit_cost >= 0)
);



CREATE TABLE RECIPE (
    recipe_id           NUMBER(10)      PRIMARY KEY,
    item_id             NUMBER(10)      NOT NULL,
    ingredient_id       NUMBER(10)      NOT NULL,
    quantity_required   NUMBER(10,2)    NOT NULL,
    unit                VARCHAR2(20)    NOT NULL,
    CONSTRAINT fk_recipe_item FOREIGN KEY (item_id) 
        REFERENCES MENU_ITEMS(item_id) ON DELETE CASCADE,
    CONSTRAINT fk_recipe_ingredient FOREIGN KEY (ingredient_id) 
        REFERENCES INGREDIENTS(ingredient_id) ON DELETE CASCADE,
    CONSTRAINT uk_recipe_item_ingredient UNIQUE (item_id, ingredient_id),
    CONSTRAINT chk_quantity_required CHECK (quantity_required > 0)
);
