-- Nama : Aditya Purnama NIM : 103052400022 Prodi : S1 Data Sains 

-- 1. Customer Bandung/Jakarta & harga ≥ 180.000
SELECT 
    c.name AS nama_customer,
    c.city AS kota,
    b.title AS judul_buku,
    b.price AS harga,
    o.order_date AS tanggal_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN books b ON od.book_id = b.book_id
WHERE c.city IN ('Bandung', 'Jakarta')
AND b.price >= 180000
ORDER BY b.price DESC;


-- 2. Total belanja per kota > 3.000.000
SELECT 
    c.city AS kota,
    SUM(od.quantity * od.price) AS total_belanja
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.city
HAVING SUM(od.quantity * od.price) > 3000000;


-- 3. Order Feb–Maret 2024 & judul mengandung SQL/PostgreSQL
SELECT 
    c.name AS nama_customer,
    c.city AS kota,
    b.title AS judul_buku,
    b.price AS harga,
    o.order_date AS tanggal_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN books b ON od.book_id = b.book_id
WHERE o.order_date BETWEEN '2024-02-01' AND '2024-03-31'
AND (b.title ILIKE '%SQL%' OR b.title ILIKE '%PostgreSQL%')
ORDER BY o.order_date DESC;


-- 4. Customer beli minimal 4 buku
SELECT 
    c.name AS nama_customer,
    c.city AS kota,
    SUM(od.quantity) AS jumlah_buku,
    SUM(od.quantity * od.price) AS total_uang,
    AVG(od.price) AS rata_rata_harga
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.name, c.city
HAVING SUM(od.quantity) >= 4
ORDER BY total_uang DESC;
