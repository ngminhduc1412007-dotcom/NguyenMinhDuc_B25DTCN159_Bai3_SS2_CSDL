CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(19, 4) NOT NULL CHECK (total >= 0),
    customer_id INT NOT NULL,
    CONSTRAINT FK_Customer_Order 
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);