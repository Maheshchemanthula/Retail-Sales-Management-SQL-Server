use RetailSalesDB
go

-- Finding total sales for each customer--

select c.customername,sum(od.quantity*od.unitprice) as totalsales from customers c 
                        join Orders o 
						on c.customerid=o.CustomerID
						join OrderDetails as od
						on o.OrderID=od.OrderID
						where o.OrderStatus='completed' 
						group by c.CustomerName
						order by totalsales desc

--Find the top 5 best-selling products

select top 5 p.ProductName, sum(od.Quantity) as bestsellingproducts  from  Products p 
								join OrderDetails od 
                                on p.ProductID=od.ProductID
								join Orders as o
								on o.OrderID=od.OrderID
								where o.OrderStatus='completed'
								group by p.ProductName
								order by bestsellingproducts desc

--Find customers who never placed an order

select c.CustomerName from Customers as c 
        left join Orders as o 
		on c.CustomerID=o.CustomerID
		where o.CustomerID is null

--Find the second-highest product price

select top 1 price as secondhiestprice  from 
             (select top 2 * from products order by Price desc) as a order by price asc

			 -----------------or---------------------------------------

select max(price) as secondhieghestprice from Products where Price <(select max(price) from products)

                     --Finding  monthly sales

select format(o.OrderDate,'yyyy-MM') as salesmonth , sum(od.Quantity*od.UnitPrice) as mothlysales
              from orders as o 
              join OrderDetails as od
			  on o.OrderID=od.OrderID
			  where o.OrderStatus='completed'
			  group by format(o.OrderDate,'yyyy-MM')
			  order by salesmonth


			  --Find employees who handled the most order

select e.EmployeeName,count(o.orderid) totalorders from Employees as e
			  join  Orders as o 
			  on e.EmployeeID=o.EmployeeID
			  group by e.EmployeeName
			  order by totalorders desc
              
		-- Find products whose price is above the average price

select productname,price from Products where price >(select avg(price) from products)

		--Find customers who purchased more than ₹50,000

	select c.CustomerName,sum(od.Quantity*od.UnitPrice) as totalamount from Customers as c
	              join orders as o
				  on c.CustomerID=o.CustomerID
				  join OrderDetails as od
				  on o.OrderID=od.OrderID
				  where o.OrderStatus='completed' 
				  group by c.CustomerName
				  having sum(od.Quantity*od.UnitPrice)>50000


				 
				--using ranking functions

	--Find the highest-selling products based on revenue

select *,ROW_NUMBER() over(order by totalsales desc) as rowno from 
(select p.productname,sum(od.quantity*od.UnitPrice) as totalsales from 
             Products as p 
			 join OrderDetails as od
			 on p.ProductID=od.ProductID
			 join orders o
			 on od.OrderID=o.OrderID
			 where o.OrderStatus='completed'
			 group by p.ProductName)  a

---Find customers whose completed purchases exceed ₹20,000.

;with cte
         as
         (select c.customerid,c.CustomerName,sum(od.Quantity*od.UnitPrice) as totalsales from Customers as c
	              join orders as o
				  on c.CustomerID=o.CustomerID
				  join OrderDetails as od
				  on o.OrderID=od.OrderID
				  where o.OrderStatus='completed' 
				  group by c.customerid,c.CustomerName
				  
		 )
select * from cte where totalsales>20000

---creating view for sales report

create view vw_salesreport
                         as
						 (select o.OrderID,
						 c.CustomerName,
						 p.ProductName,
						 od.Quantity,
						 od.UnitPrice,
						 od.Quantity*od.UnitPrice as totalsales,o.OrderDate from Customers as c
					join Orders as o
					on c.CustomerID=o.CustomerID
					join OrderDetails as od
					on o.OrderID=od.OrderID
					join products as p
					on p.ProductID=od.ProductID
					where o.OrderStatus='completed'
						 )

select * from vw_salesreport


             ----avialable product stocks----

select p.ProductName,a.soldstock,p.Stock-a.soldstock as availablestock from
			(select ProductID,sum(quantity) as soldstock
			                   from OrderDetails
							   group by ProductID) a
			join Products as p
			on a.ProductID=p.ProductID


			--Find customer orders using a customer ID
CREATE or alter PROCEDURE usp_GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT
        C.CustomerName,
        O.OrderID,
        O.OrderDate,
        O.OrderStatus
    FROM Customers C
    JOIN Orders O
        ON C.CustomerID = O.CustomerID
    WHERE C.CustomerID = @CustomerID;
END

exec usp_getcustomerorders @customerid=1
