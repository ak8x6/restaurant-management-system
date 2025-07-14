












CREATE OR REPLACE VIEW WAITER_ACTIVE_ORDERS AS
SELECT 
    o.order_id,
    o.table_id,
    t.table_number,
    t.location AS table_location,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.phone AS customer_phone,
    o.order_date,
    TO_CHAR(o.order_time, 'HH24:MI') AS order_time,
    o.status,
    o.subtotal,
    o.tax_amount,
    o.total_amount,
    o.payment_status,
    o.special_instructions
FROM ORDERS o
JOIN TABLES t ON o.table_id = t.table_id
LEFT JOIN CUSTOMERS c ON o.customer_id = c.customer_id
WHERE o.status IN ('Pending', 'Preparing', 'Ready', 'Served')
ORDER BY o.order_time DESC;


CREATE OR REPLACE VIEW WAITER_MENU_VIEW AS
SELECT 
    mi.item_id,
    mi.item_name,
    mi.description,
    mi.price,
    mc.category_name,
    mi.preparation_time,
    mi.dietary_labels,
    mi.is_available,
    mi.popularity_score
FROM MENU_ITEMS mi
JOIN MENU_CATEGORIES mc ON mi.category_id = mc.category_id
WHERE mi.is_available = 'Y'
ORDER BY mc.display_order, mi.item_name;


CREATE OR REPLACE VIEW WAITER_CUSTOMER_INFO AS
SELECT 
    customer_id,
    first_name || ' ' || last_name AS customer_name,
    phone,
    dietary_restrictions,
    preferences,
    total_visits
FROM CUSTOMERS
ORDER BY last_name, first_name;


CREATE OR REPLACE VIEW WAITER_TABLE_STATUS AS
SELECT 
    table_id,
    table_number,
    capacity,
    location,
    status,
    is_active
FROM TABLES
WHERE is_active = 'Y'
ORDER BY table_number;






CREATE OR REPLACE VIEW HOST_RESERVATION_VIEW AS
SELECT 
    r.reservation_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.phone AS customer_phone,
    c.email AS customer_email,
    r.reservation_date,
    TO_CHAR(r.reservation_time, 'HH24:MI') AS reservation_time,
    r.party_size,
    t.table_number,
    t.location AS table_location,
    r.status,
    r.special_requests,
    TO_CHAR(r.created_at, 'YYYY-MM-DD HH24:MI') AS booked_at
FROM RESERVATIONS r
JOIN CUSTOMERS c ON r.customer_id = c.customer_id
JOIN TABLES t ON r.table_id = t.table_id

ORDER BY r.reservation_date DESC, r.reservation_time DESC;


CREATE OR REPLACE VIEW HOST_TABLE_MANAGEMENT AS
SELECT 
    t.table_id,
    t.table_number,
    t.capacity,
    t.location,
    t.status,
    COUNT(r.reservation_id) AS today_reservations
FROM TABLES t
LEFT JOIN RESERVATIONS r ON t.table_id = r.table_id 
    
    AND r.status = 'Confirmed'
WHERE t.is_active = 'Y'
GROUP BY t.table_id, t.table_number, t.capacity, t.location, t.status
ORDER BY t.table_number;


CREATE OR REPLACE VIEW HOST_CUSTOMER_LIST AS
SELECT 
    customer_id,
    first_name || ' ' || last_name AS customer_name,
    phone,
    email,
    total_visits,
    registration_date
FROM CUSTOMERS
ORDER BY last_name, first_name;






CREATE OR REPLACE VIEW CHEF_ORDER_QUEUE AS
SELECT 
    o.order_id,
    t.table_number,
    TO_CHAR(o.order_time, 'HH24:MI') AS order_time,
    o.status AS order_status,
    oi.order_item_id,
    mi.item_name,
    oi.quantity,
    oi.special_instructions,
    oi.status AS item_status,
    mi.preparation_time
FROM ORDERS o
JOIN TABLES t ON o.table_id = t.table_id
JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
JOIN MENU_ITEMS mi ON oi.item_id = mi.item_id
WHERE o.status IN ('Pending', 'Preparing')
ORDER BY o.order_time, o.order_id, oi.order_item_id;


CREATE OR REPLACE VIEW CHEF_INGREDIENT_STOCK AS
SELECT 
    ingredient_id,
    ingredient_name,
    category,
    quantity_in_stock,
    unit_of_measure,
    reorder_level,
    CASE 
        WHEN quantity_in_stock <= reorder_level THEN 'LOW STOCK'
        WHEN quantity_in_stock <= (reorder_level * 1.5) THEN 'WARNING'
        ELSE 'OK'
    END AS stock_status,
    storage_location,
    expiry_date
