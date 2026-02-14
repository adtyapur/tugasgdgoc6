-- Nama : Aditya Purnama NIM : 103052400022 Prodi : S1 Data Sains 

-- CREATE TABLE

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price INTEGER NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date DATE NOT NULL
);

CREATE TABLE order_details (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    book_id INTEGER REFERENCES books(book_id),
    quantity INTEGER NOT NULL,
    price INTEGER NOT NULL
);

-- INSERT DATA DUMMY

INSERT INTO customers (name, city) VALUES
('Andi', 'Bandung'),
('Budi', 'Jakarta'),
('Citra', 'Surabaya'),
('Dina', 'Bandung'),
('Eko', 'Jakarta');

INSERT INTO books (title, price) VALUES
('Belajar SQL Dasar', 200000),
('Mastering PostgreSQL', 250000),
('Backend Development', 150000),
('Advanced SQL Query', 300000),
('Data Engineering', 220000);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-02-10'),
(2, '2024-03-15'),
(1, '2024-01-20'),
(4, '2024-02-25'),
(5, '2024-03-05');

INSERT INTO order_details (order_id, book_id, quantity, price) VALUES
(1, 1, 2, 200000),
(1, 2, 1, 250000),
(2, 4, 3, 300000),
(3, 3, 2, 150000),
(4, 5, 4, 220000),
(5, 2, 2, 250000);
