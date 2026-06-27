CREATE Database BusTrackingSystemDB;
USE BusTrackingSystemDB;

--Province table creation--
CREATE TABLE Province(
 provinceID INT Primary Key,
 name varchar(100));

 --Values insertion into province table---
 INSERT INTO Province VALUES
(1,'Western'), (2,'Central'), (3,'Southern'),
(4,'Northern'), (5,'Eastern'), (6,'North Western'),
(7,'North Central'), (8,'Uva'), (9,'Sabaragamuwa'),
(10,'Extra');


 SELECT * FROM Province;

 --Creation of District Table--
 CREATE TABLE District(
 districtID INT PRIMARY KEY NOT NULL,
 name varchar(100) NOT NULL,
 provinceID INT NOT NULL,
 FOREIGN KEY (provinceID) references Province(provinceID)
 );



 --Insertion of 10 Values for District Table--
 INSERT INTO District VALUES
(1,'Colombo',1),(2,'Gampaha',1),(3,'Kandy',2),(4,'Matara',3),
(5,'Jaffna',4),(6,'Batticaloa',5),(7,'Kurunegala',6),
(8,'Anuradhapura',7),(9,'Badulla',8),(10,'Ratnapura',9);


 SELECT * FROM District;

 --Creation of Stop Table--
 CREATE TABLE Stop (
    stopID INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    districtID INT NOT NULL,
    FOREIGN KEY (districtID) REFERENCES District(districtID)
);

--Insertion of 10 values for Stop Table
INSERT INTO Stop VALUES
(1,'Fort',6.934400,79.842800,1),
(2,'Pettah',6.937000,79.850000,1),
(3,'Kandy Town',7.290600,80.633700,3),
(4,'Matara Town',5.949600,80.535300,4),
(5,'Jaffna Town',9.661500,80.025500,5),
(6,'Kurunegala Town',7.486300,80.364700,7),
(7,'Anuradhapura Town',8.311400,80.403700,8),
(8,'Badulla Town',6.993400,81.055000,9),
(9,'Ratnapura Town',6.682800,80.399500,10),
(10,'Batticaloa Town',7.717000,81.700000,6);

SELECT * FROM Stop;

--Creation of route table
CREATE TABLE Route (
    routeID INT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

--Insertion of 10 values for route table 
INSERT INTO Route VALUES
(1,'R001','Colombo–Kandy','Main route'),
(2,'R002','Colombo–Matara','Southern route'),
(3,'R003','Colombo–Jaffna','Northern route'),
(4,'R004','Kandy–Badulla','Hill country'),
(5,'R005','Kurunegala–Colombo','Short route'),
(6,'R006','Anuradhapura–Colombo','Religious route'),
(7,'R007','Batticaloa–Colombo','Eastern route'),
(8,'R008','Ratnapura–Colombo','Gem route'),
(9,'R009','Matara–Jaffna','Long route'),
(10,'R010','Badulla–Colombo','Uva route');

SELECT * FROM Route;

--Creation of driver table
CREATE TABLE Driver (
    driverID INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    license_no VARCHAR(50) NOT NULL UNIQUE
);

--Insertion of 10 values for driver table
INSERT INTO Driver VALUES
(1,'Kamal','Perera','0771111111','LIC001'),
(2,'Nimal','Silva','0772222222','LIC002'),
(3,'Sunil','Fernando','0773333333','LIC003'),
(4,'Ruwan','Perera','0774444444','LIC004'),
(5,'Ajith','Kumar','0775555555','LIC005'),
(6,'Saman','Jayasinghe','0776666666','LIC006'),
(7,'Pradeep','Gunasekara','0777777777','LIC007'),
(8,'Chathura','Dias','0778888888','LIC008'),
(9,'Isuru','Bandara','0779999999','LIC009'),
(10,'Tharindu','Rajapaksha','0710000000','LIC010');

SELECT * FROM Driver;

--Creation of Bus Table
CREATE TABLE Bus (
    busID INT PRIMARY KEY,
    registration_no VARCHAR(50) NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity > 0),
    model VARCHAR(100),
    driverID INT,
    FOREIGN KEY (driverID) REFERENCES Driver(driverID)
);