FROM INGREDIENTS
ORDER BY 
    CASE 
        WHEN quantity_in_stock <= reorder_level THEN 1
        WHEN quantity_in_stock <= (reorder_level * 1.5) THEN 2
        ELSE 3
    END,
    ingredient_name;


CREATE OR REPLACE VIEW CHEF_MENU_ITEMS AS
SELECT 
    mi.item_id,
    mi.item_name,
    mc.category_name,
    mi.preparation_time,
    mi.cost,
    mi.is_available,
    mi.popularity_score
FROM MENU_ITEMS mi
JOIN MENU_CATEGORIES mc ON mi.category_id = mc.category_id
ORDER BY mc.display_order, mi.item_name;


CREATE OR REPLACE VIEW CHEF_RECIPE_INFO AS
SELECT 
    mi.item_id,
    mi.item_name,
    i.ingredient_name,
    r.quantity_required,
    r.unit,
    i.quantity_in_stock,
    i.unit_of_measure
FROM MENU_ITEMS mi
JOIN RECIPE r ON mi.item_id = r.item_id
JOIN INGREDIENTS i ON r.ingredient_id = i.ingredient_id
WHERE mi.is_available = 'Y'
ORDER BY mi.item_name, i.ingredient_name;






CREATE OR REPLACE VIEW MANAGER_DAILY_SALES AS
SELECT 
    e.first_name || ' ' || e.last_name AS employee_name,
    e.role,
    TRUNC(o.order_date) AS sales_date,
    COUNT(o.order_id) AS orders_served,
    SUM(o.total_amount) AS total_sales,
    AVG(o.total_amount) AS avg_order_value
FROM ORDERS o
JOIN EMPLOYEES e ON o.employee_id = e.employee_id
WHERE o.status = 'Completed' 
    AND o.payment_status = 'Paid'
    
GROUP BY e.employee_id, e.first_name, e.last_name, e.role, TRUNC(o.order_date)
ORDER BY sales_date DESC, total_sales DESC;


CREATE OR REPLACE VIEW MANAGER_MENU_PERFORMANCE AS
SELECT 
    mi.item_id,
    mi.item_name,
    mc.category_name,
    mi.price,
    mi.cost,
    mi.price - mi.cost AS profit_per_item,
    COUNT(oi.order_item_id) AS times_ordered,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue,
    mi.is_available
FROM MENU_ITEMS mi
JOIN MENU_CATEGORIES mc ON mi.category_id = mc.category_id
LEFT JOIN ORDER_ITEMS oi ON mi.item_id = oi.item_id
LEFT JOIN ORDERS o ON oi.order_id = o.order_id 
    AND o.status = 'Completed'
    
GROUP BY mi.item_id, mi.item_name, mc.category_name, mi.price, mi.cost, mi.is_available
ORDER BY total_quantity_sold DESC NULLS LAST;


CREATE OR REPLACE VIEW MANAGER_CUSTOMER_INSIGHTS AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    c.total_visits,
    lm.membership_tier,
    lm.points_balance,
    lm.total_points_earned,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS lifetime_value
FROM CUSTOMERS c
LEFT JOIN LOYALTY_MEMBERSHIPS lm ON c.customer_id = lm.customer_id
LEFT JOIN ORDERS o ON c.customer_id = o.customer_id 
    AND o.status = 'Completed'
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.total_visits,
         lm.membership_tier, lm.points_balance, lm.total_points_earned
ORDER BY lifetime_value DESC NULLS LAST;


CREATE OR REPLACE VIEW MANAGER_INVENTORY_OVERVIEW AS
SELECT 
    i.ingredient_id,
    i.ingredient_name,
    i.category,
    i.quantity_in_stock,
    i.reorder_level,
    i.unit_of_measure,
    i.unit_cost,
    s.supplier_name,
    s.contact_person,
    s.phone AS supplier_phone,
    s.rating AS supplier_rating,
    CASE 
        WHEN i.quantity_in_stock <= i.reorder_level THEN 'REORDER NOW'
        WHEN i.quantity_in_stock <= (i.reorder_level * 1.5) THEN 'LOW STOCK'
        ELSE 'ADEQUATE'
    END AS stock_status
FROM INGREDIENTS i
JOIN SUPPLIERS s ON i.supplier_id = s.supplier_id
ORDER BY 
    CASE 
        WHEN i.quantity_in_stock <= i.reorder_level THEN 1
        WHEN i.quantity_in_stock <= (i.reorder_level * 1.5) THEN 2
        ELSE 3
    END,
    i.ingredient_name;


