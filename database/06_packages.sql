



CREATE OR REPLACE PACKAGE restaurant_package AS
    
    PROCEDURE adjust_menu_price (
        p_item_id           IN NUMBER,
        p_inflation_rate    IN NUMBER,
        p_new_price         OUT NUMBER
    );
    
    PROCEDURE adjust_hourly_rate (
        p_role              IN VARCHAR2,
        p_inflation_rate    IN NUMBER,
        p_employees_updated OUT NUMBER,
        p_total_increase    OUT NUMBER
    );
    
END restaurant_package;
/





CREATE TABLE ERROR_LOG (
    error_id            NUMBER          GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    error_timestamp     TIMESTAMP       DEFAULT SYSTIMESTAMP NOT NULL,
    procedure_name      VARCHAR2(100)   NOT NULL,
    error_code          NUMBER,
    error_message       VARCHAR2(4000),
    error_type          VARCHAR2(50),
    user_name           VARCHAR2(100),
    additional_info     VARCHAR2(4000),
    CONSTRAINT chk_error_type CHECK (error_type IN ('SYSTEM', 'USER_DEFINED', 'BUSINESS_LOGIC', 'DATA_VALIDATION'))
);
/





CREATE OR REPLACE PACKAGE BODY restaurant_package AS

    
    
    
    
    PROCEDURE adjust_menu_price (
        p_item_id           IN NUMBER,
        p_inflation_rate    IN NUMBER,
        p_new_price         OUT NUMBER
    ) AS
        v_old_price         NUMBER(8,2);
        v_item_name         VARCHAR2(100);
        v_item_exists       NUMBER;
        v_error_msg         VARCHAR2(4000);
        v_additional_info   VARCHAR2(4000);
        
        invalid_price_adjustment EXCEPTION;
        
    BEGIN
        IF p_item_id IS NULL THEN
            v_error_msg := 'Item ID cannot be NULL';
            v_additional_info := 'Procedure called with NULL item_id parameter';
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', -20002, v_error_msg, 'DATA_VALIDATION', USER, v_additional_info);
            COMMIT;
            
            DBMS_OUTPUT.PUT_LINE('ERROR: ' || v_error_msg);
            DBMS_OUTPUT.PUT_LINE('Please provide a valid menu item ID.');
            p_new_price := NULL;
            RETURN;
        END IF;
        
        IF p_inflation_rate IS NULL OR p_inflation_rate < -100 OR p_inflation_rate > 1000 THEN
            v_error_msg := 'Invalid inflation rate: ' || NVL(TO_CHAR(p_inflation_rate), 'NULL');
            v_additional_info := 'Item ID: ' || p_item_id || ', Inflation rate must be between -100% and 1000%';
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', -20001, v_error_msg, 'BUSINESS_LOGIC', USER, v_additional_info);
            COMMIT;
            
            RAISE invalid_price_adjustment;
        END IF;
        
      
        SELECT COUNT(*) INTO v_item_exists
        FROM MENU_ITEMS
        WHERE item_id = p_item_id;
        
        IF v_item_exists = 0 THEN
            v_error_msg := 'Menu item ID ' || p_item_id || ' does not exist in the database';
            v_additional_info := 'Attempted to adjust price for non-existent item';
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', -20003, v_error_msg, 'DATA_VALIDATION', USER, v_additional_info);
            COMMIT;
            
            DBMS_OUTPUT.PUT_LINE('ERROR: ' || v_error_msg);
            DBMS_OUTPUT.PUT_LINE('Please verify the menu item ID and try again.');
            p_new_price := NULL;
            RETURN;
        END IF;
       
        SELECT price, item_name
        INTO v_old_price, v_item_name
        FROM MENU_ITEMS
        WHERE item_id = p_item_id;
        
        p_new_price := v_old_price * (1 + p_inflation_rate / 100);
        p_new_price := ROUND(p_new_price, 2);
        
       
        IF p_new_price <= 0 THEN
            v_error_msg := 'Calculated price cannot be zero or negative';
            v_additional_info := 'Item: ' || v_item_name || ', Old price: $' || v_old_price || 
                               ', Inflation rate: ' || p_inflation_rate || '%, Calculated price: $' || p_new_price;
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', -20001, v_error_msg, 'BUSINESS_LOGIC', USER, v_additional_info);
            COMMIT;
            
            RAISE invalid_price_adjustment;
        END IF;
        
     
        UPDATE MENU_ITEMS
        SET price = p_new_price
        WHERE item_id = p_item_id;
        
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('SUCCESS: Menu item "' || v_item_name || '" price adjusted successfully!');
        DBMS_OUTPUT.PUT_LINE('Old price: $' || v_old_price);
        DBMS_OUTPUT.PUT_LINE('Inflation rate: ' || p_inflation_rate || '%');
        DBMS_OUTPUT.PUT_LINE('New price: $' || p_new_price);
        
    EXCEPTION
       
        WHEN invalid_price_adjustment THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('==============================================');
            DBMS_OUTPUT.PUT_LINE('BUSINESS LOGIC ERROR: Invalid Price Adjustment');
            DBMS_OUTPUT.PUT_LINE('The inflation rate provided is invalid or would result in an invalid price.');
            DBMS_OUTPUT.PUT_LINE('Valid range: -100% to 1000%');
            DBMS_OUTPUT.PUT_LINE('Price must remain positive after adjustment.');
            DBMS_OUTPUT.PUT_LINE('Error has been logged. Please contact support if needed.');
            DBMS_OUTPUT.PUT_LINE('==============================================');
            p_new_price := NULL;
        
       
        WHEN NO_DATA_FOUND THEN
            ROLLBACK;
            v_error_msg := 'No data found for item ID: ' || p_item_id;
            v_additional_info := 'SELECT statement returned no rows';
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', SQLCODE, v_error_msg, 'SYSTEM', USER, v_additional_info);
            COMMIT;
            
            DBMS_OUTPUT.PUT_LINE('==============================================');
            DBMS_OUTPUT.PUT_LINE('DATA ERROR: Menu item not found');
            DBMS_OUTPUT.PUT_LINE('The specified menu item does not exist in the system.');
            DBMS_OUTPUT.PUT_LINE('Item ID: ' || p_item_id);
            DBMS_OUTPUT.PUT_LINE('Please verify the item ID and try again.');
            DBMS_OUTPUT.PUT_LINE('==============================================');
            p_new_price := NULL;
        
       
        WHEN TOO_MANY_ROWS THEN
            ROLLBACK;
            v_error_msg := 'Multiple rows returned for item ID: ' || p_item_id;
            v_additional_info := 'Data integrity issue - duplicate item_id in MENU_ITEMS table';
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', SQLCODE, v_error_msg, 'SYSTEM', USER, v_additional_info);
            COMMIT;
            
            DBMS_OUTPUT.PUT_LINE('==============================================');
            DBMS_OUTPUT.PUT_LINE('SYSTEM ERROR: Data Integrity Issue');
            DBMS_OUTPUT.PUT_LINE('Multiple menu items found with the same ID.');
            DBMS_OUTPUT.PUT_LINE('This indicates a database integrity problem.');
            DBMS_OUTPUT.PUT_LINE('Please contact your database administrator immediately.');
            DBMS_OUTPUT.PUT_LINE('==============================================');
            p_new_price := NULL;
        
       
        WHEN VALUE_ERROR THEN
            ROLLBACK;
            v_error_msg := 'Invalid data type or value conversion error';
            v_additional_info := 'Item ID: ' || p_item_id || ', Inflation rate: ' || p_inflation_rate;
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', SQLCODE, v_error_msg, 'SYSTEM', USER, v_additional_info);
            COMMIT;
            
            DBMS_OUTPUT.PUT_LINE('==============================================');
            DBMS_OUTPUT.PUT_LINE('DATA TYPE ERROR: Invalid Value');
            DBMS_OUTPUT.PUT_LINE('The data provided cannot be processed correctly.');
            DBMS_OUTPUT.PUT_LINE('Please ensure all numeric values are valid numbers.');
            DBMS_OUTPUT.PUT_LINE('==============================================');
            p_new_price := NULL;
        
        
        WHEN OTHERS THEN
            ROLLBACK;
            v_error_msg := 'Unexpected error: ' || SQLERRM;
            v_additional_info := 'Item ID: ' || p_item_id || ', Inflation rate: ' || p_inflation_rate || 
                               ', Error Code: ' || SQLCODE;
            
            INSERT INTO ERROR_LOG (procedure_name, error_code, error_message, error_type, user_name, additional_info)
            VALUES ('adjust_menu_price', SQLCODE, v_error_msg, 'SYSTEM', USER, v_additional_info);
            COMMIT;
            
            DBMS_OUTPUT.PUT_LINE('==============================================');
            DBMS_OUTPUT.PUT_LINE('UNEXPECTED ERROR: System Failure');
            DBMS_OUTPUT.PUT_LINE('An unexpected error occurred while processing your request.');
            DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
            DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
            DBMS_OUTPUT.PUT_LINE('Please contact technical support.');
            DBMS_OUTPUT.PUT_LINE('==============================================');
            p_new_price := NULL;
            
    END adjust_menu_price;

    
    
    
    PROCEDURE adjust_hourly_rate (
        p_role              IN VARCHAR2,
        p_inflation_rate    IN NUMBER,
        p_employees_updated OUT NUMBER,
        p_total_increase    OUT NUMBER
    ) AS
        v_old_rate NUMBER(6,2);
        v_new_rate NUMBER(6,2);
        v_increase NUMBER(6,2);
    BEGIN
        p_employees_updated := 0;
        p_total_increase := 0;
        
        IF p_role IS NULL THEN
            FOR emp_rec IN (SELECT employee_id, first_name, last_name, role, hourly_rate 
                            FROM EMPLOYEES 
                            WHERE status = 'Active') LOOP
                
                v_old_rate := emp_rec.hourly_rate;
                v_new_rate := v_old_rate * (1 + p_inflation_rate / 100);
                v_new_rate := ROUND(v_new_rate, 2);
                v_increase := v_new_rate - v_old_rate;
                
                UPDATE EMPLOYEES
                SET hourly_rate = v_new_rate
                WHERE employee_id = emp_rec.employee_id;
                
                p_employees_updated := p_employees_updated + 1;
                p_total_increase := p_total_increase + v_increase;
                
                DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                                   ' (' || emp_rec.role || '): $' || v_old_rate || ' → $' || v_new_rate);
            END LOOP;
            
        ELSE
            FOR emp_rec IN (SELECT employee_id, first_name, last_name, role, hourly_rate 
                            FROM EMPLOYEES 
                            WHERE role = p_role AND status = 'Active') LOOP
                
                v_old_rate := emp_rec.hourly_rate;
                v_new_rate := v_old_rate * (1 + p_inflation_rate / 100);
                v_new_rate := ROUND(v_new_rate, 2);
                v_increase := v_new_rate - v_old_rate;
                
                UPDATE EMPLOYEES
                SET hourly_rate = v_new_rate
                WHERE employee_id = emp_rec.employee_id;
                
                p_employees_updated := p_employees_updated + 1;
                p_total_increase := p_total_increase + v_increase;
                
                DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                                   ': $' || v_old_rate || ' → $' || v_new_rate);
            END LOOP;
        END IF;
        
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('
        DBMS_OUTPUT.PUT_LINE('Total employees updated: ' || p_employees_updated);
        DBMS_OUTPUT.PUT_LINE('Total hourly rate increase: $' || ROUND(p_total_increase, 2));
        DBMS_OUTPUT.PUT_LINE('Inflation rate applied: ' || p_inflation_rate || '%');
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Error adjusting hourly rates: ' || SQLERRM);
            p_employees_updated := 0;
            p_total_increase := 0;
            RAISE;
    END adjust_hourly_rate;

END restaurant_package;
/









DECLARE
    CURSOR menu_cursor IS
        SELECT item_id, item_name, price
        FROM MENU_ITEMS;
    
    v_item_id MENU_ITEMS.item_id%TYPE;
    v_item_name MENU_ITEMS.item_name%TYPE;
    v_price MENU_ITEMS.price%TYPE;
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== CURSOR EXERCISE 1: All Menu Items ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN menu_cursor;
    
    LOOP
        FETCH menu_cursor INTO v_item_id, v_item_name, v_price;
        EXIT WHEN menu_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_item_id || ' | Name: ' || v_item_name || ' | Price: $' || v_price);
        v_count := v_count + 1;
    END LOOP;
    
    CLOSE menu_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Total number of products processed: ' || v_count);
