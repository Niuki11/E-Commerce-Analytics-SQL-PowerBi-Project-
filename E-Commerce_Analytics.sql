 Create database ECom_Analytics;
 USE ECom_analytics;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    registration_date DATE,
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    date_of_birth DATE,
    gender CHAR(1),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200),
    category VARCHAR(100),
    subcategory VARCHAR(100),
    brand VARCHAR(100),
    price DECIMAL(10, 2),
    cost DECIMAL(10, 2),
    stock_quantity INT,
    supplier_id INT,
    rating DECIMAL(3, 2),
    is_active BOOLEAN DEFAULT TRUE
);

-- 3. Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME,
    order_status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled'),
    payment_method VARCHAR(50),
    shipping_address TEXT,
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(50),
    shipping_country VARCHAR(50),
    total_amount DECIMAL(10, 2),
    discount_amount DECIMAL(10, 2) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
show tables;
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10, 2),
    discount_percent DECIMAL(5, 2) DEFAULT 0,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    customer_id INT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    review_text TEXT,
    review_date DATETIME,
    is_verified_purchase BOOLEAN,
    helpful_count INT DEFAULT 0,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO customers (first_name, last_name, email, phone, registration_date, city, state, country, date_of_birth, gender) VALUES
('John', 'Smith', 'john.smith@email.com', '555-0101', '2023-01-15', 'New York', 'NY', 'USA', '1990-05-15', 'M'),
('Emma', 'Johnson', 'emma.j@email.com', '555-0102', '2023-01-20', 'Los Angeles', 'CA', 'USA', '1988-08-22', 'F'),
('Michael', 'Brown', 'michael.b@email.com', '555-0103', '2023-02-03', 'Chicago', 'IL', 'USA', '1992-03-10', 'M'),
('Sarah', 'Davis', 'sarah.d@email.com', '555-0104', '2023-02-10', 'Houston', 'TX', 'USA', '1985-11-30', 'F'),
('Robert', 'Wilson', 'robert.w@email.com', '555-0105', '2023-02-15', 'Phoenix', 'AZ', 'USA', '1979-07-25', 'M'),
('Lisa', 'Martinez', 'lisa.m@email.com', '555-0106', '2023-02-28', 'Philadelphia', 'PA', 'USA', '1995-09-18', 'F'),
('David', 'Anderson', 'david.a@email.com', '555-0107', '2023-03-05', 'San Antonio', 'TX', 'USA', '1982-12-05', 'M'),
('Jennifer', 'Taylor', 'jennifer.t@email.com', '555-0108', '2023-03-12', 'San Diego', 'CA', 'USA', '1991-04-14', 'F'),
('James', 'Thomas', 'james.t@email.com', '555-0109', '2023-03-18', 'Dallas', 'TX', 'USA', '1987-06-21', 'M'),
('Maria', 'Jackson', 'maria.j@email.com', '555-0110', '2023-03-25', 'San Jose', 'CA', 'USA', '1993-10-08', 'F'),
('Christopher', 'White', 'chris.w@email.com', '555-0111', '2023-04-02', 'Austin', 'TX', 'USA', '1984-01-12', 'M'),
('Patricia', 'Harris', 'patricia.h@email.com', '555-0112', '2023-04-08', 'Jacksonville', 'FL', 'USA', '1990-07-19', 'F'),
('Daniel', 'Martin', 'daniel.m@email.com', '555-0113', '2023-04-15', 'Fort Worth', 'TX', 'USA', '1986-09-23', 'M'),
('Linda', 'Thompson', 'linda.t@email.com', '555-0114', '2023-04-20', 'Columbus', 'OH', 'USA', '1989-11-03', 'F'),
('Paul', 'Garcia', 'paul.g@email.com', '555-0115', '2023-04-27', 'Charlotte', 'NC', 'USA', '1983-02-28', 'M'),
('Barbara', 'Martinez', 'barbara.m@email.com', '555-0116', '2023-05-03', 'San Francisco', 'CA', 'USA', '1992-08-15', 'F'),
('Mark', 'Robinson', 'mark.r@email.com', '555-0117', '2023-05-09', 'Indianapolis', 'IN', 'USA', '1987-12-07', 'M'),
('Elizabeth', 'Clark', 'elizabeth.c@email.com', '555-0118', '2023-05-16', 'Seattle', 'WA', 'USA', '1991-04-25', 'F'),
('Donald', 'Rodriguez', 'donald.r@email.com', '555-0119', '2023-05-22', 'Denver', 'CO', 'USA', '1985-06-11', 'M'),
('Susan', 'Lewis', 'susan.l@email.com', '555-0120', '2023-05-29', 'Washington', 'DC', 'USA', '1993-10-30', 'F'),
('George', 'Lee', 'george.l@email.com', '555-0121', '2023-06-05', 'Boston', 'MA', 'USA', '1988-03-17', 'M'),
('Karen', 'Walker', 'karen.w@email.com', '555-0122', '2023-06-12', 'El Paso', 'TX', 'USA', '1984-09-09', 'F'),
('Kenneth', 'Hall', 'kenneth.h@email.com', '555-0123', '2023-06-18', 'Nashville', 'TN', 'USA', '1990-01-22', 'M'),
('Nancy', 'Allen', 'nancy.a@email.com', '555-0124', '2023-06-25', 'Detroit', 'MI', 'USA', '1986-07-14', 'F'),
('Steven', 'Young', 'steven.y@email.com', '555-0125', '2023-07-02', 'Oklahoma City', 'OK', 'USA', '1982-12-01', 'M'),
('Betty', 'King', 'betty.k@email.com', '555-0126', '2023-07-09', 'Portland', 'OR', 'USA', '1994-05-28', 'F'),
('Edward', 'Wright', 'edward.w@email.com', '555-0127', '2023-07-16', 'Las Vegas', 'NV', 'USA', '1987-08-19', 'M'),
('Helen', 'Lopez', 'helen.l@email.com', '555-0128', '2023-07-23', 'Memphis', 'TN', 'USA', '1991-02-05', 'F'),
('Brian', 'Hill', 'brian.h@email.com', '555-0129', '2023-07-30', 'Louisville', 'KY', 'USA', '1985-10-12', 'M'),
('Sandra', 'Scott', 'sandra.s@email.com', '555-0130', '2023-08-06', 'Baltimore', 'MD', 'USA', '1989-04-03', 'F'),
('Ronald', 'Green', 'ronald.g@email.com', '555-0131', '2023-08-13', 'Milwaukee', 'WI', 'USA', '1983-11-26', 'M'),
('Donna', 'Adams', 'donna.a@email.com', '555-0132', '2023-08-20', 'Albuquerque', 'NM', 'USA', '1992-06-15', 'F'),
('Anthony', 'Baker', 'anthony.b@email.com', '555-0133', '2023-08-27', 'Tucson', 'AZ', 'USA', '1986-09-08', 'M'),
('Carol', 'Gonzalez', 'carol.g@email.com', '555-0134', '2023-09-03', 'Fresno', 'CA', 'USA', '1990-12-20', 'F'),
('Kevin', 'Nelson', 'kevin.n@email.com', '555-0135', '2023-09-10', 'Sacramento', 'CA', 'USA', '1984-03-31', 'M'),
('Ruth', 'Carter', 'ruth.c@email.com', '555-0136', '2023-09-17', 'Kansas City', 'MO', 'USA', '1988-07-24', 'F'),
('Jason', 'Mitchell', 'jason.m@email.com', '555-0137', '2023-09-24', 'Long Beach', 'CA', 'USA', '1993-01-17', 'M'),
('Michelle', 'Perez', 'michelle.p@email.com', '555-0138', '2023-10-01', 'Mesa', 'AZ', 'USA', '1987-05-09', 'F'),
('Jeffrey', 'Roberts', 'jeffrey.r@email.com', '555-0139', '2023-10-08', 'Atlanta', 'GA', 'USA', '1985-08-02', 'M'),
('Laura', 'Turner', 'laura.t@email.com', '555-0140', '2023-10-15', 'Virginia Beach', 'VA', 'USA', '1991-11-14', 'F'),
('Ryan', 'Phillips', 'ryan.p@email.com', '555-0141', '2023-10-22', 'Omaha', 'NE', 'USA', '1989-02-27', 'M'),
('Sarah', 'Campbell', 'sarah.c2@email.com', '555-0142', '2023-10-29', 'Miami', 'FL', 'USA', '1984-06-10', 'F'),
('Jacob', 'Parker', 'jacob.p@email.com', '555-0143', '2023-11-05', 'Oakland', 'CA', 'USA', '1992-09-23', 'M'),
('Emily', 'Evans', 'emily.e@email.com', '555-0144', '2023-11-12', 'Tulsa', 'OK', 'USA', '1986-12-05', 'F'),
('Gary', 'Edwards', 'gary.e@email.com', '555-0145', '2023-11-19', 'Minneapolis', 'MN', 'USA', '1983-04-18', 'M'),
('Amy', 'Collins', 'amy.c@email.com', '555-0146', '2023-11-26', 'Colorado Springs', 'CO', 'USA', '1990-07-31', 'F'),
('Timothy', 'Stewart', 'timothy.s@email.com', '555-0147', '2023-12-03', 'Raleigh', 'NC', 'USA', '1987-10-14', 'M'),
('Diane', 'Sanchez', 'diane.s@email.com', '555-0148', '2023-12-10', 'Honolulu', 'HI', 'USA', '1994-01-26', 'F'),
('Jose', 'Morris', 'jose.m@email.com', '555-0149', '2023-12-17', 'Arlington', 'TX', 'USA', '1985-03-09', 'M'),
('Kathleen', 'Rogers', 'kathleen.r@email.com', '555-0150', '2023-12-24', 'New Orleans', 'LA', 'USA', '1989-08-22', 'F'),
('Adam', 'Reed', 'adam.r@email.com', '555-0151', '2024-01-02', 'Tampa', 'FL', 'USA', '1982-11-04', 'M'),
('Pamela', 'Cook', 'pamela.c@email.com', '555-0152', '2024-01-09', 'Santa Ana', 'CA', 'USA', '1991-05-17', 'F'),
('Samuel', 'Morgan', 'samuel.m@email.com', '555-0153', '2024-01-16', 'Cincinnati', 'OH', 'USA', '1986-09-30', 'M'),
('Deborah', 'Bell', 'deborah.b@email.com', '555-0154', '2024-01-23', 'St. Louis', 'MO', 'USA', '1988-02-12', 'F'),
('Gregory', 'Murphy', 'gregory.m@email.com', '555-0155', '2024-01-30', 'Pittsburgh', 'PA', 'USA', '1984-07-25', 'M'),
('Shirley', 'Bailey', 'shirley.b@email.com', '555-0156', '2024-02-06', 'Anchorage', 'AK', 'USA', '1992-12-08', 'F'),
('Patrick', 'Rivera', 'patrick.r@email.com', '555-0157', '2024-02-13', 'Lexington', 'KY', 'USA', '1987-03-21', 'M'),
('Angela', 'Cooper', 'angela.c@email.com', '555-0158', '2024-02-20', 'Stockton', 'CA', 'USA', '1990-06-03', 'F'),
('Scott', 'Richardson', 'scott.r@email.com', '555-0159', '2024-02-27', 'Corpus Christi', 'TX', 'USA', '1983-10-16', 'M'),
('Anna', 'Cox', 'anna.c@email.com', '555-0160', '2024-03-05', 'Henderson', 'NV', 'USA', '1989-01-29', 'F'),
('Jesse', 'Howard', 'jesse.h@email.com', '555-0161', '2024-03-12', 'Newark', 'NJ', 'USA', '1985-04-11', 'M'),
('Brenda', 'Ward', 'brenda.w@email.com', '555-0162', '2024-03-19', 'Riverside', 'CA', 'USA', '1993-07-24', 'F'),
('Jonathan', 'Torres', 'jonathan.t@email.com', '555-0163', '2024-03-26', 'Orlando', 'FL', 'USA', '1986-11-06', 'M'),
('Dorothy', 'Peterson', 'dorothy.p@email.com', '555-0164', '2024-04-02', 'St. Paul', 'MN', 'USA', '1991-02-19', 'F'),
('Justin', 'Gray', 'justin.g@email.com', '555-0165', '2024-04-09', 'Bakersfield', 'CA', 'USA', '1984-05-02', 'M'),
('Martha', 'Ramirez', 'martha.r@email.com', '555-0166', '2024-04-16', 'Durham', 'NC', 'USA', '1988-08-15', 'F'),
('Brandon', 'James', 'brandon.j@email.com', '555-0167', '2024-04-23', 'Winston-Salem', 'NC', 'USA', '1982-12-28', 'M'),
('Christine', 'Watson', 'christine.w@email.com', '555-0168', '2024-04-30', 'Chesapeake', 'VA', 'USA', '1990-03-12', 'F'),
('Benjamin', 'Brooks', 'benjamin.b@email.com', '555-0169', '2024-05-07', 'Garland', 'TX', 'USA', '1987-06-25', 'M'),
('Marie', 'Kelly', 'marie.k@email.com', '555-0170', '2024-05-14', 'Irving', 'TX', 'USA', '1994-09-07', 'F'),
('Stephen', 'Sanders', 'stephen.s@email.com', '555-0171', '2024-05-21', 'Hialeah', 'FL', 'USA', '1985-01-20', 'M'),
('Janet', 'Price', 'janet.p@email.com', '555-0172', '2024-05-28', 'Fremont', 'CA', 'USA', '1989-04-03', 'F'),
('Aaron', 'Bennett', 'aaron.b@email.com', '555-0173', '2024-06-04', 'Scottsdale', 'AZ', 'USA', '1983-08-16', 'M'),
('Frances', 'Wood', 'frances.w@email.com', '555-0174', '2024-06-11', 'Baton Rouge', 'LA', 'USA', '1991-11-29', 'F'),
('Charles', 'Barnes', 'charles.b@email.com', '555-0175', '2024-06-18', 'Richmond', 'VA', 'USA', '1986-02-10', 'M'),
('Catherine', 'Ross', 'catherine.r@email.com', '555-0176', '2024-06-25', 'Boise', 'ID', 'USA', '1988-07-23', 'F'),
('Jeremy', 'Henderson', 'jeremy.h@email.com', '555-0177', '2024-07-02', 'Spokane', 'WA', 'USA', '1984-10-05', 'M'),
('Ann', 'Coleman', 'ann.c@email.com', '555-0178', '2024-07-09', 'Des Moines', 'IA', 'USA', '1992-01-18', 'F'),
('Christian', 'Jenkins', 'christian.j@email.com', '555-0179', '2024-07-16', 'Tacoma', 'WA', 'USA', '1987-04-01', 'M'),
('Teresa', 'Perry', 'teresa.p@email.com', '555-0180', '2024-07-23', 'San Bernardino', 'CA', 'USA', '1990-06-14', 'F'),
('Dennis', 'Powell', 'dennis.p@email.com', '555-0181', '2024-07-30', 'Modesto', 'CA', 'USA', '1983-09-27', 'M'),
('Doris', 'Long', 'doris.l@email.com', '555-0182', '2024-08-06', 'Fontana', 'CA', 'USA', '1989-12-10', 'F'),
('Douglas', 'Patterson', 'douglas.p@email.com', '555-0183', '2024-08-13', 'Santa Clarita', 'CA', 'USA', '1985-03-23', 'M'),
('Evelyn', 'Hughes', 'evelyn.h@email.com', '555-0184', '2024-08-20', 'Birmingham', 'AL', 'USA', '1993-07-06', 'F'),
('Henry', 'Flores', 'henry.f@email.com', '555-0185', '2024-08-27', 'Oxnard', 'CA', 'USA', '1986-10-19', 'M'),
('Joyce', 'Washington', 'joyce.w@email.com', '555-0186', '2024-09-03', 'Rochester', 'NY', 'USA', '1991-01-01', 'F'),
('Carl', 'Butler', 'carl.b@email.com', '555-0187', '2024-09-10', 'Moreno Valley', 'CA', 'USA', '1984-04-14', 'M'),
('Jean', 'Simmons', 'jean.s@email.com', '555-0188', '2024-09-17', 'Glendale', 'AZ', 'USA', '1988-08-27', 'F'),
('Russell', 'Foster', 'russell.f@email.com', '555-0189', '2024-09-24', 'Yonkers', 'NY', 'USA', '1982-11-09', 'M'),
('Lori', 'Gonzales', 'lori.g@email.com', '555-0190', '2024-10-01', 'Huntington Beach', 'CA', 'USA', '1990-02-22', 'F'),
('Terry', 'Bryant', 'terry.b@email.com', '555-0191', '2024-10-08', 'Aurora', 'CO', 'USA', '1987-05-07', 'M'),
('Gloria', 'Alexander', 'gloria.a@email.com', '555-0192', '2024-10-15', 'Montgomery', 'AL', 'USA', '1994-09-20', 'F'),
('Joe', 'Russell', 'joe.r@email.com', '555-0193', '2024-10-22', 'Little Rock', 'AR', 'USA', '1985-12-03', 'M'),
('Kathryn', 'Griffin', 'kathryn.g@email.com', '555-0194', '2024-10-29', 'Akron', 'OH', 'USA', '1989-03-16', 'F'),
('Ralph', 'Diaz', 'ralph.d@email.com', '555-0195', '2024-11-05', 'Shreveport', 'LA', 'USA', '1983-06-29', 'M'),
('Beverly', 'Hayes', 'beverly.h@email.com', '555-0196', '2024-11-12', 'Grand Rapids', 'MI', 'USA', '1991-10-11', 'F'),
('Lawrence', 'Myers', 'lawrence.m@email.com', '555-0197', '2024-11-19', 'Lubbock', 'TX', 'USA', '1986-01-24', 'M'),
('Mildred', 'Ford', 'mildred.f@email.com', '555-0198', '2024-11-26', 'Mobile', 'AL', 'USA', '1988-04-06', 'F'),
('Arthur', 'Hamilton', 'arthur.h@email.com', '555-0199', '2024-12-03', 'Knoxville', 'TN', 'USA', '1984-07-19', 'M'),
('Virginia', 'Graham', 'virginia.g@email.com', '555-0200', '2024-12-10', 'Worcester', 'MA', 'USA', '1992-12-01', 'F');

