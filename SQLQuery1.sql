

use Chinook;

--Customer & Market Insights

--1.Who are the top 5 customers by total sales revenue?
SELECT Top 5 Customer.FirstName as First_Name, Customer.LastName as Last_Name, SUM(Invoice.Total) AS Total_Sales FROM Customer JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId GROUP BY Customer.CustomerId, Customer.FirstName, Customer.LastName ORDER BY Total_Sales DESC;

--2. What is the average spending per customer in each country?
WITH CustomerSpending AS (SELECT Customer.CustomerId, Customer.Country, SUM(Invoice.Total) AS TotalSpent FROM Customer JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId GROUP BY Customer.CustomerId, Customer.Country)
SELECT TOP 1 Country, AVG(TotalSpent) AS Avg_Customer_Spending FROM CustomerSpending GROUP BY Country ORDER BY Avg_Customer_Spending DESC;

--3. Identify customers who have only ever purchased one single track.
SELECT Customer.FirstName, Customer.LastName, COUNT(DISTINCT Track.TrackId) AS UniqueTracksPurchased FROM Customer JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId JOIN InvoiceLine ON Invoice.InvoiceId = InvoiceLine.InvoiceId JOIN Track ON InvoiceLine.TrackId = Track.TrackId GROUP BY Customer.CustomerId, Customer.FirstName, Customer.LastName HAVING COUNT(DISTINCT Track.TrackId) = 1;

--4. Are there any customers who haven't made a purchase in the last 12 months?
SELECT Customer.FirstName AS First_name, Customer.LastName AS Last_Name , MAX(InvoiceDate) AS Last_Purchase_Date FROM Customer JOIN Invoice on Customer.CustomerId = Invoice.CustomerId Group By Customer.CustomerId, Customer.FirstName,Customer.LastName HAVING MAX(Invoice.InvoiceDate) < DATEADD(month, -12, '2013-12-31') OR MAX(Invoice.InvoiceDate) IS NULL ORDER BY Last_Purchase_Date;

--5. Calculate the total revenue generated from customers in the USA vs. all other countries.
SELECT CASE WHEN Customer.Country = 'USA'THEN 'USA' ELSE 'Other Country'END AS Country_group, SUM(Invoice.Total) as Total_Revenue FROM Customer JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId GROUP BY CASE WHEN Customer.Country = 'USA' THEN 'USA' ELSE 'Other Country' END;

--Sales & Performance Insights

--6. Who is the top-selling employee by total sales?
SELECT TOP 1 Employee.FirstName as First_Name, Employee.LastName as Last_Name, SUM(Invoice.Total) as Total_Sales FROM Employee JOIN Customer ON Employee.EmployeeId = Customer.SupportRepId JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId GROUP BY  Employee.EmployeeId, Employee.FirstName, Employee.LastName ORDER BY Total_Sales DESC;

--7. What is the total revenue per year, and how has it changed over time?
SELECT YEAR(InvoiceDate) AS Year, SUM(Total) as Total_Revenue FROM Invoice GROUP BY YEAR(InvoiceDate) ORDER BY Year ;

--8. Which genres are the most popular (by number of tracks sold)?
SELECT TOP 1 Genre.Name, COUNT(Track.TrackId) AS Tracks_Sold FROM InvoiceLine JOIN Track ON InvoiceLine.TrackId = Track.TrackId JOIN Genre ON Track.GenreId = Genre.GenreId GROUP BY Genre.Name, Track.GenreId ORDER BY Tracks_Sold desc;

--9. What is the average transaction total, and what is the distribution of transaction values?
SELECT AVG(Total) FROM Invoice;
SELECT CASE WHEN Total < 5.00 THEN 'Under $5' WHEN Total BETWEEN 5.00 AND 10.00 THEN '$5 to $10' WHEN Total BETWEEN 10.01 AND 20.00 THEN '$10.01 to $20' ELSE 'Over $20' END AS TransactionRange, COUNT(*) AS NumberOfTransactions,  CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS DECIMAL(5, 2)) AS Percentage FROM Invoice GROUP BY CASE WHEN Total < 5.00 THEN 'Under $5' WHEN Total BETWEEN 5.00 AND 10.00 THEN '$5 to $10' WHEN Total BETWEEN 10.01 AND 20.00 THEN '$10.01 to $20' ELSE 'Over $20' END ORDER BY MIN(Total);

--10. Find all invoices with a total greater than the average invoice total.
SELECT InvoiceId, Total From Invoice WHERE Total >(SELECT AVG(Total) FROM Invoice);

--Product & Content Insights 

--11. Which artist has the most albums, and what is their total track count?
SELECT TOP 1 Artist.Name, COUNT(DISTINCT Album.AlbumId) AS TotalAlbums, COUNT(Track.TrackId) AS TracksSold FROM Artist JOIN Album ON Artist.ArtistId = Album.ArtistId JOIN Track ON Album.AlbumId = Track.AlbumId Group BY Artist.Name ORDER BY TotalAlbums DESC;

