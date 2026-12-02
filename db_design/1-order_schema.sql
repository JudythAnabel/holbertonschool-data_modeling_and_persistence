PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

CREATE TABLE categories (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE products (
    code TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    category_id INTEGER NOT NULL,
    list_price REAL NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    order_date TEXT NOT NULL,
    customer_id INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_code TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_paid REAL NOT NULL,
    PRIMARY KEY (order_id, product_code),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_code) REFERENCES products(code)
);

INSERT INTO customers (name, email)
SELECT DISTINCT customer_name, customer_email
FROM order_lines_flat;

INSERT INTO categories (name)
SELECT DISTINCT category_name
FROM order_lines_flat;

INSERT INTO products (code, name, category_id, list_price)
SELECT DISTINCT order_lines_flat.product_code, order_lines_flat.product_name,
       categories.id, order_lines_flat.unit_price_paid
FROM order_lines_flat
INNER JOIN categories ON categories.name = order_lines_flat.category_name;

INSERT INTO orders (id, order_date, customer_id)
SELECT DISTINCT order_lines_flat.order_id, order_lines_flat.order_date, customers.id
FROM order_lines_flat
INNER JOIN customers ON customers.email = order_lines_flat.customer_email;

INSERT INTO order_items (order_id, product_code, quantity, unit_price_paid)
SELECT order_id, product_code, quantity, unit_price_paid
FROM order_lines_flat;
