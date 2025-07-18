








CREATE INDEX idx_orders_date 
ON ORDERS(order_date);








CREATE INDEX idx_menu_items_category 
ON MENU_ITEMS(category_id);








CREATE INDEX idx_reservations_date 
ON RESERVATIONS(reservation_date);






SELECT 
    index_name,
    table_name,
    uniqueness,
    status
FROM user_indexes
WHERE index_name IN ('IDX_ORDERS_DATE', 'IDX_MENU_ITEMS_CATEGORY', 'IDX_RESERVATIONS_DATE')
ORDER BY table_name, index_name;


SELECT 
    ic.index_name,
    ic.table_name,
    ic.column_name,
    ic.column_position
FROM user_ind_columns ic
WHERE ic.index_name IN ('IDX_ORDERS_DATE', 'IDX_MENU_ITEMS_CATEGORY', 'IDX_RESERVATIONS_DATE')
ORDER BY ic.index_name, ic.column_position;


SELECT '3 indexes created successfully!' AS status FROM DUAL;