INSERT INTO products (product_name, category, subcategory, brand, price, cost, stock_quantity, rating) VALUES
('Laptop Pro X1', 'Electronics', 'Laptops', 'TechBrand', 1299.99, 899.99, 50, 4.5),
('Wireless Mouse', 'Electronics', 'Accessories', 'ClickMaster', 29.99, 15.50, 200, 4.3),
('Mechanical Keyboard', 'Electronics', 'Accessories', 'KeyMaster', 89.99, 45.00, 75, 4.7),
('27" Monitor 4K', 'Electronics', 'Monitors', 'ViewTech', 399.99, 250.00, 30, 4.6),
('USB-C Hub', 'Electronics', 'Accessories', 'ConnectPro', 49.99, 25.00, 150, 4.2),
('Running Shoes', 'Sports', 'Footwear', 'SportMax', 89.99, 45.00, 100, 4.4),
('Yoga Mat', 'Sports', 'Fitness', 'FlexFit', 29.99, 12.00, 200, 4.1),
('Water Bottle', 'Sports', 'Accessories', 'HydroMax', 19.99, 8.00, 300, 4.0),
('Desk Lamp', 'Home', 'Furniture', 'BrightLife', 39.99, 18.00, 80, 4.2),
('Coffee Maker', 'Home', 'Appliances', 'BrewMaster', 79.99, 40.00, 45, 4.5);