--Insertion of 10 Values for Bus table
INSERT INTO Bus VALUES
(1,'NB-1001',50,'Isuzu',1),
(2,'NB-1002',45,'Ashok Leyland',2),
(3,'NB-1003',55,'Tata',3),
(4,'NB-1004',60,'Isuzu',4),
(5,'NB-1005',48,'Leyland',5),
(6,'NB-1006',52,'Tata',6),
(7,'NB-1007',49,'Isuzu',7),
(8,'NB-1008',54,'Leyland',8),
(9,'NB-1009',46,'Tata',9),
(10,'NB-1010',58,'Isuzu',10);

SELECT * FROM Bus;

--RouteStop table creation 
CREATE TABLE RouteStop (
    routeID INT NOT NULL,
    stopID INT NOT NULL,
    stop_sequence INT NOT NULL,
    PRIMARY KEY (routeID, stopID),
    FOREIGN KEY (routeID) REFERENCES Route(routeID),
    FOREIGN KEY (stopID) REFERENCES Stop(stopID)
);

--Insertion of 10 Values for RouteStop Table
INSERT INTO RouteStop VALUES
(1,1,1),(1,3,2),(2,1,1),(2,4,2),(3,1,1),
(3,5,2),(4,3,1),(4,8,2),(5,6,1),(6,7,1);

SELECT * FROM RouteStop;

--Trip table Creaiton
CREATE TABLE Trip (
    tripID INT PRIMARY KEY,
    trip_date DATE NOT NULL,
    start_time TIME NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Scheduled',
    routeID INT NOT NULL,
    busID INT NOT NULL,
    FOREIGN KEY (routeID) REFERENCES Route(routeID),
    FOREIGN KEY (busID) REFERENCES Bus(busID)
);

--Insertion of 10 values for Trip Table 
INSERT INTO Trip VALUES
(1,'2026-01-01','06:00','Scheduled',1,1),
(2,'2026-01-02','07:00','Completed',2,2),
(3,'2026-01-03','08:00','Scheduled',3,3),
(4,'2026-01-04','09:00','Cancelled',4,4),
(5,'2026-01-05','06:30','Scheduled',5,5),
(6,'2026-01-06','07:30','Completed',6,6),
(7,'2026-01-07','08:30','Scheduled',7,7),
(8,'2026-01-08','09:30','Scheduled',8,8),
(9,'2026-01-09','10:00','Completed',9,9),
(10,'2026-01-10','11:00','Scheduled',10,10);

SELECT 
    tripID,
    trip_date,
    CONVERT(VARCHAR(5), start_time, 108) AS start_time,
    status,
    routeID,
    busID
FROM Trip;

--Inner Join--
SELECT 
    Trip.tripID,
    Trip.trip_date,
    CONVERT(VARCHAR(5), Trip.start_time, 108) AS start_time,
    Trip.status,
    Route.name AS route_name,
    Bus.registration_no
FROM Trip
INNER JOIN Route 
    ON Trip.routeID = Route.routeID
INNER JOIN Bus 
    ON Trip.busID = Bus.busID;

--Filtering only scheduled trips-- 
SELECT 
    tripID,
    trip_date,
    CONVERT(VARCHAR(5), start_time, 108) AS start_time,
    routeID,
    busID
FROM Trip
WHERE status = 'Scheduled';

--Sorting buses by capacity(highest first)--
SELECT 
    registration_no,
    capacity,
    model
FROM Bus
ORDER BY capacity DESC;

--Aggregation (COUNT + GROUP BY)--
    SELECT 
        r.name AS route_name,
        COUNT(t.tripID) AS total_trips
    FROM Route r
    Inner JOIN Trip t ON r.routeID = t.routeID
GROUP BY r.name;


--JOIN + Aggregation--
SELECT 
    r.name AS route_name,
    COUNT(rs.stopID) AS total_stops
FROM Route r
INNER JOIN RouteStop rs ON r.routeID = rs.routeID
GROUP BY r.name;

--Transaction--

BEGIN TRANSACTION;

INSERT INTO Trip (tripID, trip_date, start_time, status, routeID, busID)
VALUES (11, '2026-02-15', '07:00', 'Scheduled', 1, 1);

UPDATE Bus
SET capacity = capacity - 1
WHERE busID = 1;

COMMIT;

Select * FROM Bus;




