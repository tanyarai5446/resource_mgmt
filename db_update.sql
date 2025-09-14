CREATE DATABASE resource_mgmt;
USE resource_mgmt;
CREATE TABLE engine (
    engine_id INT PRIMARY KEY,
    engine_type VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Active',
    last_maintenance DATE,
    next_maintenance DATE

);

INSERT INTO engine (engine_id, engine_type, status, last_maintenance, next_maintenance) VALUES
(1, 'WAP-7 Electric', 'Active', '2025-03-10', '2025-09-10'),
(2, 'WAP-4 Electric', 'Active', '2025-02-15', '2025-08-15'),
(3, 'WAP-5 Electric', 'Under Maintenance', '2025-04-01', '2025-10-01'),
(4, 'WAG-9 Electric', 'Active', '2025-01-20', '2025-07-20'),
(5, 'WAG-7 Electric', 'Active', '2025-03-05', '2025-09-05'),
(6, 'WAG-5 Electric', 'Reserved', '2024-12-12', '2025-06-12'),
(7, 'WDG-4 Diesel', 'Active', '2025-03-22', '2025-09-22'),
(8, 'WDG-3A Diesel', 'Under Maintenance', '2025-04-05', '2025-10-05'),
(9, 'WDM-3A Diesel', 'Active', '2025-02-25', '2025-08-25'),
(10, 'WDM-2 Diesel', 'Reserved', '2024-11-30', '2025-05-30'),
(11, 'WDP-4D Diesel', 'Active', '2025-03-01', '2025-09-01'),
(12, 'WDP-4B Diesel', 'Active', '2025-03-15', '2025-09-15'),
(13, 'WDP-4 Diesel', 'Under Maintenance', '2025-04-02', '2025-10-02'),
(14, 'WAP-7 Electric', 'Active', '2025-02-10', '2025-08-10'),
(15, 'WAP-5 Electric', 'Reserved', '2024-12-20', '2025-06-20'),
(16, 'WAG-9 Electric', 'Active', '2025-01-18', '2025-07-18'),
(17, 'WAG-7 Electric', 'Under Maintenance', '2025-04-07', '2025-10-07'),
(18, 'WAG-5 Electric', 'Active', '2025-03-12', '2025-09-12'),
(19, 'WDG-4G Diesel', 'Active', '2025-03-25', '2025-09-25'),
(20, 'WDM-3D Diesel', 'Reserved', '2024-12-05', '2025-06-05'),
(21, 'WDM-2 Diesel', 'Active', '2025-02-28', '2025-08-28'),
(22, 'WDP-4D Diesel', 'Active', '2025-03-08', '2025-09-08'),
(23, 'WDP-4B Diesel', 'Under Maintenance', '2025-04-03', '2025-10-03'),
(24, 'WAP-7 Electric', 'Active', '2025-01-30', '2025-07-30'),
(25, 'WAP-4 Electric', 'Reserved', '2024-11-15', '2025-05-15'),
(26, 'WAG-9 Electric', 'Active', '2025-02-12', '2025-08-12'),
(27, 'WAG-7 Electric', 'Active', '2025-03-18', '2025-09-18'),
(28, 'WAG-5 Electric', 'Under Maintenance', '2025-04-06', '2025-10-06'),
(29, 'WDG-4 Diesel', 'Active', '2025-03-28', '2025-09-28'),
(30, 'WDM-3A Diesel', 'Active', '2025-02-22', '2025-08-22');
SET SQL_SAFE_UPDATES = 0;

UPDATE engine
SET status = 'MAINTENANCE'
WHERE status = 'Under Maintenance';

SET SQL_SAFE_UPDATES = 1;  -- (optional) turn it back on




UPDATE engine SET status = 'AVAILABLE' WHERE status = 'Available';
UPDATE locopilot SET status = 'ASSIGNED' WHERE status = 'Assigned';







CREATE TABLE carriage (
    carriage_id INT PRIMARY KEY,
    carriage_type VARCHAR(50),
    station_id VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Active',
    last_maintenance DATE,
    next_maintenance DATE

);