INSERT INTO orders (customer_id, order_date, order_status, payment_method, total_amount, discount_amount) VALUES
(1, '2024-01-05 10:30:00', 'delivered', 'credit_card', 1329.98, 0),
(2, '2024-01-06 14:20:00', 'delivered', 'paypal', 89.99, 0),
(3, '2024-01-07 09:15:00', 'delivered', 'debit_card', 479.98, 20),
(1, '2024-01-10 16:45:00', 'delivered', 'credit_card', 49.99, 0),
(4, '2024-01-12 11:30:00', 'shipped', 'credit_card', 89.99, 0),
(5, '2024-01-15 13:20:00', 'processing', 'paypal', 119.98, 0),
(2, '2024-01-18 10:00:00', 'pending', 'debit_card', 79.99, 0),
(6, '2024-01-20 15:30:00', 'delivered', 'credit_card', 199.98, 10),
(7, '2024-01-22 12:45:00', 'shipped', 'paypal', 29.99, 0),
(8, '2024-01-25 09:30:00', 'delivered', 'credit_card', 1329.98, 50),
(9, '2024-01-26 14:15:00', 'delivered', 'debit_card', 67.98, 0),
(10, '2024-01-28 11:20:00', 'delivered', 'credit_card', 159.99, 15),
(11, '2024-01-30 16:40:00', 'shipped', 'paypal', 45.99, 0),
(12, '2024-02-01 10:30:00', 'processing', 'credit_card', 299.99, 25),
(13, '2024-02-03 13:15:00', 'pending', 'debit_card', 89.97, 0),
(14, '2024-02-05 09:45:00', 'delivered', 'credit_card', 129.98, 0),
(15, '2024-02-07 15:20:00', 'delivered', 'paypal', 79.99, 5),
(16, '2024-02-09 12:30:00', 'shipped', 'credit_card', 349.99, 30),
(17, '2024-02-11 10:15:00', 'processing', 'debit_card', 24.99, 0),
(18, '2024-02-13 14:50:00', 'delivered', 'credit_card', 189.98, 10),
(19, '2024-02-15 11:25:00', 'delivered', 'paypal', 399.99, 40),
(20, '2024-02-17 16:10:00', 'shipped', 'credit_card', 59.97, 0),
(21, '2024-02-19 09:35:00', 'processing', 'debit_card', 219.99, 20),
(22, '2024-02-21 13:40:00', 'pending', 'credit_card', 34.99, 0),
(23, '2024-02-23 10:55:00', 'delivered', 'paypal', 479.98, 35),
(24, '2024-02-25 15:30:00', 'delivered', 'credit_card', 94.99, 0),
(25, '2024-02-27 12:05:00', 'shipped', 'debit_card', 149.98, 10),
(26, '2024-02-29 09:20:00', 'processing', 'credit_card', 69.99, 0),
(27, '2024-03-02 14:45:00', 'delivered', 'paypal', 289.99, 25),
(28, '2024-03-04 11:10:00', 'delivered', 'credit_card', 44.97, 0),
(29, '2024-03-06 16:35:00', 'shipped', 'debit_card', 179.98, 15),
(30, '2024-03-08 09:50:00', 'processing', 'credit_card', 89.99, 5),
(31, '2024-03-10 13:15:00', 'pending', 'paypal', 229.99, 20),
(32, '2024-03-12 10:30:00', 'delivered', 'credit_card', 54.99, 0),
(33, '2024-03-14 15:45:00', 'delivered', 'debit_card', 319.98, 30),
(34, '2024-03-16 12:20:00', 'shipped', 'credit_card', 79.97, 0),
(35, '2024-03-18 09:55:00', 'processing', 'paypal', 189.99, 15),
(36, '2024-03-20 14:30:00', 'delivered', 'credit_card', 129.99, 0),
(37, '2024-03-22 11:05:00', 'delivered', 'debit_card', 279.98, 25),
(38, '2024-03-24 16:40:00', 'shipped', 'credit_card', 64.99, 0),
(39, '2024-03-26 09:25:00', 'processing', 'paypal', 399.99, 40),
(40, '2024-03-28 13:50:00', 'pending', 'credit_card', 94.98, 5),
(41, '2024-03-30 10:15:00', 'delivered', 'debit_card', 159.99, 10),
(42, '2024-04-01 15:30:00', 'delivered', 'credit_card', 49.97, 0),
(43, '2024-04-03 12:45:00', 'shipped', 'paypal', 219.98, 20),
(44, '2024-04-05 09:20:00', 'processing', 'credit_card', 84.99, 0),
(45, '2024-04-07 14:35:00', 'delivered', 'debit_card', 349.99, 35),
(46, '2024-04-09 11:00:00', 'delivered', 'credit_card', 74.98, 0),
(47, '2024-04-11 16:25:00', 'shipped', 'paypal', 139.99, 10),
(48, '2024-04-13 09:40:00', 'processing', 'credit_card', 29.99, 0),
(49, '2024-04-15 13:55:00', 'pending', 'debit_card', 259.98, 25),
(50, '2024-04-17 10:20:00', 'delivered', 'credit_card', 99.99, 5),
(51, '2024-04-19 15:45:00', 'delivered', 'paypal', 179.98, 15),
(52, '2024-04-21 12:10:00', 'shipped', 'credit_card', 54.97, 0),
(53, '2024-04-23 09:35:00', 'processing', 'debit_card', 289.99, 30),
(54, '2024-04-25 14:50:00', 'delivered', 'credit_card', 119.99, 0),
(55, '2024-04-27 11:15:00', 'delivered', 'paypal', 389.98, 40),
(56, '2024-04-29 16:30:00', 'shipped', 'credit_card', 69.99, 0),
(57, '2024-05-01 09:55:00', 'processing', 'debit_card', 199.99, 15),
(58, '2024-05-03 13:20:00', 'pending', 'credit_card', 44.98, 0),
(59, '2024-05-05 10:45:00', 'delivered', 'paypal', 329.99, 35),
(60, '2024-05-07 15:10:00', 'delivered', 'credit_card', 89.97, 0),
(61, '2024-05-09 12:35:00', 'shipped', 'debit_card', 159.98, 10),
(62, '2024-05-11 09:00:00', 'processing', 'credit_card', 74.99, 5),
(63, '2024-05-13 14:25:00', 'delivered', 'paypal', 239.99, 20),
(64, '2024-05-15 11:40:00', 'delivered', 'credit_card', 59.99, 0),
(65, '2024-05-17 16:05:00', 'shipped', 'debit_card', 309.98, 30),
(66, '2024-05-19 09:30:00', 'processing', 'credit_card', 84.97, 0),
(67, '2024-05-21 13:55:00', 'pending', 'paypal', 149.99, 10),
(68, '2024-05-23 10:20:00', 'delivered', 'credit_card', 39.99, 0),
(69, '2024-05-25 15:45:00', 'delivered', 'debit_card', 269.98, 25),
(70, '2024-05-27 12:10:00', 'shipped', 'credit_card', 109.99, 5),
(71, '2024-05-29 09:35:00', 'processing', 'paypal', 189.99, 15),
(72, '2024-05-31 14:50:00', 'delivered', 'credit_card', 64.98, 0),
(73, '2024-06-02 11:15:00', 'delivered', 'debit_card', 349.99, 35),
(74, '2024-06-04 16:30:00', 'shipped', 'credit_card', 79.97, 0),
(75, '2024-06-06 09:55:00', 'processing', 'paypal', 129.99, 10),
(76, '2024-06-08 13:20:00', 'pending', 'credit_card', 49.99, 0),
(77, '2024-06-10 10:45:00', 'delivered', 'debit_card', 289.98, 30),
(78, '2024-06-12 15:10:00', 'delivered', 'credit_card', 94.99, 5),
(79, '2024-06-14 12:35:00', 'shipped', 'paypal', 179.98, 15),
(80, '2024-06-16 09:00:00', 'processing', 'credit_card', 59.97, 0),
(81, '2024-06-18 14:25:00', 'delivered', 'debit_card', 219.99, 20),
(82, '2024-06-20 11:40:00', 'delivered', 'credit_card', 74.99, 0),
(83, '2024-06-22 16:05:00', 'shipped', 'paypal', 339.98, 35),
(84, '2024-06-24 09:30:00', 'processing', 'credit_card', 104.99, 10),
(85, '2024-06-26 13:55:00', 'pending', 'debit_card', 44.97, 0),
(86, '2024-06-28 10:20:00', 'delivered', 'credit_card', 159.99, 15),
(87, '2024-06-30 15:45:00', 'delivered', 'paypal', 89.98, 0),
(88, '2024-07-02 12:10:00', 'shipped', 'credit_card', 299.99, 30),
(89, '2024-07-04 09:35:00', 'processing', 'debit_card', 69.99, 5),
(90, '2024-07-06 14:50:00', 'delivered', 'credit_card', 129.97, 0),
(91, '2024-07-08 11:15:00', 'delivered', 'paypal', 249.98, 25),
(92, '2024-07-10 16:30:00', 'shipped', 'credit_card', 54.99, 0),
(93, '2024-07-12 09:55:00', 'processing', 'debit_card', 189.99, 15),
(94, '2024-07-14 13:20:00', 'pending', 'credit_card', 84.98, 0),
(95, '2024-07-16 10:45:00', 'delivered', 'paypal', 319.99, 35),
(96, '2024-07-18 15:10:00', 'delivered', 'credit_card', 99.97, 5),
(97, '2024-07-20 12:35:00', 'shipped', 'debit_card', 139.98, 10),
(98, '2024-07-22 09:00:00', 'processing', 'credit_card', 49.99, 0),
(99, '2024-07-24 14:25:00', 'delivered', 'paypal', 279.99, 30),
(100, '2024-07-26 11:40:00', 'delivered', 'credit_card', 64.98, 0);



INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percent, total_price) VALUES
(1, 1, 1, 1299.99, 0, 1299.99),
(1, 2, 1, 29.99, 0, 29.99),
(2, 6, 1, 89.99, 0, 89.99),
(3, 4, 1, 399.99, 5, 379.99),
(3, 5, 2, 49.99, 0, 99.98),
(4, 5, 1, 49.99, 0, 49.99),
(5, 6, 1, 89.99, 0, 89.99),
(6, 7, 2, 29.99, 0, 59.98),
(6, 8, 3, 19.99, 0, 59.97),
(7, 10, 1, 79.99, 0, 79.99);

INSERT INTO reviews (product_id, customer_id, rating, review_text, review_date, is_verified_purchase, helpful_count) VALUES
(1, 1, 5, 'Excellent laptop, very fast!', '2024-01-10 15:30:00', TRUE, 12),
(2, 1, 4, 'Good mouse, comfortable grip', '2024-01-11 09:20:00', TRUE, 5),
(6, 2, 5, 'Very comfortable running shoes', '2024-01-15 14:45:00', TRUE, 8),
(4, 3, 4, 'Great monitor, colors are vibrant', '2024-01-18 11:30:00', TRUE, 3),
(5, 3, 5, 'Works perfectly with my laptop', '2024-01-18 11:35:00', TRUE, 4),
(7, 6, 4, 'Good quality mat', '2024-01-25 10:15:00', TRUE, 2),
(8, 6, 3, 'Okay bottle, keeps water cold', '2024-01-25 10:20:00', TRUE, 1);


CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATETIME,
    payment_amount DECIMAL(10, 2),
    payment_status ENUM('pending', 'completed', 'failed', 'refunded'),
    transaction_id VARCHAR(100),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payment (order_id, payment_date, payment_amount, payment_status, transaction_id) VALUES
(1, '2024-01-05 10:35:00', 1329.98, 'completed', 'TXN100001'),
(2, '2024-01-06 14:25:00', 89.99, 'completed', 'TXN100002'),
(3, '2024-01-07 09:20:00', 479.98, 'completed', 'TXN100003'),
(4, '2024-01-10 16:50:00', 49.99, 'completed', 'TXN100004'),
(5, '2024-01-12 11:35:00', 89.99, 'completed', 'TXN100005'),
(6, '2024-01-15 13:25:00', 119.98, 'pending', 'TXN100006'),
(7, '2024-01-18 10:05:00', 79.99, 'pending', 'TXN100007'),
(8, '2024-01-20 15:35:00', 199.98, 'completed', 'TXN100008'),
(9, '2024-01-22 12:50:00', 29.99, 'completed', 'TXN100009'),
(10, '2024-01-25 09:35:00', 1329.98, 'completed', 'TXN100010');

CREATE TABLE inventories (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    warehouse_location VARCHAR(100),
    quantity_on_hand INT,
    reorder_level INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO inventories (product_id, warehouse_location, quantity_on_hand, reorder_level, last_updated) VALUES
(1, 'New York Warehouse', 25, 10, '2024-02-01'),
(2, 'New York Warehouse', 100, 30, '2024-02-01'),
(3, 'Chicago Warehouse', 30, 15, '2024-02-01'),
(4, 'Los Angeles Warehouse', 12, 8, '2024-02-01'),
(5, 'New York Warehouse', 70, 25, '2024-02-01'),
(6, 'Chicago Warehouse', 40, 20, '2024-02-01'),
(7, 'Los Angeles Warehouse', 80, 30, '2024-02-01'),
(8, 'New York Warehouse', 150, 50, '2024-02-01'),
(9, 'Chicago Warehouse', 35, 15, '2024-02-01'),
(10, 'Los Angeles Warehouse', 20, 10, '2024-02-01');

SELECT*FROM customers;
SELECT*FROM PRODUCTS;
SELECT*FROM orders;
SELECT*FROM order_items;
select*from inventories;
SELECT*FROM reviews;
select*from payment;

-- Q1: What are the top 5 best-selling products by quantity?
SELECT 
    p.product_name,
    SUM(oi.quantity) as total_quantity_sold,
    COUNT(DISTINCT oi.order_id) as number_of_orders
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- Q2 What is the distribution of customers by gender, state, and age group?
SELECT 
    gender,
    state,
    COUNT(*) as customer_count,
    AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())) as avg_age