END;
/





ACCEPT category_input CHAR PROMPT 'Enter category name (e.g., Appetizers, Main Course, Desserts, Beverages): '

DECLARE
    CURSOR category_cursor (c_category_name VARCHAR2) IS
        SELECT mi.item_id, mi.item_name, mi.price
        FROM MENU_ITEMS mi
        JOIN MENU_CATEGORIES mc ON mi.category_id = mc.category_id
        WHERE mc.category_name = c_category_name;
    
    v_item_id MENU_ITEMS.item_id%TYPE;
    v_item_name MENU_ITEMS.item_name%TYPE;
    v_price MENU_ITEMS.price%TYPE;
    v_count NUMBER := 0;
    v_total_price NUMBER := 0;
    v_avg_price NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== CURSOR EXERCISE 2: Menu Items by Category ===');
    DBMS_OUTPUT.PUT_LINE('Category: &category_input');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN category_cursor('&category_input');
    
    LOOP
        FETCH category_cursor INTO v_item_id, v_item_name, v_price;
        EXIT WHEN category_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_item_id || ' | Name: ' || v_item_name || ' | Price: $' || v_price);
        v_count := v_count + 1;
        v_total_price := v_total_price + v_price;
    END LOOP;
    
    CLOSE category_cursor;
    
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No products found in category: &category_input');
    ELSE
        v_avg_price := v_total_price / v_count;
        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE('Total items found: ' || v_count);
        DBMS_OUTPUT.PUT_LINE('Average price for category "&category_input": $' || ROUND(v_avg_price, 2));
    END IF;
