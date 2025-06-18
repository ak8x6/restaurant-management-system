# Restaurant Management System - Requirement Analysis
## Bella Vista Restaurant Database

### Business Overview
Bella Vista is a modern casual dining restaurant that serves lunch and dinner. The restaurant needs a comprehensive database system to manage all operational aspects including menu management, order processing, table reservations, staff scheduling, inventory control, and customer loyalty programs.

### Core Business Requirements

#### 1. **Customer Management**
- Store customer information (name, contact details, preferences)
- Track customer visit history
- Manage loyalty program memberships
- Record dietary restrictions and allergies

#### 2. **Table & Reservation Management**
- Manage restaurant tables (table number, capacity, location)
- Handle table reservations (date, time, party size)
- Track table status (available, occupied, reserved, maintenance)
- Support walk-in and reservation-based seating

#### 3. **Menu Management**
- Organize menu items by categories (appetizers, main courses, desserts, beverages)
- Store item details (name, description, price, preparation time)
- Track item availability status
- Support dietary labels (vegetarian, vegan, gluten-free, etc.)

#### 4. **Order Processing**
- Create orders linked to tables and customers
- Track order items with quantities and special instructions
- Calculate order totals including taxes and discounts
- Record order status (pending, preparing, ready, served, completed)
- Support multiple payment methods

#### 5. **Staff Management**
- Store employee information (name, role, contact, hire date)
- Track different roles (Manager, Chef, Waiter, Host, Bartender)
- Manage work schedules and shifts
- Record employee performance metrics

#### 6. **Inventory Management**
- Track ingredients and supplies
- Monitor stock levels and reorder points
- Record supplier information
- Track ingredient usage in menu items

#### 7. **Supplier Management**
- Maintain supplier contact information
- Track supplier product catalogs
- Record purchase orders and deliveries
- Monitor supplier performance

#### 8. **Payment Processing**
- Record payment transactions
- Support multiple payment methods (Cash, Credit Card, Debit Card, Mobile Pay)
- Apply discounts and loyalty points
- Generate receipts and invoices

#### 9. **Loyalty Program**
- Manage customer loyalty memberships
- Track points accumulation and redemption
- Offer tiered benefits (Bronze, Silver, Gold, Platinum)
- Record membership expiration dates

### Database Entities (12 Total)

1. **CUSTOMERS** - Customer information and profiles
2. **LOYALTY_MEMBERSHIPS** - Customer loyalty program details
3. **TABLES** - Restaurant table information
4. **RESERVATIONS** - Table reservation records
5. **MENU_CATEGORIES** - Menu item categorization
6. **MENU_ITEMS** - Individual menu items with details
7. **EMPLOYEES** - Staff information
8. **ORDERS** - Customer order headers
9. **ORDER_ITEMS** - Individual items within orders
10. **SUPPLIERS** - Supplier details
11. **INGREDIENTS** - Inventory items and stock levels
12. **RECIPE** - Junction table linking menu items to required ingredients (with quantities)

### Key Relationships

- **Customer → Orders** (1:N) - One customer can place multiple orders
- **Customer → Loyalty_Membership** (1:1) - One customer has one loyalty membership
- **Customer → Reservations** (1:N) - One customer can make multiple reservations
- **Table → Reservations** (1:N) - One table can have multiple reservations over time
- **Table → Orders** (1:N) - One table can have multiple orders
- **Menu_Category → Menu_Items** (1:N) - One category contains multiple menu items
- **Order → Order_Items** (1:N) - One order contains multiple order items
- **Menu_Item → Order_Items** (1:N) - One menu item can appear in multiple orders
- **Employee → Orders** (1:N) - One employee (waiter) serves multiple orders
- **Supplier → Ingredients** (1:N) - One supplier provides multiple ingredients
- **Menu_Item ↔ Ingredients** (N:M via RECIPE) - Menu items use multiple ingredients with specific quantities; ingredients used in multiple items

### Business Rules

1. A customer must provide at least name and contact information
2. Reservations must be made at least 1 hour in advance
3. Table capacity must be between 2 and 12 persons
4. Orders must be associated with a table and an employee (waiter)
5. Order items must reference valid menu items
6. Menu item prices must be positive values
7. Loyalty points are earned at 1 point per $1 spent
8. Ingredients below reorder point should trigger purchase alerts
9. Employees must have valid contact information
10. Payment amount must match order total

### Data Integrity Requirements

- **Referential Integrity**: All foreign keys must reference existing records
- **Entity Integrity**: All primary keys must be unique and not null
- **Domain Integrity**: Data must match defined data types and constraints
- **Business Logic**: Triggers and constraints to enforce business rules

### Reporting Requirements

- Daily sales reports by category and time period
- Popular menu items analysis
- Employee performance metrics (orders served, average ticket)
- Inventory status and reorder alerts
- Customer loyalty program statistics
- Table utilization rates
- Supplier performance tracking

### Security & Access Control

- Employee role-based access (Manager, Chef, Waiter privileges)
- Customer data privacy protection
- Payment information security
- Audit trails for critical operations

This requirement analysis ensures a complete, real-world restaurant management system with all necessary functional components for daily operations.
