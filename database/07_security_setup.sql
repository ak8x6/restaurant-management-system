








ALTER SESSION SET "_ORACLE_SCRIPT"=true;






CREATE PROFILE restaurant_employee_profile LIMIT
    FAILED_LOGIN_ATTEMPTS 3
    PASSWORD_LIFE_TIME 60
    PASSWORD_LOCK_TIME 1
    PASSWORD_GRACE_TIME 7
    SESSIONS_PER_USER 3
    IDLE_TIME 45;


CREATE PROFILE restaurant_manager_profile LIMIT
    FAILED_LOGIN_ATTEMPTS 5
    PASSWORD_LIFE_TIME 90
    PASSWORD_LOCK_TIME 0.5
    PASSWORD_GRACE_TIME 10
    SESSIONS_PER_USER 5
    IDLE_TIME 60;


CREATE PROFILE restaurant_admin_profile LIMIT
    FAILED_LOGIN_ATTEMPTS 3
    PASSWORD_LIFE_TIME 30
    PASSWORD_LOCK_TIME 2
    SESSIONS_PER_USER 4
    IDLE_TIME 120;








CREATE ROLE restaurant_waiter_role;

GRANT CONNECT TO restaurant_waiter_role;
GRANT SELECT ON REST.CUSTOMERS TO restaurant_waiter_role;
GRANT SELECT ON REST.MENU_ITEMS TO restaurant_waiter_role;
GRANT SELECT ON REST.MENU_CATEGORIES TO restaurant_waiter_role;
GRANT SELECT, INSERT, UPDATE ON REST.ORDERS TO restaurant_waiter_role;
GRANT SELECT, INSERT, UPDATE ON REST.ORDER_ITEMS TO restaurant_waiter_role;
GRANT SELECT, UPDATE ON REST.TABLES TO restaurant_waiter_role;
GRANT SELECT ON REST.RESERVATIONS TO restaurant_waiter_role;


CREATE ROLE restaurant_host_role;

GRANT CONNECT TO restaurant_host_role;
GRANT SELECT ON REST.CUSTOMERS TO restaurant_host_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.RESERVATIONS TO restaurant_host_role;
GRANT SELECT, UPDATE ON REST.TABLES TO restaurant_host_role;


CREATE ROLE restaurant_chef_role;

GRANT CONNECT TO restaurant_chef_role;
GRANT SELECT, UPDATE ON REST.ORDERS TO restaurant_chef_role;
GRANT SELECT, UPDATE ON REST.ORDER_ITEMS TO restaurant_chef_role;
GRANT SELECT, UPDATE ON REST.MENU_ITEMS TO restaurant_chef_role;
GRANT SELECT ON REST.MENU_CATEGORIES TO restaurant_chef_role;
GRANT SELECT, UPDATE ON REST.INGREDIENTS TO restaurant_chef_role;
GRANT SELECT ON REST.RECIPE TO restaurant_chef_role;


CREATE ROLE restaurant_manager_role;

GRANT CONNECT TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.CUSTOMERS TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.LOYALTY_MEMBERSHIPS TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.RESERVATIONS TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.TABLES TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.MENU_CATEGORIES TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON REST.MENU_ITEMS TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE ON REST.ORDERS TO restaurant_manager_role;
GRANT SELECT ON REST.ORDER_ITEMS TO restaurant_manager_role;
GRANT SELECT, INSERT, UPDATE ON REST.EMPLOYEES TO restaurant_manager_role;
GRANT SELECT ON REST.SUPPLIERS TO restaurant_manager_role;
GRANT SELECT ON REST.INGREDIENTS TO restaurant_manager_role;



CREATE ROLE restaurant_limited_admin_role;

GRANT CONNECT TO restaurant_limited_admin_role;

GRANT SELECT ANY TABLE TO restaurant_limited_admin_role;

GRANT CREATE ANY INDEX TO restaurant_limited_admin_role;

GRANT ANALYZE ANY TO restaurant_limited_admin_role;

GRANT SELECT_CATALOG_ROLE TO restaurant_limited_admin_role;







CREATE USER bella_manager IDENTIFIED BY "BellaManager2025!"
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP
    QUOTA 50M ON USERS
    PROFILE restaurant_manager_profile
    ACCOUNT UNLOCK;

GRANT restaurant_manager_role TO bella_manager;
ALTER USER bella_manager DEFAULT ROLE restaurant_manager_role;


CREATE USER bella_waiter1 IDENTIFIED BY "Waiter2025!"
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP
    QUOTA 10M ON USERS
    PROFILE restaurant_employee_profile
    ACCOUNT UNLOCK;

GRANT restaurant_waiter_role TO bella_waiter1;
ALTER USER bella_waiter1 DEFAULT ROLE restaurant_waiter_role;


CREATE USER bella_host IDENTIFIED BY "Host2025!"
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP
    QUOTA 5M ON USERS
    PROFILE restaurant_employee_profile
    ACCOUNT UNLOCK;

GRANT restaurant_host_role TO bella_host;
ALTER USER bella_host DEFAULT ROLE restaurant_host_role;


CREATE USER bella_chef IDENTIFIED BY "Chef2025!"
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP
    QUOTA 10M ON USERS
    PROFILE restaurant_employee_profile
    ACCOUNT UNLOCK;

GRANT restaurant_chef_role TO bella_chef;
ALTER USER bella_chef DEFAULT ROLE restaurant_chef_role;


CREATE USER bella_dbadmin IDENTIFIED BY "DBAdmin2025!"
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP
    QUOTA 20M ON USERS
    PROFILE restaurant_admin_profile
    ACCOUNT UNLOCK;

GRANT restaurant_limited_admin_role TO bella_dbadmin;
ALTER USER bella_dbadmin DEFAULT ROLE restaurant_limited_admin_role;






SELECT profile, resource_name, limit
FROM dba_profiles
WHERE profile IN ('RESTAURANT_EMPLOYEE_PROFILE', 'RESTAURANT_MANAGER_PROFILE', 'RESTAURANT_ADMIN_PROFILE')
ORDER BY profile, resource_name;


SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee IN ('BELLA_MANAGER', 'BELLA_WAITER1', 'BELLA_HOST', 'BELLA_CHEF', 'BELLA_DBADMIN')
ORDER BY grantee;


SELECT grantee, owner, table_name, privilege
FROM dba_tab_privs
WHERE grantee LIKE 'RESTAURANT_%_ROLE'
ORDER BY grantee, table_name, privilege;





SELECT 'Restaurant security setup completed successfully!' AS status FROM DUAL;
SELECT '5 Users created: bella_manager, bella_waiter1, bella_host, bella_chef, bella_dbadmin' AS users_created FROM DUAL;
SELECT '5 Roles created with specific privileges' AS roles_created FROM DUAL;
SELECT '3 Profiles created (employee with 3 login attempts, manager, limited admin)' AS profiles_created FROM DUAL;
