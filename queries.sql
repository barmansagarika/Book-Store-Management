USE bookstore_db;

-- 1. View all users
SELECT * FROM Users;

-- 2. View all books in stock
SELECT title, author, stock, price FROM Books;

-- 3. View all orders with customer details
SELECT o.order_id, u.name, o.status, o.order_date
FROM Orders o
JOIN Users u ON o.user_id = u.user_id;

-- 4. Alice Johnson's purchase history
SELECT u.name, b.title, oi.quantity, oi.price
FROM OrderItems oi
JOIN Orders o ON oi.order_id = o.order_id
JOIN Users u ON o.user_id = u.user_id
JOIN Books b ON oi.book_id = b.book_id
WHERE u.name = 'Alice Johnson';

-- 5. Total revenue collected so far (only successful payments)
SELECT SUM(amount) AS total_revenue
FROM Payments
WHERE status = 'Success';

-- 6. Top selling books
SELECT b.title, SUM(oi.quantity) AS total_sold
FROM OrderItems oi
JOIN Books b ON oi.book_id = b.book_id
GROUP BY b.book_id
ORDER BY total_sold DESC;

-- 7. Pending payments with customer details
SELECT p.payment_id, u.name, p.amount, p.method, p.status
FROM Payments p
JOIN Orders o ON p.order_id = o.order_id
JOIN Users u ON o.user_id = u.user_id
WHERE p.status = 'Pending';

-- 8. Update: decrease stock after an order (simulate purchase)
UPDATE Books
SET stock = stock - 2
WHERE book_id = 1; -- Alice bought 2 copies of 'The Alchemist'

-- 9. Update: add loyalty points to Alice after successful payment
UPDATE Users
SET loyalty_points = loyalty_points + 50
WHERE name = 'Alice Johnson';

-- 10. Check updated stock and loyalty points
SELECT title, stock FROM Books;
SELECT name, loyalty_points FROM Users;
