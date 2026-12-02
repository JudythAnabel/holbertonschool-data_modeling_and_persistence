## 1. Order system

**Problem:** `order_lines_flat` mixed customers, orders, products and order lines. Renaming product P200 took 3 updates, customer data repeated on every line, and order-level data (date, customer) repeated for every product in the order.

**Solution (3NF):** `customers`, `orders`, `products`, `categories` and the junction table `order_items` for the many-to-many relationship between orders and products. `quantity` lives in `order_items` because it describes one product within one order.

**Where `unit_price_paid` goes:** in `order_items`, because it's a historical fact about the sale. `products.list_price` is the current catalog price and can change; changing it must not change what a customer already paid. If the price lived only in `products`, every past order total would change with it, and the price history would be lost.
## 2. Employees and departments

**Problem:** `employees_departments` had a transitive dependency: `employee_id → department_id → department_name, department_location, department_manager_email`. The department columns depended on `department_id`, not on the employee, so they repeated for every employee in the same department. Moving HR to Berlin took 2 updates, and a missed row would leave HR in two cities. Deleting Emma, the only Finance employee, would also erase the Finance department.

**Solution (3NF):** a `departments` table holds each department's facts once, and `employees` keeps only employee facts plus `department_id` as a foreign key. The relationship is now explicit, and a department change is one update.
