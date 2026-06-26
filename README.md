# First_SQL_Project
Bookstore Management &amp; Sales Analysis | PostgreSQL SQL Project
A PostgreSQL project built on a dummy online bookstore dataset containing Books, Customers, and Orders tables. The project showcases SQL concepts including DDL, data loading, filtering, joins, GROUP BY, aggregate functions, sorting, and inventory and sales analysis.
# 📊 Dataset Description

This project uses three relational datasets that simulate an online bookstore management system. The datasets are connected through **Book_ID** and **Customer_ID**, enabling comprehensive sales and customer analysis.

## 📚 1. Books Dataset

The **Books** table contains information about all books available in the bookstore. It stores details such as book title, author, genre, publication year, price, and available stock. This dataset is used to analyze inventory, book pricing, genre-wise sales, and author performance.

| Column             | Description                                     |
| ------------------ | ----------------------------------------------- |
| **Book_ID**        | Unique identifier for each book (Primary Key)   |
| **Title**          | Name of the book                                |
| **Author**         | Author of the book                              |
| **Genre**          | Book category (e.g., Fiction, Fantasy, Mystery) |
| **Published_Year** | Year the book was published                     |
| **Price**          | Selling price of the book                       |
| **Stock**          | Number of copies currently available            |

---

## 👥 2. Customers Dataset

The **Customers** table stores customer information, including contact details and location. It is used to identify customer purchasing behavior, geographical distribution, and spending patterns.

| Column          | Description                                       |
| --------------- | ------------------------------------------------- |
| **Customer_ID** | Unique identifier for each customer (Primary Key) |
| **Name**        | Customer's full name                              |
| **Email**       | Customer's email address                          |
| **Phone**       | Contact number                                    |
| **City**        | Customer's city                                   |
| **Country**     | Customer's country                                |

---

## 🛒 3. Orders Dataset

The **Orders** table records every purchase made by customers. It links customers with books and contains information about the order date, quantity purchased, and total transaction amount. This dataset is the basis for sales, revenue, and inventory analysis.

| Column           | Description                                 |
| ---------------- | ------------------------------------------- |
| **Order_ID**     | Unique identifier for each order            |
| **Customer_ID**  | Customer who placed the order (Foreign Key) |
| **Book_ID**      | Book purchased (Foreign Key)                |
| **Order_Date**   | Date the order was placed                   |
| **Quantity**     | Number of copies purchased                  |
| **Total_Amount** | Total amount paid for the order             |

---

## 🔗 Entity Relationship

The three datasets are related as follows:

* **Books.Book_ID ↔ Orders.Book_ID**

  * One book can appear in many orders.
* **Customers.Customer_ID ↔ Orders.Customer_ID**

  * One customer can place multiple orders.

These relationships enable SQL operations such as **JOINs**, **GROUP BY**, **aggregations**, and **business analytics** to generate meaningful insights from the bookstore data.
