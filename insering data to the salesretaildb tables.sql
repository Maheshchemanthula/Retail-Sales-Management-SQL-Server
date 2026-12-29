use RetailSalesDB
go

----inserting data to the tables


INSERT INTO Customers VALUES
(1,'Rahul','Hyderabad','rahul@gmail.com','2025-01-10'),
(2,'Priya','Bangalore','priya@gmail.com','2025-02-15'),
(3,'Arjun','Chennai','arjun@gmail.com','2025-03-20'),
(4,'Sneha','Hyderabad','sneha@gmail.com','2025-04-05'),
(5,'Kiran','Kurnool','kiran@gmail.com','2025-05-12'),
(6,'Divya','Bangalore','divya@gmail.com','2025-06-18'),
(7,'Vijay','Chennai','vijay@gmail.com','2025-07-22'),
(8,'Anjali','Kurnool','anjali@gmail.com','2025-08-10'),
(9,'Ramesh','Hyderabad','ramesh@gmail.com','2025-09-15'),
(10,'Pooja','Bangalore','pooja@gmail.com','2025-10-01')


INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Clothing'),
(3,'Furniture'),
(4,'Accessories')


INSERT INTO Products VALUES
(101,'Laptop',1,55000,20),
(102,'Mobile',1,25000,30),
(103,'Headphones',1,2000,50),
(104,'Shirt',2,1200,100),
(105,'Jeans',2,1800,80),
(106,'Office Chair',3,7500,15),
(107,'Table',3,10000,10),
(108,'Watch',4,3500,40),
(109,'Keyboard',1,1500,60),
(110,'Mouse',4,800,70)

INSERT INTO Employees VALUES
(1,'Amit','Sales',35000),
(2,'Suresh','Sales',40000),
(3,'Meena','Marketing',38000),
(4,'Ravi','Sales',45000),
(5,'Lakshmi','Support',30000)


INSERT INTO Orders VALUES
(1001,1,1,'2025-01-15','Completed'),
(1002,2,2,'2025-02-20','Completed'),
(1003,3,1,'2025-03-10','Completed'),
(1004,4,3,'2025-04-12','Pending'),
(1005,5,2,'2025-05-18','Completed'),
(1006,6,4,'2025-06-22','Completed'),
(1007,7,1,'2025-07-25','Cancelled'),
(1008,8,4,'2025-08-15','Completed'),
(1009,9,2,'2025-09-20','Completed'),
(1010,10,3,'2025-10-10','Pending'),
(1011,1,1,'2025-11-05','Completed'),
(1012,2,4,'2025-12-15','Completed')


INSERT INTO OrderDetails VALUES
(1,1001,101,1,55000),
(2,1001,103,2,2000),
(3,1002,102,1,25000),
(4,1002,104,2,1200),
(5,1003,106,1,7500),
(6,1003,110,2,800),
(7,1004,107,1,10000),
(8,1004,108,1,3500),
(9,1005,105,2,1800),
(10,1005,103,1,2000),
(11,1006,101,1,55000),
(12,1006,109,2,1500),
(13,1007,102,1,25000),
(14,1008,108,2,3500),
(15,1008,110,3,800),
(16,1009,106,2,7500),
(17,1009,104,3,1200),
(18,1010,107,1,10000),
(19,1011,102,2,25000),
(20,1011,103,1,2000),
(21,1012,101,1,55000),
(22,1012,105,2,1800)


INSERT INTO Payments VALUES
(1,1001,'2025-01-15',59000,'UPI','Paid'),
(2,1002,'2025-02-20',27400,'Card','Paid'),
(3,1003,'2025-03-10',9100,'Cash','Paid'),
(4,1005,'2025-05-18',5600,'UPI','Paid'),
(5,1006,'2025-06-22',58000,'Card','Paid'),
(6,1008,'2025-08-15',9400,'UPI','Paid'),
(7,1009,'2025-09-20',18600,'Cash','Paid'),
(8,1011,'2025-11-05',52000,'Card','Paid'),
(9,1012,'2025-12-15',58600,'UPI','Paid')