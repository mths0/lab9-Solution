CREATE DATABASE IF NOT EXISTS amazon_database;

USE amazon_database;

CREATE TABLE categories
(
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    price       DECIMAL       NOT NULL,
    category_id INT          NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (category_id) REFERENCES categories (id)
);

CREATE TABLE merchants
(
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE merchant_stocks
(
    id          INT AUTO_INCREMENT PRIMARY KEY,
    stock       INT       DEFAULT 0,
    merchant_id INT NOT NULL,
    product_id  INT NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (merchant_id) REFERENCES merchants (id),
    FOREIGN KEY (product_id) REFERENCES products (id),
    CONSTRAINT UNIQUE (merchant_id, product_id)
);

CREATE TABLE users
(
    id         INT AUTO_INCREMENT PRIMARY KEY,
    username   VARCHAR(255) NOT NULL,
    password   CHAR(255)    NOT NULL,
    email      VARCHAR(255) NOT NULL UNIQUE,
    role       VARCHAR(10) CHECK ( role = 'customer' OR role = 'admin'),
    balance    DECIMAL    DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders
(
    id                INT AUTO_INCREMENT PRIMARY KEY,
    user_id           INT NOT NULL,
    merchant_stock_id INT NOT NULL,
    quantity          INT NOT NULL,
    created_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users (id),
    FOREIGN KEY (merchant_stock_id) REFERENCES merchant_stocks (id)
);

-- add data

INSERT INTO categories (name)
VALUES ('drinks');

INSERT INTO products (name, price, category_id)
VALUES ('cola', 2.99, 1);

INSERT INTO products (name, price, category_id)
VALUES ('nova water 300ml', 0.99, 1);

INSERT INTO merchants (name)
VALUES ('mohannad');

INSERT INTO merchant_stocks (stock, merchant_id, product_id)
VALUES (30, 1, 1);

INSERT INTO merchant_stocks (stock, merchant_id, product_id)
VALUES (100, 1, 2);

INSERT INTO users (username, password, email, role)
VALUES ('khalid', 'khal507', 'khal@gmail.com', 'Customer');

INSERT INTO orders (user_id, merchant_stock_id, quantity)
VALUES (1, 1, 20);

INSERT INTO orders (user_id, merchant_stock_id, quantity)
VALUES (1, 2, 10);

INSERT INTO orders (user_id, merchant_stock_id, quantity)
VALUES (1, 2, 10);

INSERT INTO users (username, password, email, role)
VALUES ('mohannad', 'mohannad507', 'mohannad@gmail.com', 'Customer');

INSERT INTO orders (user_id, merchant_stock_id, quantity)
VALUES (2, 1, 2);

INSERT INTO orders (user_id, merchant_stock_id, quantity)
VALUES (2, 2, 3);

INSERT INTO orders (user_id, merchant_stock_id, quantity)
VALUES (2, 1, 1);


SELECT *
FROM orders;

SELECT p.name AS 'product', o.quantity, o.created_at AS 'date'
FROM orders AS o
         INNER JOIN merchant_stocks ms ON o.merchant_stock_id = ms.id
         INNER JOIN products p ON ms.product_id = p.id
WHERE user_id = 1;



