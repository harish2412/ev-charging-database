use ev_charging_db;

#1 Simple query:
#Using select to display all the names and contact number of all the users
SELECT U_Name, ContactNo FROM Users;

#2 Aggregate query:
#Total revenue generated from charging sessions at each station
SELECT ms.Location, SUM(cs.TotalCost) AS Total_Revenue
FROM ChargingSession cs
JOIN Booking b ON cs.BookingID = b.BookingID
JOIN Charger c ON b.ChargerID = c.ChargerID
JOIN MetroStation ms ON c.StationID = ms.StationID
GROUP BY ms.Location;

#3 Joins:
#Average and total cost of charging sessions for each user
SELECT u.U_Name AS User_Name, AVG(cs.TotalCost) AS Avg_Cost, SUM(cs.TotalCost) AS Total_Cost
FROM Users u
JOIN Booking b ON u.UserID = b.UserID
JOIN ChargingSession cs ON b.BookingID = cs.BookingID
GROUP BY u.U_Name
ORDER BY Total_Cost DESC;

#4 Nested Query:
#Users who have a subscription plan more expensive than the average price of all plans
SELECT U_Name
FROM Users
WHERE UserID IN (
    SELECT s.UserID
    FROM Subscription s
    JOIN ServicePlan sp ON s.PlanID = sp.PlanID
    WHERE sp.Price > (SELECT AVG(Price) FROM ServicePlan)
);

#5 Correlated query:
#Users who have chosen a subscription plan that matches the most common plan type among all users
SELECT U_Name
FROM Users u
WHERE EXISTS (
    SELECT 1
    FROM Subscription s
    JOIN ServicePlan sp ON s.PlanID = sp.PlanID
    WHERE s.UserID = u.UserID
    AND sp.PlanType = (
        SELECT sp2.PlanType
        FROM ServicePlan sp2
        JOIN Subscription s2 ON sp2.PlanID = s2.PlanID
        GROUP BY sp2.PlanType
        ORDER BY COUNT(*) DESC
        LIMIT 1
    )
);

#6 Query using ALL/ANY:
#Users who have the highest number of bookings
SELECT U_Name AS User_With_Highest_Bookings
FROM Users u
WHERE (
    SELECT COUNT(BookingID)
    FROM Booking b
    WHERE b.UserID = u.UserID
) >= ALL (
    SELECT COUNT(BookingID)
    FROM Booking b2
    GROUP BY b2.UserID
);

#7 Query using EXISTS:
#Users who have booked at least one charging session at a station maintained by a technician with the skill 'Mechanical'
SELECT U_Name
FROM Users u
WHERE EXISTS (
    SELECT *
    FROM Booking b
    JOIN Charger c ON b.ChargerID = c.ChargerID
    JOIN MetroStation ms ON c.StationID = ms.StationID
    JOIN Maintained m ON ms.StationID = m.StationID
    JOIN Technician t ON m.TechnicianID = t.TechnicianID
    WHERE b.UserID = u.UserID
    AND t.Skills = 'Mechanical'
);

#8 Set Operations:
#IDs of chargers that are either located at stations maintained by technicians or used in bookings
SELECT ChargerID FROM Charger
WHERE StationID IN (SELECT StationID FROM Maintained)
UNION
SELECT ChargerID FROM Booking;

#9 Subqueries in SELECT:
#Users and their total number of bookings
SELECT U_Name, (SELECT COUNT(*) FROM Booking b WHERE b.UserID = u.UserID) AS Total_Bookings
FROM Users u
ORDER BY Total_Bookings DESC;

#10 Subqueries:
#Users and their subscription start dates for those who have subscriptions longer than the average subscription length
SELECT U_Name, SubscriptionStartDate, SubscriptionEndDate
FROM Users u
JOIN Subscription s ON u.UserID = s.UserID
WHERE DATEDIFF(s.SubscriptionEndDate, s.SubscriptionStartDate) > 
      (SELECT AVG(DATEDIFF(SubscriptionEndDate, SubscriptionStartDate)) FROM Subscription)
ORDER BY SubscriptionStartDate;