
-- =====================================================
-- SMART EVENT MANAGEMENT SYSTEM
-- =====================================================

-- Create Database
CREATE DATABASE IF NOT EXISTS Smart_Event_Management;
USE Smart_Event_Management;


-- =====================================================
-- DROP TABLES IN CORRECT ORDER
-- =====================================================

DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Tickets;
DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS Attendees;
DROP TABLE IF EXISTS Organizers;
DROP TABLE IF EXISTS Venues;


-- =====================================================
-- 1. VENUES TABLE
-- =====================================================

CREATE TABLE Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100),
    location VARCHAR(100),
    capacity INT
);

INSERT INTO Venues VALUES
(1, 'Grand Palace', 'Rajkot', 500),
(2, 'Royal Garden', 'Junagadh', 300),
(3, 'City Convention Hall', 'Ahmedabad', 700),
(4, 'Green Park', 'Surat', 400),
(5, 'Sunrise Auditorium', 'Vadodara', 600);


-- =====================================================
-- 2. ORGANIZERS TABLE
-- =====================================================

CREATE TABLE Organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(100),
    contact_email VARCHAR(100),
    phone_number VARCHAR(15)
);

INSERT INTO Organizers VALUES
(1, 'John Smith', 'john@gmail.com', '9876543210'),
(2, 'Priya Patel', 'priya@gmail.com', '9876543211'),
(3, 'Rahul Shah', 'rahul@gmail.com', '9876543212'),
(4, 'Neha Mehta', NULL, '9876543213');


-- =====================================================
-- 3. ATTENDEES TABLE
-- =====================================================

CREATE TABLE Attendees (
    attendee_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15)
);

INSERT INTO Attendees VALUES
(1, '  Drashti Vasani  ', 'drashti@gmail.com', '9000000001'),
(2, 'Janvi Patel', 'janvi@gmail.com', '9000000002'),
(3, 'Meshva Shah', NULL, '9000000003'),
(4, 'Mansi Joshi', 'mansi@gmail.com', '9000000004'),
(5, 'Janki Mehta', 'janki@gmail.com', '9000000005'),
(6, 'Riya Desai', 'riya@gmail.com', '9000000006'),
(7, 'Karan Shah', NULL, '9000000007'),
(8, 'Aarav Patel', 'aarav@gmail.com', '9000000008');


-- =====================================================
-- 4. EVENTS TABLE
-- =====================================================

CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,
    venue_id INT,
    organizer_id INT,
    ticket_price DECIMAL(10,2),
    total_seats INT,
    available_seats INT,

    FOREIGN KEY (venue_id)
    REFERENCES Venues(venue_id),

    FOREIGN KEY (organizer_id)
    REFERENCES Organizers(organizer_id),

    CHECK (total_seats >= 0),
    CHECK (available_seats >= 0),
    CHECK (available_seats <= total_seats)
);

INSERT INTO Events VALUES
(101, 'Music Festival', '2027-01-15', 1, 1, 1500, 500, 80),
(102, 'Tech Conference', '2027-02-20', 2, 2, 2000, 300, 180),
(103, 'Business Summit', '2027-12-10', 3, 1, 2500, 700, 100),
(104, 'Food Festival', '2027-12-25', 4, 3, 1000, 400, 250),
(105, 'AI Workshop', '2027-03-18', 5, 4, 1800, 600, 50),
(106, 'Dance Competition', '2027-04-05', 1, 2, 1200, 500, 350);

-- Display Events First
SELECT * FROM Events;


-- =====================================================
-- DISPLAY OTHER TABLES
-- =====================================================

SELECT * FROM Venues;
SELECT * FROM Organizers;
SELECT * FROM Attendees;


-- =====================================================
-- 5. TICKETS TABLE
-- =====================================================

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    booking_date DATE,
    status ENUM('Confirmed', 'Cancelled', 'Pending'),

    FOREIGN KEY (event_id)
    REFERENCES Events(event_id),

    FOREIGN KEY (attendee_id)
    REFERENCES Attendees(attendee_id),

    UNIQUE (event_id, attendee_id)
);

INSERT INTO Tickets VALUES
(201, 101, 1, '2026-12-24', 'Confirmed'),
(202, 101, 2, '2026-12-25', 'Confirmed'),
(203, 101, 3, '2026-12-26', 'Pending'),
(204, 102, 1, '2026-12-27', 'Confirmed'),
(205, 102, 4, '2026-12-28', 'Confirmed'),
(206, 103, 2, '2026-12-24', 'Confirmed'),
(207, 103, 5, '2026-12-25', 'Pending'),
(208, 104, 3, '2026-12-26', 'Confirmed'),
(209, 104, 6, '2026-12-27', 'Cancelled'),
(210, 105, 7, '2026-12-28', 'Confirmed'),
(211, 106, 8, '2026-12-29', 'Confirmed'),
(212, 106, 4, '2026-12-29', 'Pending');

