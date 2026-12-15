-- Project 23: Multi-Table Database Analysis
-- Chinook PostgreSQL Database
-- 1. Which customers have generated the most revenue?
SELECT c.customerid,
    c.firstname,
    c.lastname,
    SUM(i.total) AS total_revenue
FROM customer AS c
    JOIN invoice AS i ON c.customerid = i.customerid
GROUP BY c.customerid
ORDER BY total_revenue DESC;
-- 2. Which albums contain the most tracks?
SELECT a.albumid,
    COUNT(t.trackid) AS track_count
FROM album AS a
    JOIN track AS t ON a.albumid = t.albumid
GROUP BY a.albumid
ORDER BY track_count DESC;
-- 3. Which countries have generated the most invoice revenue?
SELECT c.country,
    SUM(i.total) AS country_total
FROM customer AS c
    JOIN invoice AS i ON c.customerid = i.customerid
GROUP BY c.country
ORDER BY country_total DESC;
-- 4. Which artists have generated the most sales revenue?
SELECT ar.artistid,
    ar.name,
    SUM(il.unitprice * il.quantity) AS artist_revenue
FROM artist AS ar
    JOIN album AS al ON ar.artistid = al.artistid
    JOIN track AS t ON al.albumid = t.albumid
    JOIN invoiceline AS il ON t.trackid = il.trackid
GROUP BY ar.artistid
ORDER BY artist_revenue DESC;
-- 5. Which genres have generated the most sales revenue?
SELECT g.genreid,
    g.name,
    SUM(il.unitprice * il.quantity) AS genre_revenue
FROM genre AS g
    JOIN track AS t ON g.genreid = t.genreid
    JOIN invoiceline AS il ON t.trackid = il.trackid
GROUP BY g.genreid
ORDER BY genre_revenue DESC;
-- 6. Which artists have generated no sales revenue?
SELECT ar.artistid,
    ar.name
FROM artist AS ar
    LEFT JOIN album AS al ON ar.artistid = al.artistid
    LEFT JOIN track AS t ON al.albumid = t.albumid
    LEFT JOIN invoiceline AS il ON t.trackid = il.trackid
GROUP BY ar.artistid
HAVING COALESCE(SUM(il.unitprice * il.quantity), 0) = 0;
-- 7. Which customer has spent the most money on Rock music?
SELECT c.customerid,
    c.firstname,
    c.lastname,
    SUM(il.unitprice * il.quantity) AS customer_total
FROM customer AS c
    JOIN invoice AS i ON c.customerid = i.customerid
    JOIN invoiceline AS il ON i.invoiceid = il.invoiceid
    JOIN track AS t ON il.trackid = t.trackid
    JOIN genre AS g ON t.genreid = g.genreid
WHERE g.name = 'Rock'
GROUP BY c.customerid
ORDER BY customer_total DESC
LIMIT 1;