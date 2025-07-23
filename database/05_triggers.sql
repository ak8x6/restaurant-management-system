












CREATE OR REPLACE TRIGGER trg_update_customer_visits
AFTER UPDATE OF status ON ORDERS
FOR EACH ROW
WHEN (NEW.status = 'Completed' AND OLD.status != 'Completed')
BEGIN
    
    UPDATE CUSTOMERS
    SET total_visits = total_visits + 1
    WHERE customer_id = :NEW.customer_id;
END;
/








CREATE OR REPLACE TRIGGER trg_calculate_order_total
AFTER INSERT ON ORDER_ITEMS
FOR EACH ROW
BEGIN
    
    UPDATE ORDERS
    SET subtotal = subtotal + :NEW.subtotal,
        total_amount = (subtotal + :NEW.subtotal) + tax_amount - discount_amount
    WHERE order_id = :NEW.order_id;
END;
/






SELECT 
    trigger_name,
    trigger_type,
    triggering_event,
    table_name,
    status
FROM user_triggers
WHERE trigger_name IN ('TRG_UPDATE_CUSTOMER_VISITS', 'TRG_CALCULATE_ORDER_TOTAL')
ORDER BY trigger_name;


SELECT '2 triggers created successfully!' AS status FROM DUAL;
