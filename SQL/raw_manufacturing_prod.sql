CREATE DATABASE raw_manufacturing_prod;
GO

USE raw_manufacturing_prod;
GO


CREATE TABLE Production (
    OrderID INT,
    MachineID INT,
    ProductionDate VARCHAR(20),
    Output INT,
    Downtime INT
);

CREATE TABLE Quality (
    OrderID INT,
    Defects INT
);

CREATE TABLE Machines (
    MachineID INT,
    MachineType VARCHAR(50),
    Location VARCHAR(50)
);

CREATE TABLE Users (
    Email VARCHAR(100),
    Location VARCHAR(50)
);


INSERT INTO Machines VALUES
(1,'Cutter','Pune'),
(2,'Drill','Mumbai'),
(3,'Welder','Mumbai'),
(4,'Cutter','Pune'),
(5,'Lathe','Chennai'),
(6,'Press','Delhi'),
(7,'Welder','Hyderabad'),
(8,'Lathe','Delhi'),
(9,'Press','Bangalore'),
(10,'Cutter','Pune'),
(11,'Welder','Hyderabad'),
(12,'Drill','Mumbai'),
(13,'Lathe','Chennai'),
(14,'Press','Delhi'),
(15,'Cutter','Pune'),
(16,'Press','Pune'),
(17,'Lathe','Pune'),
(18,'Welder','Pune'),
(19,'Drill','Pune'),
(20,'Cutter','Pune');



INSERT INTO Users VALUES
('manager_pune@company.com','Pune'),
('manager_mumbai@company.com','Mumbai'),
('manager_chennai@company.com','Chennai'),
('manager_delhi@company.com','Delhi'),
('manager_hyd@company.com','Hyderabad'),
('manager_delhi@company.com','Delhi'),
('manager_chennai@company.com','Chennai'),
('manager_hyd@company.com','Hyderabed'),
('manager_mumbai@company.com','Mumbai'),
('manager_pune@company.com','Pune'),
('manager_mumbai@company.com','Mumbai');



INSERT INTO Production VALUES
(2001,1,'2025-01-01',450,2),
(2002,2,'2025-01-02',420,5),
(2003,3,'2025-01-03',500,1),
(2004,4,'2025-01-04',480,3),
(2005,5,'2025-01-05',520,2),
(2006,6,'2025-01-06',530,0),
(2007,7,'2025-01-07',490,4),
(2008,8,'2025-01-08',510,1),
(2009,9,'2025-01-09',470,6),
(2010,10,'2025-01-10',560,2),

(2011,11,'2025-01-11',540,1),
(2012,12,'2025-01-12',520,3),
(2013,13,'2025-01-13',500,2),
(2014,14,'2025-01-14',580,1),
(2015,15,'2025-01-15',600,0),

(2016,1,'2025-02-01',610,1),
(2017,2,'2025-02-02',620,2),
(2018,3,'2025-02-03',630,1),
(2019,4,'2025-02-04',640,0),
(2020,5,'2025-02-05',650,3),

(2021,6,'2025-02-06',660,1),
(2022,7,'2025-02-07',670,2),
(2023,8,'2025-02-08',680,0),
(2024,9,'2025-02-09',690,4),
(2025,10,'2025-02-10',700,1),

(2026,11,'2025-03-01',710,0),
(2027,12,'2025-03-02',720,2),
(2028,13,'2025-03-03',730,1),
(2029,14,'2025-03-04',740,0),
(2030,15,'2025-03-05',750,1);


INSERT INTO Production VALUES
(2031,1,NULL,500,2),                 -- NULL Date
(2032,2,'invalid_date',450,3),       -- Invalid Date
(2033,3,'2025-03-06',NULL,2),        -- NULL Output
(2034,4,'2025-03-07',-100,5),        -- Negative Output
(2035,NULL,'2025-03-08',550,-5),     -- NULL MachineID + Negative Downtime
(2035,NULL,'2025-03-08',550,-5);     -- Duplicate


INSERT INTO Quality VALUES
(2001,2),
(2002,3),
(2003,1),
(2004,4),
(2005,2),
(2006,0),
(2007,3),
(2008,1),
(2009,5),
(2010,2),

(2011,1),
(2012,2),
(2013,1),
(2014,0),
(2015,2),

(2016,3),
(2017,2),
(2018,1),
(2019,0),
(2020,4),

(2021,1),
(2022,2),
(2023,0),
(2024,5),
(2025,1),

(2026,0),
(2027,2),
(2028,1),
(2029,0),
(2030,1);

INSERT INTO Quality VALUES
(2031,NULL),
(2032,-3),
(2033,2),
(2034,20),
(2035,NULL),
(2035,NULL);


SELECT COUNT(*) FROM Production;
SELECT COUNT(*) FROM Quality;
SELECT COUNT(*) FROM Machines;
SELECT COUNT(*) FROM Users;

ALTER ROLE db_datareader ADD MEMBER pbi_users;
ALTER ROLE db_datawriter ADD MEMBER pbi_users;