FROM customers
GROUP BY gender, state
ORDER BY state, gender;

-- Q3 Which are the top 5 best-selling products by quantity sold?
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity) as total_units_sold,
    SUM(oi.total_price) as total_revenue,
    AVG(r.rating) as avg_rating
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_units_sold DESC
LIMIT 5;

-- Q4 What is the monthly sales trend for the current year?
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') as month,
    COUNT(DISTINCT order_id) as total_orders,
    SUM(total_amount) as total_sales,
    AVG(total_amount) as avg_order_value
FROM orders
WHERE order_status != 'cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- Q5 Calculate customer lifetime value and segment customers
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.total_amount) as lifetime_value,
    AVG(o.total_amount) as avg_order_value,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date)) as customer_lifetime_days
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY lifetime_value DESC;

-- Q6 Analyze performance by product category and subcategory
SELECT 
    p.category,
    p.subcategory,
    COUNT(DISTINCT oi.order_id) as number_of_orders,
    SUM(oi.quantity) as units_sold,
    SUM(oi.total_price) as revenue,
    SUM(oi.total_price - (p.cost * oi.quantity)) as profit,
    AVG(r.rating) as avg_customer_rating
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
LEFT JOIN reviews r ON p.product_id = r.product_id
WHERE o.order_status = 'delivered'
GROUP BY p.category, p.subcategory
ORDER BY revenue DESC;