SELECT * FROM Tickets;


-- =====================================================
-- 6. PAYMENTS TABLE
-- =====================================================

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT,
    amount_paid DECIMAL(10,2),
    payment_status ENUM('Success', 'Failed', 'Pending'),
    payment_date DATETIME,

    FOREIGN KEY (ticket_id)
    REFERENCES Tickets(ticket_id)
);

INSERT INTO Payments VALUES
(301, 201, 1500, 'Success', '2026-12-24 10:30:00'),
(302, 202, 1500, 'Success', '2026-12-25 11:00:00'),
(303, 203, 1500, 'Pending', '2026-12-26 12:00:00'),
(304, 204, 2000, 'Success', '2026-12-27 10:00:00'),
(305, 205, 2000, 'Success', '2026-12-28 11:30:00'),
(306, 206, 2500, 'Success', '2026-12-24 12:00:00'),
(307, 207, 2500, 'Pending', '2026-12-25 13:00:00'),
(308, 208, 1000, 'Success', '2026-12-26 14:00:00'),
(309, 209, 1000, 'Failed', '2026-12-27 15:00:00'),
(310, 210, 1800, 'Success', '2026-12-28 16:00:00'),
(311, 211, 1200, 'Success', '2026-12-29 17:00:00'),
(312, 212, 1200, 'Pending', '2026-12-29 18:00:00');

SELECT * FROM Payments;


-- =====================================================
-- IMPLEMENT CRUD OPERATIONS
-- =====================================================

-- ADD

INSERT INTO Venues
VALUES (6, 'New Event Hall', 'Rajkot', 250);

INSERT INTO Organizers
VALUES (5, 'Amit Patel', 'amit@gmail.com', '9000000010');

INSERT INTO Attendees
VALUES (9, 'Meet Shah', 'meet@gmail.com', '9000000011');

INSERT INTO Events
VALUES (107, 'Photography Workshop', '2027-05-10',
        6, 5, 900, 250, 200);

INSERT INTO Tickets
VALUES (213, 107, 9, CURDATE(), 'Confirmed');

INSERT INTO Payments
VALUES (313, 213, 900, 'Success', NOW());


-- READ

SELECT * FROM Events;
SELECT * FROM Venues;
SELECT * FROM Organizers;
SELECT * FROM Attendees;
SELECT * FROM Tickets;
SELECT * FROM Payments;


-- UPDATE

UPDATE Events
SET ticket_price = 1000
WHERE event_id = 107;

UPDATE Venues
SET location = 'Ahmedabad'
WHERE venue_id = 6;

UPDATE Organizers
SET organizer_name = 'Amit Kumar'
WHERE organizer_id = 5;

UPDATE Attendees
SET name = 'Meet Patel'
WHERE attendee_id = 9;

UPDATE Tickets
SET status = 'Confirmed'
WHERE ticket_id = 213;

UPDATE Payments
SET amount_paid = 1000
WHERE payment_id = 313;


-- DELETE

DELETE FROM Payments WHERE payment_id = 313;
DELETE FROM Tickets WHERE ticket_id = 213;
DELETE FROM Events WHERE event_id = 107;
DELETE FROM Attendees WHERE attendee_id = 9;
DELETE FROM Organizers WHERE organizer_id = 5;
DELETE FROM Venues WHERE venue_id = 6;


-- =====================================================
-- USE SQL CLAUSES (WHERE, HAVING, LIMIT)
-- =====================================================

-- 1. Get upcoming events in a specific city.

SELECT e.event_name, e.event_date, v.location
FROM Events e
JOIN Venues v
ON e.venue_id = v.venue_id
WHERE v.location = 'Rajkot'
AND e.event_date >= CURDATE();


-- 2. Retrieve top 5 highest revenue-generating events.

SELECT e.event_name,
       SUM(p.amount_paid) AS Total_Revenue
FROM Events e
JOIN Tickets t
ON e.event_id = t.event_id
JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
ORDER BY Total_Revenue DESC
LIMIT 5;


-- 3. Find attendees who booked tickets in the last 7 days.

SELECT a.name, t.booking_date, e.event_name
FROM Attendees a
JOIN Tickets t
ON a.attendee_id = t.attendee_id
JOIN Events e
ON t.event_id = e.event_id
WHERE t.booking_date >= CURDATE() - INTERVAL 7 DAY;


-- =====================================================
-- APPLY SQL OPERATORS (AND, OR, NOT)
-- =====================================================

-- 1. December events having more than 50% available seats.

SELECT *
FROM Events
WHERE MONTH(event_date) = 12
AND available_seats > total_seats * 0.50;


