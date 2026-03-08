CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(100)
);

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(100),
    region VARCHAR(100)
);

CREATE TABLE staffs (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    store_id INT REFERENCES stores(store_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20),
    city VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    brand_id INT REFERENCES brands(brand_id),
    category_id INT REFERENCES categories(category_id),
    model_year INT,
    list_price NUMERIC(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(50),
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    store_id INT REFERENCES stores(store_id),
    staff_id INT REFERENCES staffs(staff_id)
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    item_id INT,
    product_id INT REFERENCES products(product_id),
    quantity INT,
    list_price NUMERIC(10, 2),
    discount NUMERIC(4, 2),
    PRIMARY KEY(order_id, item_id)
);

CREATE TABLE stocks (
    store_id INT REFERENCES stores(store_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    PRIMARY KEY(store_id, product_id)
);
DROP TABLE customers CASCADE;
CREATE TABLE customers (
    customerid INT PRIMARY KEY,
    firstname VARCHAR(100),
    lastname VARCHAR(100),
    phone VARCHAR(30),
    email VARCHAR(150),
    street VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(100),
    zipcode VARCHAR(20)
);
DROP TABLE stores CASCADE;
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100), -- or use 'state'
    zip VARCHAR(20)
);
DROP TABLE IF EXISTS stores CASCADE;
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    phone VARCHAR(50),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20)
);
DROP TABLE IF EXISTS staffs CASCADE;
CREATE TABLE staffs (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    store_id INT REFERENCES stores(store_id),
    active INT,
    manager_id INT NULL
);
DROP TABLE IF EXISTS staffs CASCADE;
CREATE TABLE staffs (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    store_id INT REFERENCES stores(store_id),
    active INT,
    manager_id INT NULL
);

DROP TABLE IF EXISTS staffs CASCADE;
CREATE TABLE staffs (
  staff_id INT PRIMARY KEY,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  store_id INT REFERENCES stores(store_id),
  active INT,
  manager_id INT NULL
);
DROP TABLE IF EXISTS staffs CASCADE;
CREATE TABLE staffs (
  staff_id INT PRIMARY KEY,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  store_id INT REFERENCES stores(store_id),
  active INT,
  manager_id INT NULL
);

