DROP DATABASE IF EXISTS wst_store;

CREATE DATABASE wst_store
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE wst_store;

CREATE TABLE bad_orders (
  order_id     INT,
  customer     VARCHAR(100),
  customer_tel VARCHAR(60),      
  items        TEXT,             
  supplier     VARCHAR(100),
  supplier_tel VARCHAR(40)
);

INSERT INTO bad_orders (order_id, customer, customer_tel, items, supplier, supplier_tel) VALUES
  (1, 'Maria Santos',   '0917-111-2222, 0928-333-4444', 'Coke x2, Bread x1, Load x1',   'Mang Tomas Trading',  '082-221-1000'),
  (2, 'Juan Dela Cruz', '0905-555-6666',                'Coke x1, Noodles x3',          'Mang Tomas Trading',  '082-221-1000'),
  (3, 'Maria Santos',   '0917-111-2222, 0928-333-4444', 'Bread x2, Load x2',            'Davao Bakery Supply', '082-300-5000'),
  (4, 'Ana Reyes',      '0939-777-8888',                'Coke x3, Noodles x2, Load x1', 'Mang Tomas Trading',  '082-221-1000');


CREATE TABLE customers (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE customer_phones (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  customer_id INT UNSIGNED NOT NULL,
  phone       VARCHAR(20)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_customer_phone (customer_id, phone),
  CONSTRAINT fk_phones_customer
    FOREIGN KEY (customer_id) REFERENCES customers (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE suppliers (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  tel  VARCHAR(40)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_suppliers_name (name)
) ENGINE=InnoDB;

CREATE TABLE items (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(60)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_items_name (name)
) ENGINE=InnoDB;

CREATE TABLE orders (
  id          INT UNSIGNED NOT NULL,          
  customer_id INT UNSIGNED NOT NULL,
  supplier_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT fk_orders_supplier
    FOREIGN KEY (supplier_id) REFERENCES suppliers (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
  order_id INT UNSIGNED      NOT NULL,
  item_id  INT UNSIGNED      NOT NULL,
  quantity SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (order_id, item_id),
  INDEX idx_order_items_item (item_id),
  CONSTRAINT fk_oi_order
    FOREIGN KEY (order_id) REFERENCES orders (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_oi_item
    FOREIGN KEY (item_id) REFERENCES items (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO customers (id, name) VALUES
  (1, 'Maria Santos'),
  (2, 'Juan Dela Cruz'),
  (3, 'Ana Reyes');

INSERT INTO customer_phones (customer_id, phone) VALUES
  (1, '0917-111-2222'),
  (1, '0928-333-4444'),     
  (2, '0905-555-6666'),
  (3, '0939-777-8888');

INSERT INTO suppliers (id, name, tel) VALUES
  (1, 'Mang Tomas Trading',  '082-221-1000'),
  (2, 'Davao Bakery Supply', '082-300-5000');

INSERT INTO items (id, name) VALUES
  (1, 'Coke'),
  (2, 'Bread'),
  (3, 'Load'),
  (4, 'Noodles');

INSERT INTO orders (id, customer_id, supplier_id) VALUES
  (1, 1, 1),
  (2, 2, 1),
  (3, 1, 2),
  (4, 3, 1);

INSERT INTO order_items (order_id, item_id, quantity) VALUES
  (1, 1, 2), (1, 2, 1), (1, 3, 1),     
  (2, 1, 1), (2, 4, 3),               
  (3, 2, 2), (3, 3, 2),               
  (4, 1, 3), (4, 4, 2), (4, 3, 1);     

SELECT o.id AS order_id,
       c.name AS customer,
       i.name AS item,
       oi.quantity,
       s.name AS supplier
FROM orders AS o
JOIN customers   AS c  ON c.id = o.customer_id
JOIN suppliers   AS s  ON s.id = o.supplier_id
JOIN order_items AS oi ON oi.order_id = o.id
JOIN items       AS i  ON i.id = oi.item_id
ORDER BY o.id, i.name;

SELECT i.name AS item,
       SUM(oi.quantity) AS units_sold
FROM order_items AS oi
JOIN items AS i ON i.id = oi.item_id
GROUP BY i.id, i.name
ORDER BY i.name;
