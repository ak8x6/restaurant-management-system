










DELETE FROM RECIPE;
DELETE FROM INGREDIENTS;
DELETE FROM SUPPLIERS;
DELETE FROM ORDER_ITEMS;
DELETE FROM ORDERS;
DELETE FROM EMPLOYEES;
DELETE FROM MENU_ITEMS;
DELETE FROM MENU_CATEGORIES;
DELETE FROM RESERVATIONS;
DELETE FROM TABLES;
DELETE FROM LOYALTY_MEMBERSHIPS;
DELETE FROM CUSTOMERS;

COMMIT;





INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (1, 'John', 'Smith', 'john.smith@email.com', '555-0101', TO_DATE('1985-03-15', 'YYYY-MM-DD'), 'No shellfish', TO_DATE('2024-01-10', 'YYYY-MM-DD'), 12, 'Prefers outdoor seating');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (2, 'Sarah', 'Johnson', 'sarah.j@email.com', '555-0102', TO_DATE('1990-07-22', 'YYYY-MM-DD'), 'Vegetarian', TO_DATE('2024-02-15', 'YYYY-MM-DD'), 8, 'No garlic');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (3, 'Michael', 'Brown', 'mbrown@email.com', '555-0103', TO_DATE('1982-11-30', 'YYYY-MM-DD'), 'Gluten-free', TO_DATE('2024-03-20', 'YYYY-MM-DD'), 15, 'Likes spicy food');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (4, 'Emily', 'Davis', 'emily.davis@email.com', '555-0104', TO_DATE('1995-05-12', 'YYYY-MM-DD'), 'Lactose intolerant', TO_DATE('2024-04-05', 'YYYY-MM-DD'), 5, 'Prefers quiet tables');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (5, 'David', 'Wilson', 'dwilson@email.com', '555-0105', TO_DATE('1988-09-18', 'YYYY-MM-DD'), 'Vegan', TO_DATE('2024-05-10', 'YYYY-MM-DD'), 20, 'Regular customer, loves desserts');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (6, 'Jennifer', 'Martinez', 'jennifer.m@email.com', '555-0106', TO_DATE('1992-02-28', 'YYYY-MM-DD'), 'Nut allergy', TO_DATE('2024-06-12', 'YYYY-MM-DD'), 7, 'Likes window seats');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (7, 'Robert', 'Lee', 'robert.lee@email.com', '555-0107', TO_DATE('1978-12-05', 'YYYY-MM-DD'), 'Pescatarian', TO_DATE('2024-07-18', 'YYYY-MM-DD'), 18, 'Prefers seafood dishes');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (8, 'Lisa', 'Anderson', 'lisa.anderson@email.com', '555-0108', TO_DATE('1987-08-14', 'YYYY-MM-DD'), 'Diabetic', TO_DATE('2024-08-22', 'YYYY-MM-DD'), 10, 'Low sugar options');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (9, 'Christopher', 'Taylor', 'chris.taylor@email.com', '555-0109', TO_DATE('1993-04-20', 'YYYY-MM-DD'), 'Kosher', TO_DATE('2024-09-05', 'YYYY-MM-DD'), 6, 'Kosher meals only');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (10, 'Amanda', 'Garcia', 'amanda.garcia@email.com', '555-0110', TO_DATE('1991-06-30', 'YYYY-MM-DD'), 'Halal', TO_DATE('2024-10-01', 'YYYY-MM-DD'), 9, 'Halal certified food');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (11, 'Daniel', 'Rodriguez', 'daniel.r@email.com', '555-0111', TO_DATE('1984-10-10', 'YYYY-MM-DD'), 'Low sodium', TO_DATE('2024-11-15', 'YYYY-MM-DD'), 14, 'Heart healthy options');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (12, 'Michelle', 'Thomas', 'michelle.t@email.com', '555-0112', TO_DATE('1989-01-25', 'YYYY-MM-DD'), 'Paleo diet', TO_DATE('2024-12-03', 'YYYY-MM-DD'), 11, 'Grain-free meals');

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone, date_of_birth, dietary_restrictions, registration_date, total_visits, preferences)
VALUES (13, 'Kevin', 'White', 'kevin.white@email.com', '555-0113', TO_DATE('1986-05-08', 'YYYY-MM-DD'), 'Keto diet', TO_DATE('2025-01-20', 'YYYY-MM-DD'), 4, 'Low carb options');





INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (1, 1, 'Gold', 450, TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2025-01-15', 'YYYY-MM-DD'), 1200, 750, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (2, 2, 'Silver', 280, TO_DATE('2024-02-20', 'YYYY-MM-DD'), TO_DATE('2025-02-20', 'YYYY-MM-DD'), 800, 520, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (3, 3, 'Platinum', 750, TO_DATE('2024-03-25', 'YYYY-MM-DD'), TO_DATE('2025-03-25', 'YYYY-MM-DD'), 1500, 750, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (4, 4, 'Bronze', 120, TO_DATE('2024-04-10', 'YYYY-MM-DD'), TO_DATE('2025-04-10', 'YYYY-MM-DD'), 250, 130, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (5, 5, 'Platinum', 890, TO_DATE('2024-05-15', 'YYYY-MM-DD'), TO_DATE('2025-05-15', 'YYYY-MM-DD'), 2000, 1110, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (6, 6, 'Silver', 340, TO_DATE('2024-06-18', 'YYYY-MM-DD'), TO_DATE('2025-06-18', 'YYYY-MM-DD'), 700, 360, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (7, 7, 'Gold', 620, TO_DATE('2024-07-22', 'YYYY-MM-DD'), TO_DATE('2025-07-22', 'YYYY-MM-DD'), 1800, 1180, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (8, 8, 'Bronze', 180, TO_DATE('2024-08-28', 'YYYY-MM-DD'), TO_DATE('2025-08-28', 'YYYY-MM-DD'), 500, 320, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (9, 9, 'Silver', 210, TO_DATE('2024-09-10', 'YYYY-MM-DD'), TO_DATE('2025-09-10', 'YYYY-MM-DD'), 600, 390, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (10, 10, 'Gold', 510, TO_DATE('2024-10-05', 'YYYY-MM-DD'), TO_DATE('2025-10-05', 'YYYY-MM-DD'), 900, 390, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (11, 11, 'Platinum', 980, TO_DATE('2024-11-20', 'YYYY-MM-DD'), TO_DATE('2025-11-20', 'YYYY-MM-DD'), 1400, 420, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (12, 12, 'Gold', 550, TO_DATE('2024-12-08', 'YYYY-MM-DD'), TO_DATE('2025-12-08', 'YYYY-MM-DD'), 1100, 550, 'Active');

INSERT INTO LOYALTY_MEMBERSHIPS (membership_id, customer_id, membership_tier, points_balance, join_date, expiry_date, total_points_earned, total_points_redeemed, status)
VALUES (13, 13, 'Bronze', 90, TO_DATE('2025-01-25', 'YYYY-MM-DD'), TO_DATE('2026-01-25', 'YYYY-MM-DD'), 200, 110, 'Active');





INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (1, 101, 4, 'Window', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (2, 102, 2, 'Main Dining', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (3, 201, 6, 'Patio', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (4, 202, 8, 'Private Room', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (5, 301, 4, 'Bar Area', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (6, 103, 4, 'Window', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (7, 104, 6, 'Main Dining', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (8, 203, 4, 'Patio', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (9, 204, 10, 'Private Room', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (10, 302, 2, 'Bar Area', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (11, 105, 8, 'Main Dining', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (12, 205, 12, 'Private Room', 'Available', 'Y');

INSERT INTO TABLES (table_id, table_number, capacity, location, status, is_active)
VALUES (13, 106, 6, 'Window', 'Available', 'Y');





INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (1, 1, 1, TO_DATE('2025-10-05', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-05 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 4, 'Confirmed', 'Anniversary celebration', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (2, 2, 2, TO_DATE('2025-10-06', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-06 18:30:00', 'YYYY-MM-DD HH24:MI:SS'), 2, 'Confirmed', 'Vegetarian menu preferred', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (3, 3, 3, TO_DATE('2025-10-07', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-07 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 6, 'Confirmed', 'Outdoor seating requested', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (4, 4, 4, TO_DATE('2025-10-08', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-08 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), 8, 'Confirmed', 'Birthday party, need cake', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (5, 5, 5, TO_DATE('2025-10-09', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-09 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3, 'Confirmed', 'Table by the bar, please', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (6, 6, 6, TO_DATE('2025-10-10', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-10 17:30:00', 'YYYY-MM-DD HH24:MI:SS'), 4, 'Confirmed', 'Window seat preferred', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (7, 7, 7, TO_DATE('2025-10-11', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-11 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 6, 'Confirmed', 'Seafood recommendations please', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (8, 8, 8, TO_DATE('2025-10-12', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-12 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 4, 'Confirmed', 'Patio seating if weather permits', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (9, 9, 9, TO_DATE('2025-10-13', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-13 20:30:00', 'YYYY-MM-DD HH24:MI:SS'), 10, 'Confirmed', 'Business dinner, private room', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (10, 10, 10, TO_DATE('2025-10-14', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-14 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2, 'Confirmed', 'Bar area seating', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (11, 11, 11, TO_DATE('2025-10-15', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-15 19:30:00', 'YYYY-MM-DD HH24:MI:SS'), 8, 'Confirmed', 'Family gathering', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (12, 12, 12, TO_DATE('2025-10-16', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-16 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 12, 'Confirmed', 'Large group, private room needed', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO RESERVATIONS (reservation_id, customer_id, table_id, reservation_date, reservation_time, party_size, status, special_requests, created_at, confirmed_at)
VALUES (13, 13, 13, TO_DATE('2025-10-17', 'YYYY-MM-DD'), TO_TIMESTAMP('2025-10-17 18:30:00', 'YYYY-MM-DD HH24:MI:SS'), 6, 'Confirmed', 'Window view requested', SYSTIMESTAMP, SYSTIMESTAMP);





INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (1, 'Appetizers', 'Start your meal with our delicious starters', 1, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (2, 'Main Course', 'Our signature entrees and main dishes', 2, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (3, 'Desserts', 'Sweet endings to your perfect meal', 3, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (4, 'Beverages', 'Refreshing drinks and specialty beverages', 4, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (5, 'Salads', 'Fresh garden salads and healthy options', 5, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (6, 'Soups', 'Warm and comforting soup selections', 6, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (7, 'Pasta', 'Authentic Italian pasta dishes', 7, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (8, 'Seafood', 'Fresh catches from the ocean', 8, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (9, 'Steaks', 'Premium cuts grilled to perfection', 9, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (10, 'Vegetarian', 'Plant-based delicious options', 10, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (11, 'Kids Menu', 'Special meals for our young guests', 11, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (12, 'Sides', 'Perfect accompaniments to your meal', 12, 'Y');

INSERT INTO MENU_CATEGORIES (category_id, category_name, description, display_order, is_active)
VALUES (13, 'Cocktails', 'Handcrafted signature cocktails', 13, 'Y');





INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (1, 1, 'Bruschetta', 'Grilled bread with tomatoes, basil, and garlic', 8.99, 3.50, 10, 180, 'Vegetarian', 'Y', 85.5, '/images/bruschetta.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (2, 2, 'Grilled Salmon', 'Fresh Atlantic salmon with lemon butter sauce', 24.99, 12.00, 25, 450, 'Gluten-Free', 'Y', 92.0, '/images/salmon.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (3, 3, 'Tiramisu', 'Classic Italian dessert with espresso and mascarpone', 9.99, 4.00, 5, 320, 'Vegetarian', 'Y', 88.5, '/images/tiramisu.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (4, 4, 'Fresh Lemonade', 'Freshly squeezed lemon juice with mint', 4.99, 1.50, 3, 120, 'Vegan, Gluten-Free', 'Y', 78.0, '/images/lemonade.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (5, 5, 'Caesar Salad', 'Romaine lettuce, parmesan, croutons, Caesar dressing', 12.99, 5.00, 8, 280, 'Vegetarian', 'Y', 82.0, '/images/caesar.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (6, 6, 'French Onion Soup', 'Caramelized onions in beef broth with melted cheese', 7.99, 3.00, 15, 250, 'None', 'Y', 79.0, '/images/onion_soup.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (7, 7, 'Fettuccine Alfredo', 'Creamy parmesan sauce with fresh fettuccine', 16.99, 6.50, 18, 680, 'Vegetarian', 'Y', 87.0, '/images/alfredo.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (8, 8, 'Lobster Tail', 'Butter-poached Maine lobster tail', 38.99, 20.00, 30, 320, 'Gluten-Free', 'Y', 95.0, '/images/lobster.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (9, 9, 'Ribeye Steak', '16oz prime ribeye with herb butter', 42.99, 22.00, 28, 850, 'Gluten-Free', 'Y', 94.5, '/images/ribeye.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (10, 10, 'Eggplant Parmesan', 'Breaded eggplant with marinara and mozzarella', 18.99, 7.00, 22, 520, 'Vegetarian', 'Y', 83.0, '/images/eggplant.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (11, 11, 'Chicken Tenders', 'Crispy chicken strips with honey mustard', 9.99, 4.50, 12, 380, 'None', 'Y', 76.0, '/images/tenders.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (12, 12, 'Garlic Mashed Potatoes', 'Creamy mashed potatoes with roasted garlic', 6.99, 2.50, 10, 220, 'Vegetarian, Gluten-Free', 'Y', 81.0, '/images/mashed.jpg');

INSERT INTO MENU_ITEMS (item_id, category_id, item_name, description, price, cost, preparation_time, calories, dietary_labels, is_available, popularity_score, image_url)
VALUES (13, 13, 'Bella Vista Martini', 'House specialty vodka martini with olive', 12.99, 4.00, 5, 180, 'Vegan, Gluten-Free', 'Y', 89.0, '/images/martini.jpg');





INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (1, 'Robert', 'Martinez', 'robert.m@bellavista.com', '555-0201', 'Manager', TO_DATE('2022-01-15', 'YYYY-MM-DD'), 28.50, 'Active', '123 Main St, City', 'Maria Martinez 555-0299', 'manager123');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (2, 'Lisa', 'Anderson', 'lisa.a@bellavista.com', '555-0202', 'Chef', TO_DATE('2022-03-20', 'YYYY-MM-DD'), 25.00, 'Active', '456 Oak Ave, City', 'Tom Anderson 555-0298', 'chef123');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (3, 'James', 'Taylor', 'james.t@bellavista.com', '555-0203', 'Waiter', TO_DATE('2023-05-10', 'YYYY-MM-DD'), 15.50, 'Active', '789 Pine Rd, City', 'Sarah Taylor 555-0297', 'waiter123');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (4, 'Amanda', 'White', 'amanda.w@bellavista.com', '555-0204', 'Host', TO_DATE('2023-08-01', 'YYYY-MM-DD'), 14.00, 'Active', '321 Elm St, City', 'Peter White 555-0296', 'host123');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (5, 'Carlos', 'Garcia', 'carlos.g@bellavista.com', '555-0205', 'Bartender', TO_DATE('2023-09-15', 'YYYY-MM-DD'), 16.50, 'Active', '654 Maple Dr, City', 'Ana Garcia 555-0295', 'bartender123');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (6, 'Patricia', 'Moore', 'patricia.m@bellavista.com', '555-0206', 'Waiter', TO_DATE('2023-10-20', 'YYYY-MM-DD'), 15.00, 'Active', '987 Cedar Ln, City', 'John Moore 555-0294', 'waiter456');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (7, 'Thomas', 'Jackson', 'thomas.j@bellavista.com', '555-0207', 'Chef', TO_DATE('2022-06-12', 'YYYY-MM-DD'), 24.50, 'Active', '234 Birch St, City', 'Emma Jackson 555-0293', 'chef456');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (8, 'Nancy', 'Harris', 'nancy.h@bellavista.com', '555-0208', 'Host', TO_DATE('2024-01-05', 'YYYY-MM-DD'), 14.50, 'Active', '567 Willow Ave, City', 'Mark Harris 555-0292', 'host456');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (9, 'Steven', 'Clark', 'steven.c@bellavista.com', '555-0209', 'Waiter', TO_DATE('2024-02-14', 'YYYY-MM-DD'), 15.75, 'Active', '890 Spruce Dr, City', 'Linda Clark 555-0291', 'waiter789');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (10, 'Karen', 'Lewis', 'karen.l@bellavista.com', '555-0210', 'Bartender', TO_DATE('2023-11-30', 'YYYY-MM-DD'), 17.00, 'Active', '345 Ash Rd, City', 'David Lewis 555-0290', 'bartender456');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (11, 'Brian', 'Walker', 'brian.w@bellavista.com', '555-0211', 'Kitchen Staff', TO_DATE('2024-03-10', 'YYYY-MM-DD'), 18.00, 'Active', '678 Poplar St, City', 'Susan Walker 555-0289', 'kitchen123');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (12, 'Betty', 'Hall', 'betty.h@bellavista.com', '555-0212', 'Waiter', TO_DATE('2024-04-22', 'YYYY-MM-DD'), 15.25, 'Active', '901 Hickory Ln, City', 'George Hall 555-0288', 'waiter012');

INSERT INTO EMPLOYEES (employee_id, first_name, last_name, email, phone, role, hire_date, hourly_rate, status, address, emergency_contact, password)
VALUES (13, 'Donald', 'Allen', 'donald.a@bellavista.com', '555-0213', 'Kitchen Staff', TO_DATE('2024-05-18', 'YYYY-MM-DD'), 17.50, 'Active', '123 Magnolia Ave, City', 'Carol Allen 555-0287', 'kitchen456');





INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (1, 1, 1, 3, TO_DATE('2025-10-02', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Completed', 45.97, 3.68, 0, 49.65, 'Credit Card', 'Paid', 'Extra napkins please', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (2, 2, 2, 3, TO_DATE('2025-10-02', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Completed', 21.98, 1.76, 5.00, 18.74, 'Cash', 'Paid', 'No garlic', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (3, 3, 3, 3, TO_DATE('2025-10-02', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Served', 74.95, 6.00, 0, 80.95, 'Credit Card', 'Paid', 'Extra bread basket', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (4, 4, 4, 3, TO_DATE('2025-10-02', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Preparing', 38.96, 3.12, 0, 42.08, 'Debit Card', 'Pending', 'Birthday celebration', SYSTIMESTAMP - INTERVAL '10' MINUTE);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (5, 5, 5, 3, TO_DATE('2025-10-02', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Pending', 29.97, 2.40, 0, 32.37, 'Mobile Pay', 'Pending', 'Vegan options only', SYSTIMESTAMP - INTERVAL '5' MINUTE);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (6, 6, 6, 6, TO_DATE('2025-10-03', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Completed', 33.98, 2.72, 0, 36.70, 'Credit Card', 'Paid', 'Well done steak', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (7, 7, 7, 6, TO_DATE('2025-10-03', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Completed', 63.97, 5.12, 10.00, 59.09, 'Cash', 'Paid', 'Seafood lover', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (8, 8, 8, 9, TO_DATE('2025-10-03', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Served', 27.98, 2.24, 0, 30.22, 'Debit Card', 'Paid', 'Low sugar dessert', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (9, 9, 9, 9, TO_DATE('2025-10-03', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Preparing', 56.95, 4.56, 0, 61.51, 'Credit Card', 'Pending', 'Kosher meal', SYSTIMESTAMP - INTERVAL '15' MINUTE);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (10, 10, 10, 12, TO_DATE('2025-10-03', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Pending', 41.98, 3.36, 0, 45.34, 'Mobile Pay', 'Pending', 'Halal certified', SYSTIMESTAMP - INTERVAL '8' MINUTE);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (11, 11, 11, 12, TO_DATE('2025-10-04', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Completed', 85.96, 6.88, 0, 92.84, 'Credit Card', 'Paid', 'Low sodium options', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (12, 12, 12, 3, TO_DATE('2025-10-04', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Completed', 52.97, 4.24, 5.00, 52.21, 'Cash', 'Paid', 'Paleo diet', SYSTIMESTAMP);

INSERT INTO ORDERS (order_id, customer_id, table_id, employee_id, order_date, order_time, status, subtotal, tax_amount, discount_amount, total_amount, payment_method, payment_status, special_instructions, completed_at)
VALUES (13, 13, 13, 6, TO_DATE('2025-10-04', 'YYYY-MM-DD'), SYSTIMESTAMP, 'Served', 68.97, 5.52, 0, 74.49, 'Debit Card', 'Paid', 'Keto friendly', SYSTIMESTAMP);





INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (1, 1, 1, 1, 8.99, 8.99, 'Extra virgin olive oil', 'Served');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (2, 1, 2, 1, 24.99, 24.99, 'Well done', 'Served');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (3, 2, 5, 1, 12.99, 12.99, 'No croutons', 'Served');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (4, 3, 2, 2, 24.99, 49.98, 'Medium rare', 'Ready');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (5, 4, 3, 2, 9.99, 19.98, 'Extra whipped cream', 'Ordered');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (6, 5, 10, 1, 18.99, 18.99, 'No cheese', 'Ordered');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (7, 6, 7, 1, 16.99, 16.99, 'Extra parmesan', 'Served');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (8, 7, 8, 1, 38.99, 38.99, 'Butter on side', 'Served');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (9, 8, 6, 2, 7.99, 15.98, 'Extra cheese', 'Ready');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (10, 9, 9, 1, 42.99, 42.99, 'Medium', 'Preparing');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (11, 10, 11, 2, 9.99, 19.98, 'No sauce', 'Ordered');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (12, 11, 9, 2, 42.99, 85.98, 'Rare', 'Served');

INSERT INTO ORDER_ITEMS (order_item_id, order_id, item_id, quantity, unit_price, subtotal, special_instructions, status)
VALUES (13, 12, 7, 2, 16.99, 33.98, 'Light sauce', 'Served');





INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (1, 'Fresh Foods Inc', 'Tom Harris', 'tom@freshfoods.com', '555-0301', '100 Supply St, City', 'Net 30', 4.5, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (2, 'Ocean Catch Seafood', 'Mary Johnson', 'mary@oceancatch.com', '555-0302', '200 Harbor Rd, City', 'Net 30', 4.8, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (3, 'Farm Fresh Produce', 'Steve Brown', 'steve@farmfresh.com', '555-0303', '300 Farm Ln, City', 'Net 60', 4.2, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (4, 'Dairy Delight Co', 'Linda White', 'linda@dairydelight.com', '555-0304', '400 Milk Way, City', 'COD', 4.0, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (5, 'Spice World Ltd', 'Carlos Rodriguez', 'carlos@spiceworld.com', '555-0305', '500 Flavor Ave, City', 'Net 30', 4.6, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (6, 'Prime Meats Supply', 'Robert King', 'robert@primemeats.com', '555-0306', '600 Butcher Blvd, City', 'Net 30', 4.7, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (7, 'Organic Greens Co', 'Jennifer Lee', 'jennifer@organicgreens.com', '555-0307', '700 Garden Way, City', 'Net 60', 4.4, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (8, 'Beverage Distributors', 'Michael Scott', 'michael@bevdist.com', '555-0308', '800 Drink Dr, City', 'Net 30', 4.3, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (9, 'Artisan Bakery Supply', 'Sarah Miller', 'sarah@artisanbakery.com', '555-0309', '900 Bread St, City', 'COD', 4.9, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (10, 'Gourmet Oils & Vinegars', 'David Chen', 'david@gourmetoils.com', '555-0310', '1000 Olive Ln, City', 'Net 30', 4.6, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (11, 'Frozen Foods Warehouse', 'Patricia Davis', 'patricia@frozenfoods.com', '555-0311', '1100 Cold St, City', 'Net 60', 4.1, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (12, 'Wine & Spirits Co', 'James Wilson', 'james@winespirits.com', '555-0312', '1200 Cellar Ave, City', 'Prepaid', 4.8, 'Active');

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_person, email, phone, address, payment_terms, rating, status)
VALUES (13, 'Dessert Ingredients Ltd', 'Lisa Martinez', 'lisa@dessertingredients.com', '555-0313', '1300 Sweet Rd, City', 'Net 30', 4.5, 'Active');





INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (1, 2, 'Fresh Salmon Fillet', 'Meat', 'lbs', 50.00, 20.00, 15.50, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-08', 'YYYY-MM-DD'), 'Walk-in Freezer');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (2, 3, 'Romaine Lettuce', 'Vegetable', 'pieces', 30.00, 15.00, 2.50, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-07', 'YYYY-MM-DD'), 'Walk-in Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (3, 4, 'Parmesan Cheese', 'Dairy', 'lbs', 15.00, 10.00, 8.00, TO_DATE('2025-09-28', 'YYYY-MM-DD'), TO_DATE('2025-11-15', 'YYYY-MM-DD'), 'Cheese Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (4, 3, 'Fresh Tomatoes', 'Vegetable', 'lbs', 40.00, 25.00, 3.00, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-06', 'YYYY-MM-DD'), 'Walk-in Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (5, 5, 'Fresh Basil', 'Spice', 'pieces', 20.00, 10.00, 1.50, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-05', 'YYYY-MM-DD'), 'Herb Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (6, 6, 'Ribeye Steak', 'Meat', 'lbs', 60.00, 25.00, 18.00, TO_DATE('2025-10-02', 'YYYY-MM-DD'), TO_DATE('2025-10-10', 'YYYY-MM-DD'), 'Walk-in Freezer');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (7, 2, 'Lobster Tail', 'Meat', 'pieces', 25.00, 10.00, 22.00, TO_DATE('2025-10-02', 'YYYY-MM-DD'), TO_DATE('2025-10-09', 'YYYY-MM-DD'), 'Seafood Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (8, 7, 'Eggplant', 'Vegetable', 'pieces', 35.00, 15.00, 2.00, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-08', 'YYYY-MM-DD'), 'Walk-in Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (9, 9, 'Fettuccine Pasta', 'Grain', 'lbs', 45.00, 20.00, 3.50, TO_DATE('2025-09-25', 'YYYY-MM-DD'), TO_DATE('2026-03-01', 'YYYY-MM-DD'), 'Dry Storage');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (10, 4, 'Heavy Cream', 'Dairy', 'gallons', 12.00, 8.00, 6.50, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-15', 'YYYY-MM-DD'), 'Dairy Cooler');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (11, 3, 'Yellow Onions', 'Vegetable', 'lbs', 55.00, 30.00, 1.80, TO_DATE('2025-09-30', 'YYYY-MM-DD'), TO_DATE('2025-11-01', 'YYYY-MM-DD'), 'Dry Storage');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (12, 6, 'Chicken Breast', 'Meat', 'lbs', 70.00, 30.00, 5.50, TO_DATE('2025-10-02', 'YYYY-MM-DD'), TO_DATE('2025-10-12', 'YYYY-MM-DD'), 'Walk-in Freezer');

INSERT INTO INGREDIENTS (ingredient_id, supplier_id, ingredient_name, category, unit_of_measure, quantity_in_stock, reorder_level, unit_cost, last_ordered_date, expiry_date, storage_location)
VALUES (13, 13, 'Mascarpone Cheese', 'Dairy', 'lbs', 18.00, 10.00, 9.50, TO_DATE('2025-10-01', 'YYYY-MM-DD'), TO_DATE('2025-10-20', 'YYYY-MM-DD'), 'Cheese Cooler');





INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (1, 1, 4, 0.25, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (2, 1, 5, 0.05, 'pieces');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (3, 2, 1, 0.50, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (4, 5, 2, 1.00, 'pieces');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (5, 5, 3, 0.10, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (6, 6, 11, 0.50, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (7, 7, 9, 0.40, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (8, 7, 10, 0.25, 'gallons');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (9, 8, 7, 1.00, 'pieces');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (10, 9, 6, 1.00, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (11, 10, 8, 2.00, 'pieces');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (12, 11, 12, 0.50, 'lbs');

INSERT INTO RECIPE (recipe_id, item_id, ingredient_id, quantity_required, unit)
VALUES (13, 3, 13, 0.30, 'lbs');





COMMIT;





SELECT 'Sample data inserted successfully!' AS STATUS FROM DUAL;
SELECT 'Total records inserted: 156 rows across 12 tables (13 rows each)' AS INFO FROM DUAL;