-- Q7 What are the preferred payment methods and their success rates?
SELECT 
    o.payment_method,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.total_amount) as total_amount,
    COUNT(DISTINCT CASE WHEN p.payment_status = 'completed' THEN o.order_id END) as successful_payments,
    (COUNT(DISTINCT CASE WHEN p.payment_status = 'completed' THEN o.order_id END) * 100.0 / 
     COUNT(DISTINCT o.order_id)) as success_rate
FROM orders o
LEFT JOIN payment p ON o.order_id = p.order_id
GROUP BY o.payment_method
ORDER BY total_orders DESC;


-- Q8: Who are the top 10 customers by total spending?
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) as customer_name,
    c.email,
    COUNT(DISTINCT o.order_id) as order_count,
    SUM(o.total_amount) as total_spent,
    AVG(o.total_amount) as avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status != 'cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
ORDER BY total_spent DESC
LIMIT 10;

-- Q9: What is the average rating per product category?
SELECT 
    p.category,
    COUNT(DISTINCT p.product_id) as products,
    AVG(r.rating) as avg_rating,
    COUNT(r.review_id) as review_count
FROM products p
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.category
ORDER BY avg_rating DESC;

-- Q10 Calculate customer retention rates by cohort
WITH customer_cohorts AS (
    SELECT 
        customer_id,
        DATE_FORMAT(MIN(order_date), '%Y-%m') as cohort_month
    FROM orders
    GROUP BY customer_id
),
cohort_data AS (
    SELECT 
        cc.cohort_month,
        DATE_FORMAT(o.order_date, '%Y-%m') as order_month,
        COUNT(DISTINCT o.customer_id) as customers_count
    FROM customer_cohorts cc
    JOIN orders o ON cc.customer_id = o.customer_id
    GROUP BY cc.cohort_month, DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT 
    cohort_month,
    SUM(CASE WHEN order_month = cohort_month THEN customers_count ELSE 0 END) as month_0,
    SUM(CASE WHEN PERIOD_DIFF(DATE_FORMAT(order_month, '%Y%m'), 
                               DATE_FORMAT(cohort_month, '%Y%m')) = 1 THEN customers_count ELSE 0 END) as month_1,
    SUM(CASE WHEN PERIOD_DIFF(DATE_FORMAT(order_month, '%Y%m'), 
                               DATE_FORMAT(cohort_month, '%Y%m')) = 2 THEN customers_count ELSE 0 END) as month_2
FROM cohort_data
GROUP BY cohort_month
ORDER BY cohort_month;

-- Q11 Analyze order processing time and fulfillment efficiency
SELECT 
    order_status,
    COUNT(*) as order_count,
    AVG(TIMESTAMPDIFF(HOUR, order_date, 
        CASE 
            WHEN order_status = 'delivered' THEN order_date + INTERVAL 3 DAY
            ELSE NULL 
        END)) as avg_processing_hours,
    SUM(total_amount) as total_value
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- Q12 Identify high-value customers based on multiple metrics
WITH customer_metrics AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        c.city,
        COUNT(DISTINCT o.order_id) as order_count,
        SUM(o.total_amount) as total_spent,
        AVG(o.total_amount) as avg_order_value,
        MAX(o.order_date) as last_order_date,
        COUNT(DISTINCT r.review_id) as review_count
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    LEFT JOIN reviews r ON c.customer_id = r.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
)
SELECT 
    *,
    CASE 
        WHEN total_spent > 1000 AND order_count > 2 THEN 'VIP'
        WHEN total_spent > 500 OR order_count > 1 THEN 'Regular'
        ELSE 'Occasional'
    END as customer_segment
