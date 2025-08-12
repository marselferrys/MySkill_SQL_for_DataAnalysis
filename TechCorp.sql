-- 1. Identifikasi 3 pelanggan teratas berdasarkan total nominal pesanan!
SELECT c.customer_id,  
concat( first_name," ", last_name) AS customer_name, 
SUM(o.total_amount) as total_amount
FROM customers c 
INNER JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_id 
ORDER BY total_amount DESC
LIMIT 3;

-- 2. Temukan rata-rata nominal pesanan untuk setiap pelanggan!
SELECT c.customer_id,  
concat( first_name," ", last_name) AS customer_name, 
AVG(o.total_amount) as AVG_amount
FROM customers c 
INNER JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_id 
ORDER BY AVG_amount DESC

-- 3. Temukan semua karyawan yang telah menyelesaikan lebih dari 4 tiket support!
SELECT e.employee_id,  
concat( e.first_name," ", e.last_name) AS employee_name, 
COUNT(s.status) as count_status_resolved
FROM employees e 
INNER JOIN supporttickets s 
ON e.employee_id = s.employee_id
WHERE s.status = 'resolved'
GROUP BY e.employee_id 
HAVING count_status_resolved > 4;


-- 4. Temukan semua produk yang belum pernah dipesan!
SELECT p.product_id, p.product_name, p.stock_quantity, SUM(o.quantity)  as stock_sold
FROM products p
LEFT JOIN orderdetails o 
ON p.product_id = o.product_id
GROUP BY p.product_id
HAVING SUM(o.quantity) IS NULL


-- 5. Hitung total pendapatan yang dihasilkan dari penjualan produk!
SELECT p.product_id, p.product_name, p.price, p.discount, p.stock_quantity, 
SUM(o.quantity)  as stock_sold, 
SUM(o.unit_price) AS product_revenue
FROM products  p
LEFT JOIN orderdetails o 
ON p.product_id = o.product_id
GROUP BY p.product_id
ORDER BY product_revenue DESC


-- 6. Temukan harga rata-rata produk untuk setiap kategori dan temukan kategori dengan harga rata-rata lebih dari $500!
SELECT category, AVG(price) as AVG_category
FROM products 
GROUP BY category
HAVING AVG(price) > 500

-- 7. Temukan pelanggan yang telah membuat setidaknya satu pesanan dengan total jumlah lebih dari $1000!
SELECT c.customer_id, 
CONCAT(c.first_name," ", c.last_name) AS customer_name,  
o.total_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
HAVING total_amount  > 1000