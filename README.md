# 📚 Bookstore Management System (MySQL)

A simple MySQL database project to manage a bookstore.  
It demonstrates schema design, relationships, sample data, and queries.

---

## 📂 Project Structure
- `createDB.sql` → Creates the database  
- `Tables.sql` → Table definitions with constraints  
- `data.sql` → Inserts sample records  
- `queries.sql` → Sample queries for testing (joins, aggregations, etc.)  
- `view_table.sql` → View data using SELECT queries  
- `diagram.png` → ER Diagram of the database  
- `README.md` → Project documentation  

---

## 🚀 Features
- Manage **Users, Books, Orders, Order Items, and Payments**  
- Track orders and multiple payment methods  
- Loyalty points for users  
- Book details with stock, price, ratings, and published year  
- Ready-to-run queries for insights  

---

## 📊 How to Run
1. Open MySQL Workbench or CLI.  
2. Run the scripts in order:
   ```bash
   mysql -u root -p < createDB.sql
   mysql -u root -p < Tables.sql
   mysql -u root -p < data.sql
   mysql -u root -p < queries.sql
3. Use view_table.sql to check inserted records.