FROM customer_metrics
ORDER BY total_spent DESC;

-- Q13 Analyze sales patterns by day of week and hour
SELECT 
    DAYOFWEEK(order_date) as day_of_week,
    HOUR(order_date) as hour_of_day,
    COUNT(*) as order_count,
    SUM(total_amount) as total_sales,
    AVG(total_amount) as avg_order_value
FROM orders
WHERE order_status = 'delivered'
GROUP BY DAYOFWEEK(order_date), HOUR(order_date)
ORDER BY day_of_week, hour_of_day;

-- Q14 Calculate profit margins for each product
SELECT 
    p.product_name,
    p.category,
    p.brand,
    p.price,
    p.cost,
    (p.price - p.cost) as unit_profit,
    ((p.price - p.cost) / p.price * 100) as profit_margin_percentage,
    SUM(oi.quantity) as total_units_sold,
    SUM(oi.total_price - (p.cost * oi.quantity)) as total_profit
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category, p.brand, p.price, p.cost
ORDER BY profit_margin_percentage DESC;

-- Q14 Identify customers at risk of churning
WITH customer_last_purchase AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        MAX(o.order_date) as last_purchase_date,
        COUNT(DISTINCT o.order_id) as total_orders,
        SUM(o.total_amount) as total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered' OR o.order_id IS NULL
    GROUP BY c.customer_id, c.first_name, c.last_name, c.email
)
SELECT 
    *,
    DATEDIFF(CURDATE(), last_purchase_date) as days_since_last_purchase,
    CASE 
        WHEN last_purchase_date IS NULL THEN 'Never Purchased'
        WHEN DATEDIFF(CURDATE(), last_purchase_date) > 90 THEN 'High Risk'
        WHEN DATEDIFF(CURDATE(), last_purchase_date) > 60 THEN 'Medium Risk'
        WHEN DATEDIFF(CURDATE(), last_purchase_date) > 30 THEN 'Low Risk'
        ELSE 'Active'
    END as churn_risk
FROM customer_last_purchase
ORDER BY days_since_last_purchase DESC;

-- Create views for frequently used analytics

-- 1. Customer Summary View
CREATE VIEW customer_summary AS
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) as customer_name,
    c.email,
    c.registration_date,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.total_amount) as total_spent,
    AVG(o.total_amount) as avg_order_value,
    MAX(o.order_date) as last_order_date,
    DATEDIFF(CURDATE(), MAX(o.order_date)) as days_since_last_order
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.registration_date;

-- 2. Product Performance View
CREATE VIEW product_performance AS
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.cost,
    (p.price - p.cost) as profit_margin,
    COALESCE(SUM(oi.quantity), 0) as total_units_sold,
    COALESCE(SUM(oi.total_price), 0) as total_revenue,
    COALESCE(AVG(r.rating), 0) as avg_rating,
    COUNT(DISTINCT r.review_id) as review_count
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.category, p.price, p.cost;

-- 3. Daily Sales View
CREATE VIEW daily_sales AS
SELECT 
    DATE(o.order_date) as sale_date,
    COUNT(DISTINCT o.order_id) as order_count,
    COUNT(DISTINCT o.customer_id) as unique_customers,
    SUM(oi.quantity) as items_sold,
    SUM(o.total_amount) as total_revenue,
    SUM(o.discount_amount) as total_discounts,
    AVG(o.total_amount) as average_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE(o.order_date);

SELECT * FROM customer_summary;
SELECT * FROM product_performance;
SELECT * FROM daily_sales;

SHOW TABLES;

DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE reviews;
DESCRIBE payment;
DESCRIBE inventories;


SELECT 
    'Database Summary' AS section,
    CONCAT('Total Customers: ', COUNT(DISTINCT c.customer_id)) AS metric
FROM customers c
UNION ALL
SELECT 'Database Summary', CONCAT('Total Products: ', COUNT(DISTINCT p.product_id)) 
FROM products p
UNION ALL
SELECT 'Database Summary', CONCAT('Total Orders: ', COUNT(DISTINCT o.order_id)) 
FROM orders o
UNION ALL
SELECT 'Database Summary', CONCAT('Total Revenue: $', FORMAT(SUM(o.total_amount), 2)) 
FROM orders o WHERE o.order_status = 'delivered'
UNION ALL
SELECT 'Database Summary', CONCAT('Average Order Value: $', FORMAT(AVG(o.total_amount), 2)) 
FROM orders o WHERE o.order_status = 'delivered'
UNION ALL
SELECT 'Database Summary', CONCAT('Total Items Sold: ', SUM(oi.quantity)) 
FROM order_items oi
UNION ALL
SELECT 'Database Summary', CONCAT('Total Reviews: ', COUNT(r.review_id)) 
FROM reviews r
UNION ALL
SELECT 'Database Summary', CONCAT('Total Payment: $', FORMAT(SUM(p.payment_amount), 2)) 
FROM payment p WHERE p.payment_status = 'completed'
UNION ALL
SELECT 'Database Summary', CONCAT('Total Inventories Value: $', FORMAT(SUM(p.price * i.quantity_on_hand), 2)) 
FROM inventories i JOIN products p ON i.product_id = p.product_id;