END;
/





ACCEPT update_category CHAR PROMPT 'Enter category name to update prices: '
ACCEPT price_increase NUMBER PROMPT 'Enter percentage increase (e.g., 10 for 10%): '
ACCEPT confirmation_input CHAR PROMPT 'Commit changes? (Y/N): '

DECLARE
    CURSOR price_cursor (c_category_name VARCHAR2) IS
        SELECT mi.item_id, mi.item_name, mi.price
        FROM MENU_ITEMS mi
        JOIN MENU_CATEGORIES mc ON mi.category_id = mc.category_id
        WHERE mc.category_name = c_category_name
        FOR UPDATE OF mi.price;
    
    v_item_id MENU_ITEMS.item_id%TYPE;
    v_item_name MENU_ITEMS.item_name%TYPE;
    v_old_price MENU_ITEMS.price%TYPE;
    v_new_price NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== CURSOR EXERCISE 3: Price Update ===');
    DBMS_OUTPUT.PUT_LINE('Category: &update_category');
    DBMS_OUTPUT.PUT_LINE('Percentage increase: &price_increase%');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN price_cursor('&update_category');
    
    LOOP
        FETCH price_cursor INTO v_item_id, v_item_name, v_old_price;
        EXIT WHEN price_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Item: ' || v_item_name);
        DBMS_OUTPUT.PUT_LINE('  Before: $' || v_old_price);
        
        restaurant_package.adjust_menu_price(v_item_id, &price_increase, v_new_price);
        
        DBMS_OUTPUT.PUT_LINE('  After: $' || v_new_price);
        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
    
    CLOSE price_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    
    IF UPPER('&confirmation_input') = 'Y' THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Changes committed successfully!');
    ELSE
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Changes rolled back. No updates applied.');
    END IF;
    
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error updating prices: ' || SQLERRM);
        RAISE;
END;
/






SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = 'RESTAURANT_PACKAGE'
ORDER BY object_type;


SELECT 'Restaurant Package created successfully!' AS status FROM DUAL;
SELECT '2 Procedures: adjust_menu_price, adjust_hourly_rate' AS procedures FROM DUAL;
SELECT '3 Cursor Exercises as standalone blocks' AS cursors FROM DUAL;






