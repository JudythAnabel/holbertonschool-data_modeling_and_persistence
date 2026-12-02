## 1. Order system

**Problem:** `order_lines_flat` mixed customers, orders, products and order lines. Renaming product P200 took 3 updates, customer data repeated on every line, and order-level data (date, customer) repeated for every product in the order.

**Solution (3NF):** `customers`, `orders`, `products`, `categories` and the junction table `order_items` for the many-to-many relationship between orders and products. `quantity` lives in `order_items` because it describes one product within one order.

**Where `unit_price_paid` goes:** in `order_items`, because it's a historical fact about the sale. `products.list_price` is the current catalog price and can change; changing it must not change what a customer already paid. If the price lived only in `products`, every past order total would change with it, and the price history would be lost.
## 2. Employees and departments

**Problem:** `employees_departments` had a transitive dependency: `employee_id → department_id → department_name, department_location, department_manager_email`. The department columns depended on `department_id`, not on the employee, so they repeated for every employee in the same department. Moving HR to Berlin took 2 updates, and a missed row would leave HR in two cities. Deleting Emma, the only Finance employee, would also erase the Finance department.

**Solution (3NF):** a `departments` table holds each department's facts once, and `employees` keeps only employee facts plus `department_id` as a foreign key. The relationship is now explicit, and a department change is one update.

## 3. Conference registrations

**Problem:** `conference_registrations_flat` mixed attendees, companies, sessions, speakers and registrations in every row. Dr. Smith's email was stored in 5 rows, a session couldn't exist before someone registered, and deleting Carla's only registration erased session S301.

**Entities:** attendees, companies, speakers, sessions, and `registrations` as the junction table for the many-to-many relationship between attendees and sessions. Speakers are 1-N with sessions, and companies are 1-N with attendees.

**Company decision:** `companies` is its own table because several attendees share each company, so renaming one would otherwise take several updates, and free text allows near-duplicates like "Blue Rocket" and "BlueRocket". The trade-off is one extra join. `company_id` is optional for attendees without a company. Track and room stay as columns of `sessions` because each appears in only one session and has no other attributes; they would become tables if that changed.