CREATE OR REPLACE VIEW MANAGER_EMPLOYEE_PERFORMANCE AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    e.role,
    e.status,
    COUNT(o.order_id) AS orders_served,
    SUM(o.total_amount) AS total_sales,
    AVG(o.total_amount) AS avg_order_value,
    TRUNC(SYSDATE) - TRUNC(e.hire_date) AS days_employed
FROM EMPLOYEES e
LEFT JOIN ORDERS o ON e.employee_id = o.employee_id 
    AND o.status = 'Completed'
    AND o.order_date >= TRUNC(SYSDATE) - 30
WHERE e.status = 'Active'
GROUP BY e.employee_id, e.first_name, e.last_name, e.role, e.status, e.hire_date
ORDER BY total_sales DESC NULLS LAST;






CREATE OR REPLACE VIEW ADMIN_SYSTEM_OVERVIEW AS
SELECT 
    'CUSTOMERS' AS table_name, COUNT(*) AS record_count FROM CUSTOMERS
UNION ALL
SELECT 'ORDERS' AS table_name, COUNT(*) AS record_count FROM ORDERS
UNION ALL
SELECT 'ORDER_ITEMS' AS table_name, COUNT(*) AS record_count FROM ORDER_ITEMS
UNION ALL
SELECT 'MENU_ITEMS' AS table_name, COUNT(*) AS record_count FROM MENU_ITEMS
UNION ALL
SELECT 'RESERVATIONS' AS table_name, COUNT(*) AS record_count FROM RESERVATIONS
UNION ALL
SELECT 'EMPLOYEES' AS table_name, COUNT(*) AS record_count FROM EMPLOYEES
UNION ALL
SELECT 'INGREDIENTS' AS table_name, COUNT(*) AS record_count FROM INGREDIENTS
UNION ALL
SELECT 'SUPPLIERS' AS table_name, COUNT(*) AS record_count FROM SUPPLIERS
ORDER BY table_name;






GRANT SELECT ON WAITER_ACTIVE_ORDERS TO restaurant_waiter_role;
GRANT SELECT ON WAITER_MENU_VIEW TO restaurant_waiter_role;
GRANT SELECT ON WAITER_CUSTOMER_INFO TO restaurant_waiter_role;
GRANT SELECT ON WAITER_TABLE_STATUS TO restaurant_waiter_role;


GRANT SELECT ON HOST_RESERVATION_VIEW TO restaurant_host_role;
GRANT SELECT ON HOST_TABLE_MANAGEMENT TO restaurant_host_role;
GRANT SELECT ON HOST_CUSTOMER_LIST TO restaurant_host_role;


GRANT SELECT ON CHEF_ORDER_QUEUE TO restaurant_chef_role;
GRANT SELECT ON CHEF_INGREDIENT_STOCK TO restaurant_chef_role;
GRANT SELECT ON CHEF_MENU_ITEMS TO restaurant_chef_role;
GRANT SELECT ON CHEF_RECIPE_INFO TO restaurant_chef_role;


GRANT SELECT ON MANAGER_DAILY_SALES TO restaurant_manager_role;
GRANT SELECT ON MANAGER_MENU_PERFORMANCE TO restaurant_manager_role;
GRANT SELECT ON MANAGER_CUSTOMER_INSIGHTS TO restaurant_manager_role;
GRANT SELECT ON MANAGER_INVENTORY_OVERVIEW TO restaurant_manager_role;
GRANT SELECT ON MANAGER_EMPLOYEE_PERFORMANCE TO restaurant_manager_role;


GRANT SELECT ON ADMIN_SYSTEM_OVERVIEW TO restaurant_limited_admin_role;






SELECT view_name, text_length 
FROM user_views 
WHERE view_name LIKE '%_VIEW' 
   OR view_name LIKE 'WAITER_%'
   OR view_name LIKE 'HOST_%'
   OR view_name LIKE 'CHEF_%'
   OR view_name LIKE 'MANAGER_%'
   OR view_name LIKE 'ADMIN_%'
ORDER BY view_name;


SELECT COUNT(*) AS total_views_created
FROM user_views 
WHERE view_name LIKE '%_VIEW' 
   OR view_name LIKE 'WAITER_%'
   OR view_name LIKE 'HOST_%'
   OR view_name LIKE 'CHEF_%'
   OR view_name LIKE 'MANAGER_%'
   OR view_name LIKE 'ADMIN_%';


SELECT '17 Role-specific views created successfully!' AS status FROM DUAL;
SELECT 'Views grant users access only to data relevant to their work' AS security_note FROM DUAL;