-- 2. Attendees who booked a ticket OR have a pending payment.

SELECT DISTINCT a.attendee_id, a.name
FROM Attendees a
JOIN Tickets t
ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE t.status = 'Confirmed'
OR p.payment_status = 'Pending';


-- 3. Identify events that are NOT fully booked.

SELECT event_name, total_seats, available_seats
FROM Events
WHERE NOT (available_seats = 0);


-- =====================================================
-- SORTING & GROUPING DATA
-- =====================================================

-- 1. Sort events by date in ascending order.

SELECT event_name, event_date
FROM Events
ORDER BY event_date ASC;


-- 2. Count the number of attendees per event.

SELECT e.event_name,
       COUNT(t.ticket_id) AS Total_Attendees
FROM Events e
LEFT JOIN Tickets t
ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name;


-- 3. Show total revenue generated per event.

SELECT e.event_name,
       COALESCE(SUM(
           CASE
               WHEN p.payment_status = 'Success'
               THEN p.amount_paid
               ELSE 0
           END
       ), 0) AS Total_Revenue
FROM Events e
LEFT JOIN Tickets t
ON e.event_id = t.event_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id
GROUP BY e.event_id, e.event_name;


-- =====================================================
-- AGGREGATE FUNCTIONS
-- =====================================================

-- 1. Calculate total revenue generated from all events.

SELECT SUM(amount_paid) AS Total_Revenue
FROM Payments
WHERE payment_status = 'Success';


-- 2. Find the event with the highest number of attendees.

SELECT e.event_name,
       COUNT(t.ticket_id) AS Total_Attendees
FROM Events e
LEFT JOIN Tickets t
ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name
ORDER BY Total_Attendees DESC
LIMIT 1;


-- 3. Compute the average ticket price across all events.

SELECT AVG(ticket_price) AS Average_Ticket_Price
FROM Events;


-- =====================================================
-- ADDITIONAL AGGREGATE FUNCTIONS
-- =====================================================

SELECT
    COUNT(*) AS Total_Events,
    MAX(ticket_price) AS Maximum_Ticket_Price,
    MIN(ticket_price) AS Minimum_Ticket_Price,
    AVG(ticket_price) AS Average_Ticket_Price
FROM Events;


-- =====================================================
-- PRIMARY & FOREIGN KEYS RELATIONSHIPS
-- =====================================================

-- Primary Keys and Foreign Keys are established
-- during CREATE TABLE statements.

-- Ensure attendees cannot book the same event multiple times.
-- UNIQUE(event_id, attendee_id) is defined in Tickets.

-- Link Payments to Tickets using Foreign Key.

SELECT
    t.ticket_id,
    t.event_id,
    t.attendee_id,
    p.payment_id,
    p.amount_paid,
    p.payment_status
FROM Tickets t
JOIN Payments p
ON t.ticket_id = p.ticket_id;


-- =====================================================
-- IMPLEMENTING JOINS
-- =====================================================

-- 1. INNER JOIN
-- Event details with venue information.

SELECT e.event_name,
       e.event_date,
       v.venue_name,
       v.location
FROM Events e
INNER JOIN Venues v
ON e.venue_id = v.venue_id;


-- 2. LEFT JOIN
-- Attendees who booked a ticket but did not complete payment.

SELECT a.name,
       t.ticket_id,
       p.payment_status
FROM Attendees a
LEFT JOIN Tickets t
ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status IS NULL
OR p.payment_status <> 'Success';


-- 3. RIGHT JOIN
-- Identify events without any attendees.

SELECT e.event_name,
       t.ticket_id
FROM Tickets t
RIGHT JOIN Events e
ON t.event_id = e.event_id
WHERE t.ticket_id IS NULL;


-- 4. FULL OUTER JOIN
-- MySQL does not directly support FULL OUTER JOIN.

SELECT e.event_id,
       e.event_name,
       t.ticket_id
FROM Events e
LEFT JOIN Tickets t
ON e.event_id = t.event_id

UNION

SELECT e.event_id,
       e.event_name,
       t.ticket_id
FROM Events e
RIGHT JOIN Tickets t
ON e.event_id = t.event_id;


-- =====================================================
-- USE SUBQUERIES
-- =====================================================

-- 1. Find events having ticket prices above average.

SELECT event_name, ticket_price
FROM Events
WHERE ticket_price > (
    SELECT AVG(ticket_price)
    FROM Events
);


-- 2. Identify attendees who booked tickets for multiple events.

SELECT attendee_id, name
FROM Attendees
WHERE attendee_id IN
(
    SELECT attendee_id
    FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
);


-- 3. Retrieve organizers who have managed more than 3 events.