INSERT INTO carriage (carriage_id, carriage_type,station_id, status, last_maintenance, next_maintenance) VALUES
(101, '1st AC', 'JBP001', 'Active', '2025-02-10', '2025-08-10'),
(102, '2nd AC', 'JBP001', 'Active', '2025-03-05', '2025-09-05'),
(103, '3rd AC', 'BPL001', 'Active', '2025-01-25', '2025-07-25'),
(104, 'Sleeper Class', 'KTE001', 'Active', '2025-02-18', '2025-08-18'),
(105, 'General', 'ET001', 'Active', '2025-03-12', '2025-09-12'),
(106, 'Pantry Car', 'JBP001', 'Active', '2025-02-28', '2025-08-28'),
(107, 'Luggage Van', 'BPL001', 'Active', '2025-01-30', '2025-07-30'),
(108, '3rd AC', 'ET001', 'Under Maintenance', '2025-04-01', '2025-10-01'),
(109, 'Sleeper Class', 'KTE001', 'Reserved', '2024-12-15', '2025-06-15'),
(110, '2nd AC', 'JBP001', 'Active', '2025-02-20', '2025-08-20'),
(111, '1st AC', 'BPL001', 'Active', '2025-03-08', '2025-09-08'),
(112, 'General', 'ET001', 'Under Maintenance', '2025-04-05', '2025-10-05'),
(113, 'Sleeper Class', 'JBP001', 'Active', '2025-02-12', '2025-08-12'),
(114, '3rd AC', 'KTE001', 'Reserved', '2024-11-25', '2025-05-25'),
(115, '2nd AC', 'BPL001', 'Active', '2025-03-02', '2025-09-02'),
(116, 'General', 'ET001', 'Active', '2025-02-18', '2025-08-18'),
(117, 'Pantry Car', 'JBP001', 'Active', '2025-01-22', '2025-07-22'),
(118, 'Luggage Van', 'BPL001', 'Under Maintenance', '2025-04-02', '2025-10-02'),
(119, '3rd AC', 'KTE001', 'Active', '2025-03-14', '2025-09-14'),
(120, 'Sleeper Class', 'ET001', 'Active', '2025-02-06', '2025-08-06'),
(121, 'General', 'JBP001', 'Active', '2025-03-10', '2025-09-10'),
(122, '2nd AC', 'BPL001', 'Reserved', '2024-12-20', '2025-06-20'),
(123, '3rd AC', 'KTE001', 'Active', '2025-02-25', '2025-08-25'),
(124, 'Sleeper Class', 'ET001', 'Under Maintenance', '2025-04-07', '2025-10-07'),
(125, '1st AC', 'JBP001', 'Active', '2025-01-28', '2025-07-28'),
(126, 'General', 'BPL001', 'Active', '2025-02-15', '2025-08-15'),
(127, '3rd AC', 'KTE001', 'Active', '2025-03-01', '2025-09-01'),
(128, 'Sleeper Class', 'ET001', 'Active', '2025-02-22', '2025-08-22'),
(129, 'Luggage Van', 'JBP001', 'Active', '2025-03-05', '2025-09-05'),
(130, 'Pantry Car', 'BPL001','Active', '2025-01-18', '2025-07-18');


CREATE TABLE locopilot (
    pilot_id INT PRIMARY KEY,
    name VARCHAR(100),
    experience_years INT,
    last_trip_date DATE,
    resting_period_days FLOAT,
    status VARCHAR(20) 

);

INSERT INTO locopilot (pilot_id, name, experience_years, last_trip_date, resting_period_days, status) VALUES
(201, 'Rajesh Kumar', 15, '2025-09-03', 2, 'Active'),
(202, 'Anil Sharma', 12, '2025-09-04', 1, 'Active'),
(203, 'Vivek Singh', 18, '2025-09-01', 2, 'On Leave'),
(204, 'Sanjay Patel', 10, '2025-09-05', 0.5, 'Active'),
(205, 'Amit Verma', 8, '2025-08-30', 1, 'Training'),
(206, 'Deepak Tiwari', 20, '2025-09-02', 2, 'Active'),
(207, 'Manoj Yadav', 14, '2025-09-04', 1, 'Active'),
(208, 'Ravi Gupta', 9, '2025-08-29', 0.5, 'On Leave'),
(209, 'Arun Mishra', 11, '2025-09-03', 2, 'Active'),
(210, 'Sunil Chouhan', 7, '2025-09-05', 1, 'Active'),
(211, 'Pradeep Sharma', 16, '2025-05-15', 0.5, 'Retired'),
(212, 'Nitin Saxena', 13, '2025-09-04', 2, 'Active'),
(213, 'Ashok Jaiswal', 6, '2025-08-25', 1, 'Training'),
(214, 'Mukesh Dubey', 19, '2025-09-02', 0.5, 'Active'),
(215, 'Alok Sahu', 5, '2025-08-28', 2, 'On Leave'),
(216, 'Kamal Jain', 22, '2025-09-03', 1, 'Active'),
(217, 'Harish Meena', 4, '2025-08-27', 0.5, 'Training'),
(218, 'Ramesh Pandey', 17, '2025-09-04', 2, 'Active'),
(219, 'Ajay Thakur', 9, '2025-09-05', 1, 'Active'),
(220, 'Suresh Malviya', 15, '2025-09-02', 0.5, 'Active'),
(221, 'Amit Sharma', 14, '2025-09-03', 2, 'Active'),
(222, 'Rajesh Yadav', 20, '2025-09-04', 1, 'Assigned'),
(223, 'Sanjay Kumar', 9, '2025-09-05', 0.5, 'Active'),
(224, 'Neha Verma', 12, '2025-09-04', 1, 'Active');


CREATE TABLE train_allocation (
	train_no VARCHAR(20) PRIMARY KEY,
    train_type VARCHAR(20) DEFAULT 'Express',
    engine_id INT,
    pilot_id INT,
    route VARCHAR(100),
    status VARCHAR(20) DEFAULT 'Pending',
    trip_start_date DATE,
    trip_end_date DATE,
    FOREIGN KEY (engine_id) REFERENCES Engine(engine_id),
    FOREIGN KEY (pilot_id) REFERENCES locopilot(pilot_id)

);


