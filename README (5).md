# 📘 DataTransformer SQL Project

This project contains SQL scripts for creating a sample database **DataTransformer**, defining tables, inserting sample data, and performing various SQL operations such as joins, subqueries, window functions, string functions, and conditional logic.

## 📂 Database Setup

```
CREATE DATABASE DataTransformer;
USE DataTransformer;
```

## 🗂️ Tables Created

### **1. Customers**

Columns:
- CustomerID
- FirstName
- LastName
- Email
- RegistrationDate

### **2. Orders**

Columns:
- OrderID
- CustomerID
- OrderDate
- TotalAmount

### **3. Employees**

Columns:
- EmployeeID
- FirstName
- LastName
- Department
- HireDate
- Salary

## 📝 Sample Data Inserted

Sample records are inserted into:
- Customers
- Orders
- Employees

## 🔍 Queries Included

### 1. INNER JOIN
```
SELECT o.OrderID,o.TotalAmount,c.FirstName,c.LastName
FROM Orders o
INNER JOIN Customers c ON o.CustomerID=c.CustomerID;
```

### 2. LEFT JOIN  
### 3. RIGHT JOIN  
### 4. FULL OUTER JOIN (via UNION)

### 5. Subqueries  
### 6. Date Functions  
### 7. String Functions  
### 8. Window Functions  
### 9. CASE Statements  

## ✔️ Purpose

This script demonstrates SQL basics and advanced concepts such as:
- Joins
- Subqueries
- Window functions
- Date & string operations
- CASE logic
