INSERT INTO Users(name, email, phone, address) VALUES
('Alice Johnson','alice@mail.com','9876543210','Delhi'),
('Bob Kumar','bob@mail.com','9123456789','Mumbai'),
('Charlie Singh','charlie@mail.com','9001234567','Bangalore');

INSERT INTO Books(title, author, genre, price, stock, published_year, rating) VALUES
('The Alchemist','Paulo Coelho','Fiction',350,50,1988,4.5),
('Atomic Habits','James Clear','Self-help',500,30,2018,4.8),
('Clean Code','Robert C. Martin','Programming',750,20,2008,4.7),
('Rich Dad Poor Dad','Robert Kiyosaki','Finance',400,40,1997,4.6);

INSERT INTO Orders(user_id, status) VALUES
(1,'Delivered'),
(2,'Pending'),
(1,'Shipped');

INSERT INTO OrderItems(order_id, book_id, quantity, price) VALUES
(1, 1, 2, 700.00),
(1, 2, 1, 500.00),
(2, 3, 1, 750.00);

INSERT INTO Payments(order_id, amount, method, status) VALUES
(1, 1200.00, 'UPI', 'Success'),
(2, 750.00, 'Credit Card', 'Pending');