INSERT INTO train_allocation (train_no, train_type, engine_id, pilot_id, route, status, trip_start_date, trip_end_date) VALUES
('12192', 'Express', 1, 201, 'Jabalpur - New Delhi (Shri Dham Express)', 'Running', '2025-09-05', '2025-09-06'),
('12188', 'Garib Rath', 2, 202, 'Jabalpur - Mumbai CST (Garib Rath Express)', 'Running', '2025-09-04', '2025-09-06'),
('12160', 'Express', 4, 204, 'Nagpur - Jabalpur Express', 'Running', '2025-09-05', '2025-09-05'),
('12193', 'Express', 5, 206, 'Indore - Rewa Express', 'Delayed', '2025-09-05', '2025-09-06'),
('12161', 'Express', 7, 207, 'Jabalpur - Agra Cantt Express', 'Running', '2025-09-04', '2025-09-05'),
('18234', 'Express', 9, 209, 'Bilaspur - Indore Express', 'Running', '2025-09-03', '2025-09-05'),
('22910', 'Express', 11, 210, 'Kota - Hazrat Nizamuddin Express', 'Running', '2025-09-05', '2025-09-06'),
('22912', 'Express', 12, 212, 'Bhopal - Jaipur Express', 'Reserved', '2025-09-06', '2025-09-07'),
('22914', 'Express', 14, 214, 'Bhopal - Ahmedabad Express', 'Running', '2025-09-04', '2025-09-05'),
('12197', 'Intercity', 16, 216, 'Bhopal - Gwalior Intercity', 'Maintenance', '2025-09-02', '2025-09-03');

CREATE TABLE train_carriage_mapping (
    id INT PRIMARY KEY AUTO_INCREMENT,
    train_no VARCHAR(20),
    carriage_id INT,
    FOREIGN KEY (train_no) REFERENCES train_allocation(train_no),
    FOREIGN KEY (carriage_id) REFERENCES carriage(carriage_id)
);

INSERT INTO train_carriage_mapping (train_no, carriage_id) VALUES
-- Train 12192 - Shri Dham Express (Jabalpur - New Delhi)
('12192', 101),
('12192', 102),
('12192', 104),
('12192', 106),
('12192', 107),

-- Train 12188 - Garib Rath Express (Jabalpur - Mumbai CST)
('12188', 108),
('12188', 110),
('12188', 113),
('12188', 115),
('12188', 117),

-- Train 12160 - Nagpur - Jabalpur Express
('12160', 103),
('12160', 104),
('12160', 105),
('12160', 109),
('12160', 111),

-- Train 12193 - Indore - Rewa Express
('12193', 113),
('12193', 116),
('12193', 118),
('12193', 119),
('12193', 120),

-- Train 12161 - Jabalpur - Agra Cantt Express
('12161', 121),
('12161', 122),
('12161', 123),
('12161', 124),
('12161', 125),

-- Train 18234 - Bilaspur - Indore Express
('18234', 126),
('18234', 127),
('18234', 128),
('18234', 129),
('18234', 130),

-- Train 22910 - Kota - Hazrat Nizamuddin Express
('22910', 101),
('22910', 103),
('22910', 105),
('22910', 107),
('22910', 109),

-- Train 22912 - Bhopal - Jaipur Express
('22912', 102),
('22912', 104),
('22912', 106),
('22912', 110),
('22912', 112),

-- Train 22914 - Bhopal - Ahmedabad Express
('22914', 111),
('22914', 113),
('22914', 115),
('22914', 117),
('22914', 119),

-- Train 12197 - Bhopal - Gwalior Intercity
('12197', 120),
('12197', 122),
('12197', 124),
('12197', 126),
('12197', 128);

CREATE TABLE train_location (
id INT PRIMARY KEY AUTO_INCREMENT,
train_no VARCHAR(20) NOT NULL,
latitude DECIMAL(10, 8) NOT NULL,
longitude DECIMAL(11, 8) NOT NULL,
timestamp DATETIME NOT NULL,
FOREIGN KEY (train_no) REFERENCES train_allocation(train_no)
);

INSERT INTO train_location (train_no, latitude, longitude, timestamp) VALUES
-- Recent locations for '12192' (Jabalpur - New Delhi)
('12192', 24.500000, 78.500000, '2025-09-11 15:55:00'),
('12192', 24.550000, 78.450000, '2025-09-11 15:54:00'),
('12192', 24.600000, 78.400000, '2025-09-11 15:53:00'),

-- Recent locations for '12188' (Jabalpur - Mumbai CST)
('12188', 21.000000, 77.100000, '2025-09-11 15:55:30'),
('12188', 21.050000, 77.150000, '2025-09-11 15:54:30'),
('12188', 21.100000, 77.200000, '2025-09-11 15:53:30'),

-- Recent locations for '12160' (Nagpur - Jabalpur)
('12160', 22.500000, 79.500000, '2025-09-11 15:56:00'),
('12160', 22.550000, 79.550000, '2025-09-11 15:55:00'),
('12160', 22.600000, 79.600000, '2025-09-11 15:54:00');