SELECT organizer_id, organizer_name
FROM Organizers
WHERE organizer_id IN
(
    SELECT organizer_id
    FROM Events
    GROUP BY organizer_id
    HAVING COUNT(event_id) > 3
);


-- 4. Find events that generated revenue above the average event revenue.

SELECT e.event_id,
       e.event_name,
       SUM(p.amount_paid) AS Total_Revenue
FROM Events e
JOIN Tickets t
ON e.event_id = t.event_id
JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) >
(
    SELECT AVG(Event_Revenue)
    FROM
    (
        SELECT SUM(p2.amount_paid) AS Event_Revenue
        FROM Tickets t2
        JOIN Payments p2
        ON t2.ticket_id = p2.ticket_id
        WHERE p2.payment_status = 'Success'
        GROUP BY t2.event_id
    ) AS Revenue_Table
);


-- =====================================================
-- DATE & TIME FUNCTIONS
-- =====================================================

-- 1. Extract the month from event_date.

SELECT event_name,
       event_date,
       MONTH(event_date) AS Event_Month
FROM Events;


-- 2. Calculate the number of days remaining
-- for an upcoming event.

SELECT event_name,
       event_date,
       DATEDIFF(event_date, CURDATE()) AS Days_Remaining
FROM Events
WHERE event_date >= CURDATE();


-- 3. Format payment_date as YYYY-MM-DD HH:MM:SS.

SELECT payment_id,
       DATE_FORMAT(
           payment_date,
           '%Y-%m-%d %H:%i:%s'
       ) AS Formatted_Payment_Date
FROM Payments;


-- =====================================================
-- USE STRING MANIPULATION FUNCTIONS
-- =====================================================

-- 1. Convert all organizer names to uppercase.

SELECT organizer_id,
       UPPER(organizer_name) AS Organizer_Name
FROM Organizers;


-- 2. Remove extra spaces from attendee names using TRIM().

SELECT attendee_id,
       TRIM(name) AS Clean_Attendee_Name
FROM Attendees;


-- 3. Replace NULL email fields with 'Not Provided'.

SELECT attendee_id,
       name,
       COALESCE(email, 'Not Provided') AS Email
FROM Attendees;


-- =====================================================
-- WINDOW FUNCTIONS
-- =====================================================

-- Calculate revenue and attendee details for every event.

WITH Event_Summary AS
(
    SELECT
        e.event_id,
        e.event_name,
        e.event_date,

        COUNT(t.ticket_id) AS Total_Tickets,

        COALESCE(
            SUM(
                CASE
                    WHEN p.payment_status = 'Success'
                    THEN p.amount_paid
                    ELSE 0
                END
            ), 0
        ) AS Total_Revenue

    FROM Events e
    LEFT JOIN Tickets t
    ON e.event_id = t.event_id
    LEFT JOIN Payments p
    ON t.ticket_id = p.ticket_id

    GROUP BY e.event_id,
             e.event_name,
             e.event_date
)

SELECT
    event_id,
    event_name,
    Total_Tickets,
    Total_Revenue,

    -- Rank events based on total revenue.
    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Revenue_Rank,

    -- Cumulative sum of ticket sales.
    SUM(Total_Revenue) OVER (
        ORDER BY event_date, event_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Cumulative_Ticket_Sales,

    -- Running total of attendees registered per event.
    SUM(Total_Tickets) OVER (
        ORDER BY event_date, event_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Running_Total_Attendees

FROM Event_Summary
ORDER BY event_date;


-- =====================================================
-- APPLY SQL CASE EXPRESSION
-- =====================================================

-- 1. Categorize events based on available seats.

SELECT
    event_name,
    total_seats,
    available_seats,

    CASE
        WHEN available_seats < total_seats * 0.20
            THEN 'High Demand'

        WHEN available_seats BETWEEN
             total_seats * 0.20 AND total_seats * 0.50
            THEN 'Moderate Demand'

        ELSE 'Low Demand'
    END AS Ticket_Demand

FROM Events;


-- 2. Assign payment statuses.

SELECT
    payment_id,
    amount_paid,
    payment_status,

    CASE
        WHEN payment_status = 'Success'
            THEN 'Successful'

        WHEN payment_status = 'Failed'
            THEN 'Failed'

        ELSE 'Pending'
    END AS Payment_Result

FROM Payments;


-- 3. Find events that generated revenue
-- above the average ticket sales.

SELECT
    e.event_name,
    SUM(p.amount_paid) AS Total_Revenue,

    CASE
        WHEN SUM(p.amount_paid) >
             (
                 SELECT AVG(amount_paid)
                 FROM Payments
                 WHERE payment_status = 'Success'
             )
        THEN 'Above Average'

        ELSE 'Below Average'
    END AS Revenue_Category

FROM Events e
JOIN Tickets t
ON e.event_id = t.event_id
JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name;