--12. Which tracks were purchased more than once?
SELECT Track.Name , COUNT(InvoiceLine.TrackId) AS Frequency FROM InvoiceLine JOIN Track ON InvoiceLine.TrackId = Track.TrackId GROUP BY Track.Name HAVING COUNT(InvoiceLine.TrackId)>1 ORDER BY COUNT(InvoiceLine.TrackId) DESC;

-- 13. Find the average price for a track in each genre.
SELECT Genre.Name, AVG(Track.UnitPrice) AS Average_Price_For_Tracks FROM Genre JOIN Track ON Genre.GenreId = Track.GenreId GROUP BY Genre.Name ORDER BY Average_Price_For_Tracks DESC ;

--14. What is the average number of tracks per album?
SELECT AVG(TracksPerAlbum) AS AvgTrackPerAlbum FROM (SELECT COUNT(Track.TrackId) AS TracksPerAlbum FROM Album JOIN Track ON Album.AlbumId = Track.AlbumId GROUP BY Track.AlbumId) AS AlbumTrackCount;

--15. What is the most popular playlist, measured by the number of tracks it contains?
SELECT TOP 1 Playlist.Name, COUNT(PlaylistTrack.TrackId) AS No_of_Tracks FROM Playlist JOIN PlaylistTrack ON Playlist.PlaylistId = PlaylistTrack.PlaylistId GROUP BY Playlist.Name ORDER BY No_of_Tracks DESC;

-- Advanced Strategic Insights 

--16. For each album, what is the percentage of its sales contribution to the total sales of the artist?
WITH AlbumSales AS (SELECT Track.AlbumId, SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity) AS AlbumTotalSales FROM InvoiceLine JOIN Track ON InvoiceLine.TrackId = Track.TrackId GROUP BY Track.AlbumId)
SELECT Artist.Name AS ArtistName, Album.Title AS AlbumTitle, AlbumSales.AlbumTotalSales, SUM(AlbumSales.AlbumTotalSales) OVER (PARTITION BY Artist.Name) AS ArtistTotalSales, CAST((AlbumSales.AlbumTotalSales * 100.0) / SUM(AlbumSales.AlbumTotalSales) OVER (PARTITION BY Artist.Name) AS DECIMAL(5, 2)) AS PercentageOfArtistSales FROM Artist JOIN Album ON Artist.ArtistId = Album.ArtistId JOIN AlbumSales ON Album.AlbumId = AlbumSales.AlbumId ORDER BY ArtistName, AlbumTotalSales DESC;

--17. Which city has the highest number of customers who have spent more than the average customer?
WITH CustomerSpending AS (SELECT CustomerId, SUM(Invoice.Total) AS TotalSpent FROM Invoice GROUP BY CustomerId) SELECT TOP 1 Customer.City, COUNT(Customer.CustomerId) AS No_Of_High_Spenders FROM Customer JOIN CustomerSpending ON Customer.CustomerId = CustomerSpending.CustomerId WHERE CustomerSpending.TotalSpent > (SELECT AVG(TotalSpent) FROM CustomerSpending) GROUP BY Customer.City ORDER BY No_Of_High_Spenders DESC;

--18. Identify the top-selling artist in each country.
WITH ArtistSales AS ( SELECT Customer.Country, Artist.Name As ArtistName, SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity) AS TotalSales FROM Customer JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId JOIN InvoiceLine ON Invoice.InvoiceId = InvoiceLine.InvoiceId JOIN Track ON InvoiceLine.TrackId = Track.TrackId JOIN Album ON Track.AlbumId = Album.AlbumId JOIN Artist ON Artist.ArtistId = Album.ArtistId GROUP BY Customer.Country,Artist.Name),
RankedSales AS (SELECT Country,ArtistName, TotalSales, RANK() OVER (PARTITION BY Country ORDER BY TotalSales DESC) AS RankNo FROM ArtistSales)
SELECT Country, ArtistName, TotalSales FROM RankedSales WHERE RankNo = 1 ORDER BY Country;

--19. Which sales representative has the highest number of customers, and what is the average value of their invoices?
SELECT Employee.FirstName +' ' + Employee.LastName AS EmployeeName, Count(Customer.CustomerId) AS NumberOfCustomers, AVG(Invoice.Total) AS AverageInvoiceValue FROM Employee JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId	GROUP BY Employee.FirstName +' '  + Employee.LastName ORDER BY NumberOfCustomers DESC;

--20. List all employees and the total number of customers each has supported, including those who have supported zero.
SELECT Employee.FirstName +' ' + Employee.LastName AS EmployeeName, Count(CustomerId) AS NumberOfCustomers FROM Employee LEFT JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId GROUP BY Employee.EmployeeId, Employee.FirstName +' ' + Employee.LastName;
