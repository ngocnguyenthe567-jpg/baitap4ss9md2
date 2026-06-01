USE md2;

-- =================================================================
-- 1. QUẢN LÝ THÔNG TIN KHÁCH HÀNG (BẢNG, CHỈ MỤC & KHUNG NHÌN)
-- =================================================================

DROP TABLE IF EXISTS clients;
CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(50) NOT NULL,
    contact_email VARCHAR(100) NOT NULL,
    contact_phone VARCHAR(15) NOT NULL,
    home_address VARCHAR(255) NOT NULL
);

CREATE UNIQUE INDEX idx_unique_email ON clients (contact_email);

CREATE INDEX idx_normal_phone ON clients (contact_phone);

INSERT INTO clients (client_name, contact_email, contact_phone, home_address) VALUES
('Alice', 'alice@example.com', '1234567890', '123 Main St'),
('Bob', 'bob@example.com', '1234567891', '456 Elm St'),
('Carol', 'carol@example.com', '1234567892', '789 Oak St'),
('David', 'david@example.com', '1234567893', '135 Pine St'),
('Eva', 'eva@example.com', '1234567894', '246 Maple St'),
('Frank', 'frank@example.com', '1234567895', '369 Cedar St'),
('Grace', 'grace@example.com', '1234567896', '159 Birch St'),
('Hannah', 'hannah@example.com', '1234567897', '753 Willow St'),
('Ian', 'ian@example.com', '1234567898', '852 Ash St'),
('Jane', 'jane@example.com', '1234567899', '951 Cherry St'),
('Ken', 'ken@example.com', '1234567800', '258 Palm St'),
('Liam', 'liam@example.com', '1234567801', '369 Spruce St'),
('Mia', 'mia@example.com', '1234567802', '147 Fir St'),
('Noah', 'noah@example.com', '1234567803', '258 Larch St'),
('Olivia', 'olivia@example.com', '1234567804', '369 Redwood St'),
('Paul', 'paul@example.com', '1234567805', '654 Poplar St'),
('Quinn', 'quinn@example.com', '1234567806', '987 Magnolia St'),
('Rita', 'rita@example.com', '1234567807', '321 Willow St'),
('Sam', 'sam@example.com', '1234567808', '654 Hickory St'),
('Tina', 'tina@example.com', '1234567809', '987 Acacia St');

EXPLAIN SELECT * FROM clients WHERE contact_email = 'tina@example.com';

DROP VIEW IF EXISTS view_client_directory;
CREATE VIEW view_client_directory AS
SELECT client_id, client_name, contact_email, contact_phone 
FROM clients;

SELECT * FROM view_client_directory;


-- =================================================================
-- 2. QUẢN LÝ DANH MỤC VẬT TƯ SẢN PHẨM & THỦ TỤC TRUY VẤN
-- =================================================================

DROP TABLE IF EXISTS store_products;
CREATE TABLE store_products (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price > 0),
    available_stock INT NOT NULL CHECK (available_stock > 0)
);

INSERT INTO store_products (item_name, unit_price, available_stock) VALUES
('Product 1', 500000.00, 10),
('Product 2', 1500000.00, 5),
('Product 3', 2000000.00, 8),
('Product 4', 300000.00, 20),
('Product 5', 2500000.00, 15),
('Product 6', 800000.00, 12),
('Product 7', 1200000.00, 7),
('Product 8', 1000000.00, 3),
('Product 9', 1750000.00, 6),
('Product 10', 950000.00, 4),
('Product 11', 450000.00, 9),
('Product 12', 1100000.00, 13),
('Product 13', 500000.00, 20),
('Product 14', 999999.99, 12),
('Product 15', 3500000.00, 6),
('Product 16', 120000.00, 23),
('Product 17', 5555555.00, 8),
('Product 18', 1700000