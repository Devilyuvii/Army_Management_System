CREATE DATABASE ARMY_MANAGEMENT_SYSTEM;
USE ARMY_MANAGEMENT_SYSTEM;

-- 1) SOLDIERS TABLE:
CREATE TABLE Soldiers (
    soldier_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    blood_group VARCHAR(5) CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-')),
    contact_number VARCHAR(15),
    address TEXT,
    emergency_contact VARCHAR(15),
    enlistment_date DATE NOT NULL,
    discharge_date DATE,
    rank_id INT NOT NULL,
    unit_id INT NOT NULL,
    FOREIGN KEY (rank_id) REFERENCES Ranks(rank_id),
    FOREIGN KEY (unit_id) REFERENCES Units(unit_id)
    );
     
INSERT INTO Soldiers (soldier_id, first_name, last_name, dob, gender, blood_group,contact_number, address, emergency_contact,enlistment_date, discharge_date, rank_id, unit_id) 
VALUES
(1, 'Divya', 'Jha', '1993-03-21', 'Female', 'AB-', '9171517064', 'Flat No. 3, Sector 5, Near SBI Bank, Ahmedabad, Gujarat, 382475', '8930599462', '2014-05-14', NULL, 1, 1),
(2, 'Harsh', 'Sharma', '1991-09-23', 'Male', 'B+', '8906925597', '123, Basavanagudi, Bengaluru, Karnataka, 560004', '8949047633', '2010-03-17', '2020-05-29', 3, 3),
(3, 'Pooja', 'Verma', '1990-10-10', 'Female', 'O-', '8323283165', 'D-56, Mayur Vihar Phase 1, Delhi, 110091', '9732263666', '2008-10-12', NULL, 4, 5),
(4, 'Ravi', 'Mishra', '1989-11-04', 'Male', 'A-', '7410173342', 'Sector 62, Noida, Uttar Pradesh, 201309', '9791647197', '2009-08-30', '2015-09-14', 5, 2),
(5, 'Neha', 'Deshmukh', '1992-07-28', 'Female', 'O+', '9566446235', 'B-204, Laxmi Nagar, Pune, Maharashtra, 411030', '9147063503', '2010-09-15', '2019-04-07', 2, 4),
(6, 'Ankit', 'Mehta', '1994-01-13', 'Male', 'A+', '9171138216', 'Q-76, Greater Kailash, New Delhi, Delhi, 110048', '9393920352', '2013-06-10', NULL, 6, 1),
(7, 'Swati', 'Kulkarni', '1990-04-19', 'Female', 'B-', '7492254969', 'Sadar Bazaar, Lucknow, Uttar Pradesh, 226002', '9842731703', '2010-01-25', '2018-07-17', 2, 3),
(8, 'Amit', 'Reddy', '1991-12-22', 'Male', 'AB+', '8294476109', 'MG Road, Hyderabad, Telangana, 500001', '9423189096', '2012-04-03', NULL, 1, 4),
(9, 'Kiran', 'Bansal', '1993-06-05', 'Other', 'A+', '9314455700', 'Civil Lines, Jaipur, Rajasthan, 302006', '9944207863', '2013-10-18', NULL, 3, 5),
(10, 'Deepak', 'Iyer', '1988-09-09', 'Male', 'O-', '9884098541', 'Adyar, Chennai, Tamil Nadu, 600020', '8852255124', '2009-03-11', '2017-11-22', 4, 2),
(11, 'Sneha', 'Patel', '1992-05-17', 'Female', 'O+', '9172827364', 'Block 5, Sector 12, Surat, Gujarat, 395001', '9382718263', '2012-08-01', NULL, 4, 2),
(12, 'Rohit', 'Gupta', '1990-08-22', 'Male', 'B+', '9837261459', 'Flat 202, MG Road, Indore, Madhya Pradesh, 452001', '9801234567', '2011-03-14', '2018-09-20', 2, 3),
(13, 'Pallavi', 'Kumar', '1994-03-30', 'Female', 'A-', '9004567891', 'House 9, Jayanagar, Bengaluru, Karnataka, 560011', '9845123678', '2014-04-22', NULL, 1, 1),
(14, 'Suresh', 'Nair', '1989-12-11', 'Male', 'AB+', '9977123456', 'Sector 23, Thiruvananthapuram, Kerala, 695014', '9988776655', '2010-06-05', '2016-05-19', 5, 4),
(15, 'Meena', 'Shah', '1991-07-05', 'Female', 'O-', '9123456789', 'Flat 3B, Colaba, Mumbai, Maharashtra, 400005', '9135792468', '2011-10-12', NULL, 3, 2),
(16, 'Aakash', 'Joshi', '1993-11-18', 'Male', 'B-', '9283746510', 'Near Police Station, Pune, Maharashtra, 411001', '9213748560', '2013-01-29', NULL, 6, 5),
(17, 'Nidhi', 'Rao', '1990-02-25', 'Female', 'A+', '9812345670', 'Sector 7, Faridabad, Haryana, 121006', '9856123470', '2010-07-15', '2017-11-30', 4, 3),
(18, 'Vikram', 'Singh', '1992-10-10', 'Male', 'O+', '9938475612', 'Lajpat Nagar, New Delhi, Delhi, 110024', '9876543210', '2012-05-20', NULL, 1, 1),
(19, 'Kavita', 'Desai', '1993-04-14', 'Female', 'AB-', '9401234567', 'Juhu, Mumbai, Maharashtra, 400049', '9493021756', '2013-07-10', NULL, 2, 4),
(20, 'Arjun', 'Malhotra', '1988-09-09', 'Male', 'B+', '9120987654', 'Sector 45, Chandigarh, Punjab, 160047', '9123456780', '2008-11-11', '2015-01-05', 5, 2),
(21, 'Rajesh', 'Verma', '1991-01-20', 'Male', 'A+', '9876543210', 'Sector 10, Noida, Uttar Pradesh, 201301', '9823456789', '2010-04-12', NULL, 3, 5),
(22, 'Simran', 'Kaur', '1992-08-15', 'Female', 'O-', '9123459876', 'Patiala House, New Delhi, Delhi, 110001', '9123765890', '2012-05-20', NULL, 2, 1),
(23, 'Anil', 'Chatterjee', '1989-12-05', 'Male', 'B+', '9001234567', 'Salt Lake, Kolkata, West Bengal, 700064', '9801234567', '2009-11-10', '2016-07-15', 4, 3),
(24, 'Ritu', 'Sharma', '1993-04-22', 'Female', 'AB-', '9198765432', 'Sector 37, Chandigarh, Punjab, 160036', '9145678901', '2013-09-15', NULL, 1, 2),
(25, 'Deepak', 'Singh', '1990-11-18', 'Male', 'O+', '9876012345', 'MG Road, Bengaluru, Karnataka, 560001', '9876543212', '2011-03-22', NULL, 5, 4),
(26, 'Megha', 'Patel', '1992-07-01', 'Female', 'A-', '9812345678', 'Satellite, Ahmedabad, Gujarat, 380015', '9809876543', '2012-11-05', NULL, 6, 5),
(27, 'Sanjay', 'Kumar', '1991-10-30', 'Male', 'B-', '9954321789', 'Sector 5, Faridabad, Haryana, 121004', '9934567890', '2010-06-25', '2017-12-30', 2, 1),
(28, 'Anjali', 'Deshmukh', '1993-03-11', 'Female', 'O+', '9123498765', 'Viman Nagar, Pune, Maharashtra, 411014', '9123487654', '2013-04-10', NULL, 3, 2),
(29, 'Manish', 'Gupta', '1990-05-05', 'Male', 'AB+', '9837612459', 'Civil Lines, Jaipur, Rajasthan, 302001', '9871234567', '2010-07-17', '2018-06-20', 4, 3),
(30, 'Rashmi', 'Iyer', '1991-09-19', 'Female', 'A+', '9012345678', 'T Nagar, Chennai, Tamil Nadu, 600017', '9019876543', '2011-08-22', NULL, 1, 4),
(31, 'Vikas', 'Shah', '1992-12-01', 'Male', 'B+', '9123456789', 'Navrangpura, Ahmedabad, Gujarat, 380009', '9123456780', '2012-02-05', NULL, 5, 5),
(32, 'Priya', 'Rao', '1993-01-22', 'Female', 'O-', '9198765432', 'Hitech City, Hyderabad, Telangana, 500081', '9198765431', '2013-03-18', NULL, 6, 1),
(33, 'Ajay', 'Mishra', '1990-06-14', 'Male', 'A-', '9854321765', 'Ashok Nagar, Lucknow, Uttar Pradesh, 226001', '9876543210', '2010-10-20', '2017-01-12', 2, 2),
(34, 'Neeta', 'Kulkarni', '1991-11-03', 'Female', 'B-', '9123456780', 'Jayanagar, Bengaluru, Karnataka, 560041', '9123456790', '2011-12-10', NULL, 3, 3),
(35, 'Sunil', 'Patil', '1989-05-20', 'Male', 'O+', '9012345679', 'Kothrud, Pune, Maharashtra, 411038', '9012345689', '2009-06-15', '2015-05-20', 4, 4),
(36, 'Kiran', 'Desai', '1992-03-17', 'Female', 'AB-', '9198765430', 'Bandra West, Mumbai, Maharashtra, 400050', '9198765440', '2012-04-25', NULL, 1, 5),
(37, 'Rajan', 'Verma', '1990-08-08', 'Male', 'A+', '9123456791', 'Sector 16, Gurgaon, Haryana, 122001', '9123456701', '2010-09-30', NULL, 5, 1),
(38, 'Shweta', 'Singh', '1993-12-29', 'Female', 'B+', '9198765445', 'Sector 22, Chandigarh, Punjab, 160022', '9198765435', '2014-01-12', NULL, 6, 2),
(39, 'Ajit', 'Kumar', '1991-07-06', 'Male', 'O-', '9854321780', 'Gurgaon Road, Delhi, Delhi, 110075', '9876543209', '2011-08-08', '2017-07-01', 2, 3),
(40, 'Pooja', 'Jain', '1990-04-23', 'Female', 'A-', '9123456782', 'Sector 10, Jaipur, Rajasthan, 302015', '9123456783', '2010-05-25', NULL, 3, 4),
(41, 'Ramesh', 'Sharma', '1989-02-14', 'Male', 'B-', '9012345671', 'Connaught Place, New Delhi, Delhi, 110001', '9012345672', '2009-03-16', '2016-02-20', 4, 5),
(42, 'Sonal', 'Patel', '1992-06-05', 'Female', 'O+', '9198765433', 'Ellisbridge, Ahmedabad, Gujarat, 380006', '9198765434', '2012-07-07', NULL, 1, 1),
(43, 'Gaurav', 'Khatri', '1991-10-25', 'Male', 'AB+', '9854321791', 'Sector 4, Faridabad, Haryana, 121001', '9854321792', '2011-11-27', NULL, 5, 2),
(44, 'Anita', 'Malhotra', '1990-12-31', 'Female', 'A+', '9123456793', 'Koramangala, Bengaluru, Karnataka, 560034', '9123456794', '2010-01-15', NULL, 6, 3),
(45, 'Kunal', 'Reddy', '1989-08-10', 'Male', 'B+', '9012345673', 'Begumpet, Hyderabad, Telangana, 500016', '9012345674', '2009-09-18', '2015-08-22', 2, 4),
(46, 'Neha', 'Joshi', '1992-09-17', 'Female', 'O-', '9198765436', 'Vasai, Mumbai, Maharashtra, 401202', '9198765437', '2012-10-19', NULL, 3, 5),
(47, 'Sandeep', 'Mehta', '1990-11-21', 'Male', 'A-', '9854321795', 'Sector 21, Noida, Uttar Pradesh, 201301', '9854321796', '2011-12-23', '2017-11-30', 4, 1),
(48, 'Divya', 'Shah', '1993-03-04', 'Female', 'B-', '9123456797', 'Rajouri Garden, New Delhi, Delhi, 110027', '9123456798', '2014-04-06', NULL, 1, 2),
(49, 'Vijay', 'Singh', '1991-07-13', 'Male', 'O+', '9012345675', 'Sector 15, Chandigarh, Punjab, 160015', '9012345676', '2012-08-15', NULL, 5, 3),
(50, 'Sneha', 'Yadav', '1992-01-25', 'Female', 'AB-', '9198765438', 'Sector 9, Lucknow, Uttar Pradesh, 226007', '9198765439', '2013-02-27', NULL, 6, 4);

SELECT * FROM SOLDIERS;

-- 1. Get all soldiers with rank and unit names (JOIN with Ranks and Units)
SELECT s.soldier_id, s.first_name, s.last_name, r.rank_name, u.unit_name
FROM Soldiers s
JOIN Ranks r ON s.rank_id = r.rank_id
JOIN Units u ON s.unit_id = u.unit_id;

-- 2. Count soldiers by gender
SELECT gender, COUNT(*) AS total
FROM Soldiers
GROUP BY gender;

-- 3. List soldiers enlisted after 2020-01-01 ordered by enlistment_date DESC
SELECT * FROM Soldiers
WHERE enlistment_date > '2014-01-01'
ORDER BY enlistment_date DESC;

-- 4. Find soldiers whose discharge_date is NULL (still serving)
SELECT * FROM Soldiers
WHERE discharge_date IS NULL;

-- 5. Get average age of soldiers (based on dob)
select avg (dob) from soldiers;

-- 6. Update contact number for a specific soldier_id
UPDATE Soldiers SET contact_number = '9886563210'
WHERE soldier_id = 9;

-- 7. Delete soldiers discharged before 2010
DELETE FROM Soldiers
WHERE discharge_date < '2010-01-01';

-- 8. Find soldiers with blood group 'O+'
SELECT first_name, last_name FROM Soldiers
WHERE blood_group = 'O+';

-- 9. Count soldiers in each unit
SELECT unit_id, COUNT(*) AS soldiers_count FROM Soldiers
GROUP BY unit_id;

-- 10. Find soldiers whose emergency contact is missing (NULL or empty)
SELECT soldier_id, first_name, last_name FROM Soldiers
WHERE emergency_contact IS NULL OR emergency_contact = '';
----------------------------------------------------------------------------------------------------------------------------------------------
-- 2) RANKS TABLE:

CREATE TABLE Ranks (
    rank_id INT PRIMARY KEY,
    rank_name VARCHAR(50) NOT NULL,
    salary int NOT NULL,
    level INT NOT NULL CHECK (level > 0),
    job_description TEXT
);
drop table ranks;
INSERT INTO Ranks (rank_id, rank_name, salary, level, job_description) VALUES
(1, 'Recruit', 15000, 1, 'Newly enlisted soldier undergoing training.'),
(2, 'Sepoy', 18000, 2, 'Basic enlisted soldier.'),
(3, 'Lance Naik', 20000, 3, 'Junior enlisted rank above Sepoy.'),
(4, 'Naik', 22000, 4, 'Non-commissioned officer, leads a section.'),
(5, 'Havildar', 25000, 5, 'Senior NCO, commands a platoon section.'),
(6, 'Naib Subedar', 32000, 6, 'Junior Commissioned Officer, assists Subedar.'),
(7, 'Subedar', 37000, 7, 'Junior Commissioned Officer, commands a company.'),
(8, 'Subedar Major', 42000, 8, 'Senior Junior Commissioned Officer, senior advisor.'),
(9, 'Lieutenant', 50000, 9, 'Junior commissioned officer, leads platoons.'),
(10, 'Captain', 60000, 10, 'Company commander.'),
(11, 'Major', 70000, 11, 'Field officer with executive roles.'),
(12, 'Lieutenant Colonel', 85000, 12, 'Battalion commander or equivalent.'),
(13, 'Colonel', 100000, 13, 'Commands a regiment or equivalent.'),
(14, 'Brigadier', 120000, 14, 'Commands a brigade.'),
(15, 'Major General', 140000, 15, 'Divisional commander.'),
(16, 'Lieutenant General', 160000, 16, 'Corps commander or senior staff officer.'),
(17, 'General', 180000, 17, 'Chief of Army Staff.'),
(18, 'Junior Warrant Officer', 33000, 6, 'Intermediate JCO rank.'),
(19, 'Warrant Officer', 37000, 7, 'Senior non-commissioned technical expert.'),
(20, 'Senior Warrant Officer', 40000, 8, 'Senior technical authority.'),
(21, 'Assistant Commandant', 45000, 9, 'Paramilitary officer rank.'),
(22, 'Junior Assistant Commandant', 42000, 8, 'Assistant to Commandant.'),
(23, 'Technical Officer', 55000, 10, 'Technical officer rank.'),
(24, 'Training Officer', 53000, 9, 'Officer responsible for training.'),
(25, 'Staff Officer', 60000, 10, 'Officer performing staff duties.'),
(26, 'Operations Officer', 65000, 11, 'Officer in charge of operations.'),
(27, 'Logistics Officer', 62000, 10, 'Officer managing logistics.'),
(28, 'Intelligence Officer', 63000, 11, 'Officer in intelligence.'),
(29, 'Communications Officer', 61000, 10, 'Officer managing communications.'),
(30, 'Medical Officer', 67000, 11, 'Officer in medical services.'),
(31, 'Engineering Officer', 68000, 11, 'Officer in engineering corps.'),
(32, 'Armoured Corps Officer', 70000, 12, 'Officer in armoured regiment.'),
(33, 'Infantry Officer', 68000, 11, 'Officer leading infantry unit.'),
(34, 'Artillery Officer', 69000, 11, 'Officer in artillery unit.'),
(35, 'Signals Officer', 66000, 10, 'Officer in signals corps.'),
(36, 'Army Aviation Officer', 72000, 12, 'Officer in army aviation.'),
(37, 'Special Forces Officer', 75000, 12, 'Officer in special forces.'),
(38, 'Training Commandant', 77000, 13, 'Commandant responsible for training.'),
(39, 'Senior Staff Officer', 80000, 14, 'Senior staff officer in command HQ.'),
(40, 'Brigade Commander', 120000, 14, 'Commander of an army brigade.'),
(41, 'Company Quartermaster Havildar', 27000, 5, 'Responsible for supplies at company level.'),
(42, 'Regimental Quartermaster Havildar', 30000, 6, 'Responsible for regimental supplies.'),
(43, 'Signalman', 21000, 3, 'Signal specialist in communication.'),
(44, 'Gunner', 18000, 2, 'Artillery personnel.'),
(45, 'Driver', 17000, 1, 'Vehicle operator.'),
(46, 'Sapper', 18000, 2, 'Combat engineer soldier.'),
(47, 'Naib Risaldar', 31000, 6, 'Junior commissioned officer in cavalry units.'),
(48, 'Risaldar', 36000, 7, 'Junior commissioned officer, cavalry regiment.'),
(49, 'Risaldar Major', 42000, 8, 'Senior junior commissioned officer in cavalry.'),
(50, 'Honorary Captain', 60000, 10, 'Honorary rank for special contributions.');

SELECT * FROM RANKS;

set sql_safe_updates=0;

-- 1. List all ranks ordered by level ascending
SELECT * FROM Ranks ORDER BY level desc;

-- 2. Find highest paid rank
SELECT * FROM Ranks ORDER BY salary DESC LIMIT 2;

-- 3. Count ranks per salary range (grouped by salary brackets)
SELECT 
  CASE
    WHEN salary < 20000 THEN 'Low'
    WHEN salary BETWEEN 20000 AND 40000 THEN 'Medium'
    ELSE 'High'
  END AS salary_group,
  COUNT(*) AS rank_count
FROM Ranks
GROUP BY salary_group;

-- 4. Get average salary across all ranks
SELECT AVG(salary) AS avg_salary FROM Ranks;

-- 5. Update job_description for a rank
UPDATE Ranks SET job_description = 'Updated job role' WHERE rank_id = 10;

-- 6. Delete rank with level > 20 (if any)
DELETE FROM Ranks WHERE level > 20;

-- 7. Find all ranks with 'Officer' in rank_name
SELECT * FROM Ranks WHERE rank_name LIKE '%Officer%';

-- 8. Find the rank with minimum level
SELECT * FROM Ranks ORDER BY level ASC LIMIT 1;

-- 9. Count number of ranks
SELECT COUNT(*) AS total_ranks FROM Ranks;

-- 10. Increase salary by 10% for all ranks below level 5
UPDATE Ranks SET salary = salary * 1.10 WHERE level < 5;
--------------------------------------------------------------------------------------------------------------------------------------------------
-- 3) UNITS TABLE:

CREATE TABLE Units (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(100)  NOT NULL,
    location VARCHAR(100) NOT NULL,
    commanding_officer_id INT,
    unit_type VARCHAR(50) CHECK (unit_type IN ('Infantry', 'Artillery', 'Armored', 'Engineer', 'Signal', 'Parachute', 'Medical')),
    capacity INT CHECK (capacity > 0)
);
INSERT INTO Units (unit_id, unit_name, location, commanding_officer_id, unit_type, capacity) VALUES
(1, '1st Infantry Battalion', 'Chandimandir', 1, 'Infantry', 800),
(2, '2nd Infantry Battalion', 'Ambala', 2, 'Infantry', 850),
(3, '3rd Infantry Battalion', 'Jammu', 3, 'Infantry', 900),
(4, '4th Infantry Battalion', 'Srinagar', 4, 'Infantry', 750),
(5, '5th Infantry Battalion', 'Pathankot', 5, 'Infantry', 780),
(6, '6th Infantry Battalion', 'Chennai', 6, 'Infantry', 820),
(7, '7th Infantry Battalion', 'Pune', 7, 'Infantry', 830),
(8, '8th Infantry Battalion', 'Mumbai', 8, 'Infantry', 840),
(9, '9th Infantry Battalion', 'Lucknow', 9, 'Infantry', 860),
(10, '10th Infantry Battalion', 'Kolkata', 10, 'Infantry', 880),
(11, '1st Artillery Regiment', 'Deolali', 11, 'Artillery', 500),
(12, '2nd Artillery Regiment', 'Ahmednagar', 12, 'Artillery', 520),
(13, '3rd Artillery Regiment', 'Nasik', 13, 'Artillery', 530),
(14, '4th Artillery Regiment', 'Varanasi', 14, 'Artillery', 510),
(15, '5th Artillery Regiment', 'Kanpur', 15, 'Artillery', 525),
(16, '1st Armored Regiment', 'Ahmednagar', 16, 'Armored', 450),
(17, '2nd Armored Regiment', 'Jodhpur', 17, 'Armored', 470),
(18, '3rd Armored Regiment', 'Bikaner', 18, 'Armored', 460),
(19, '4th Armored Regiment', 'Hisar', 19, 'Armored', 480),
(20, '5th Armored Regiment', 'Ambala', 20, 'Armored', 490),
(21, '1st Engineer Regiment', 'Roorkee', 21, 'Engineer', 600),
(22, '2nd Engineer Regiment', 'Chennai', 22, 'Engineer', 620),
(23, '3rd Engineer Regiment', 'Bangalore', 23, 'Engineer', 610),
(24, '4th Engineer Regiment', 'Pune', 24, 'Engineer', 615),
(25, '5th Engineer Regiment', 'Hyderabad', 25, 'Engineer', 630),
(26, '1st Signal Battalion', 'Delhi Cantt', 26, 'Signal', 400),
(27, '2nd Signal Battalion', 'Lucknow', 27, 'Signal', 420),
(28, '3rd Signal Battalion', 'Chandigarh', 28, 'Signal', 430),
(29, '4th Signal Battalion', 'Mumbai', 29, 'Signal', 410),
(30, '5th Signal Battalion', 'Kolkata', 30, 'Signal', 415),
(31, '1st Parachute Regiment', 'Agra', 31, 'Parachute', 350),
(32, '2nd Parachute Regiment', 'Jodhpur', 32, 'Parachute', 360),
(33, '3rd Parachute Regiment', 'Pathankot', 33, 'Parachute', 340),
(34, '4th Parachute Regiment', 'Ambala', 34, 'Parachute', 355),
(35, '5th Parachute Regiment', 'Delhi', 35, 'Parachute', 365),
(36, '1st Medical Corps', 'New Delhi', 36, 'Medical', 300),
(37, '2nd Medical Corps', 'Chennai', 37, 'Medical', 310),
(38, '3rd Medical Corps', 'Mumbai', 38, 'Medical', 320),
(39, '4th Medical Corps', 'Kolkata', 39, 'Medical', 330),
(40, '5th Medical Corps', 'Bangalore', 40, 'Medical', 340),
(41, '6th Infantry Battalion', 'Shimla', 41, 'Infantry', 820),
(42, '7th Infantry Battalion', 'Guwahati', 42, 'Infantry', 810),
(43, '8th Infantry Battalion', 'Imphal', 43, 'Infantry', 800),
(44, '9th Infantry Battalion', 'Shillong', 44, 'Infantry', 830),
(45, '10th Infantry Battalion', 'Nagpur', 45, 'Infantry', 840),
(46, '6th Artillery Regiment', 'Dehradun', 46, 'Artillery', 505),
(47, '7th Artillery Regiment', 'Ranchi', 47, 'Artillery', 515),
(48, '8th Artillery Regiment', 'Patna', 48, 'Artillery', 520),
(49, '9th Artillery Regiment', 'Bhubaneswar', 49, 'Artillery', 525),
(50, '10th Artillery Regiment', 'Chandigarh', 50, 'Artillery', 530);

SELECT* FROM UNITS;

ALTER TABLE Units
ADD CONSTRAINT fk_commanding_officer
FOREIGN KEY (commanding_officer_id)
REFERENCES Soldiers(soldier_id);

update units set commanding_officer_id=unit_id; 

-- 1. List all units with their commanding officer's name (JOIN Soldiers)
SELECT u.unit_id, u.unit_name, s.first_name, s.last_name
FROM Units u
LEFT JOIN Soldiers s ON u.commanding_officer_id = s.soldier_id;

-- 2. Count units by unit_type
SELECT unit_type, COUNT(*) AS total_units FROM Units GROUP BY unit_type;

-- 3. Find units with capacity > 1000
SELECT * FROM Units WHERE capacity > 1000;

-- 4. List units located in 'Chennai'
SELECT * FROM Units WHERE location = 'Chennai';

-- 5. Update capacity for a unit by unit_id
UPDATE Units SET capacity = 500 WHERE unit_id = 5;

-- 6. Delete units without a commanding officer
DELETE FROM Units WHERE commanding_officer_id IS NULL;

-- 7. Find the unit with the largest capacity
SELECT * FROM Units ORDER BY capacity DESC LIMIT 1;

-- 8. List units where commanding_officer_id is also in the same unit (self-check)
SELECT u.unit_id, u.unit_name, s.soldier_id, s.rank_id
FROM Units u
JOIN Soldiers s ON u.commanding_officer_id = s.soldier_id
WHERE s.unit_id = u.unit_id;

-- 9. Count units by location
SELECT location, COUNT(*) AS unit_count FROM Units GROUP BY location;

-- 10. Find units with 'Engineer' type
SELECT * FROM Units WHERE unit_type = 'Engineer';
--------------------------------------------------------------------------------------------------------------------------------------------------------
-- 4) WEAPONS TABLE:

CREATE TABLE Weapons (
    Weapon_id INT PRIMARY KEY,
    weapon_name VARCHAR(100) NOT NULL,
    serial_number VARCHAR(50) UNIQUE NOT NULL,
    assigned_to INT,
    status VARCHAR(20) CHECK (status IN ('Active', 'In Repair', 'Decommissioned', 'Lost')),
    weapon_condition VARCHAR(20) CHECK ( weapon_condition IN ('Excellent', 'Good', 'Fair', 'Poor')),
    purchase_date DATE,
    last_serviced DATE,
    FOREIGN KEY (assigned_to) REFERENCES Soldiers(soldier_id)
);
INSERT INTO  weapons ( weapon_id,  weapon_name, serial_number, assigned_to, status,  weapon_condition, purchase_date, last_serviced) VALUES
(1, 'INSAS Rifle', 'INSAS001', 1, 'Active', 'Excellent', '2018-01-10', '2024-06-15'),
(2, 'AK-47 Rifle', 'AK47002', 2, 'Active', 'Good', '2017-03-05', '2024-05-20'),
(3, 'Glock Pistol', 'GLK003', 3, 'Active', 'Good', '2019-07-12', '2024-07-10'),
(4, 'Bulletproof Vest', 'BV004', 4, 'Active', 'Excellent', '2020-08-01', '2024-04-22'),
(5, 'Combat Helmet', 'CH005', 5, 'Active', 'Good', '2018-09-15', '2024-03-18'),
(6, 'Field Radio', 'FR006', 6, 'In Repair', 'Fair', '2016-12-10', '2023-11-30'),
(7, 'Night Vision Goggles', 'NVG007', 7, 'Active', 'Good', '2021-02-20', '2024-05-25'),
(8, 'First Aid Kit', 'FAK008', 8, 'Active', 'Excellent', '2019-06-30', '2024-02-14'),
(9, 'Grenade Launcher', 'GL009', 9, 'Active', 'Good', '2017-04-22', '2024-06-05'),
(10, 'Binoculars', 'BN010', 10, 'Active', 'Good', '2018-05-18', '2024-01-12'),
(11, 'INSAS Rifle', 'INSAS011', 11, 'Lost', 'Poor', '2015-11-10', '2023-07-09'),
(12, 'AK-47 Rifle', 'AK47012', 12, 'Active', 'Excellent', '2020-03-15', '2024-06-30'),
(13, 'Glock Pistol', 'GLK013', 13, 'In Repair', 'Fair', '2018-01-20', '2024-04-11'),
(14, 'Bulletproof Vest', 'BV014', 14, 'Active', 'Good', '2019-09-25', '2024-03-22'),
(15, 'Combat Helmet', 'CH015', 15, 'Active', 'Excellent', '2021-01-05', '2024-07-02'),
(16, 'Field Radio', 'FR016', 16, 'Active', 'Good', '2017-07-10', '2024-05-15'),
(17, 'Night Vision Goggles', 'NVG017', 17, 'Active', 'Excellent', '2020-08-18', '2024-06-12'),
(18, 'First Aid Kit', 'FAK018', 18, 'Decommissioned', 'Poor', '2014-04-29', '2023-12-01'),
(19, 'Grenade Launcher', 'GL019', 19, 'Active', 'Good', '2019-10-11', '2024-06-20'),
(20, 'Binoculars', 'BN020', 20, 'Active', 'Good', '2018-08-30', '2024-01-30'),
(21, 'INSAS Rifle', 'INSAS021', 21, 'Active', 'Excellent', '2021-03-10', '2024-06-01'),
(22, 'AK-47 Rifle', 'AK47022', 22, 'Active', 'Good', '2019-07-25', '2024-05-05'),
(23, 'Glock Pistol', 'GLK023', 23, 'In Repair', 'Fair', '2017-05-15', '2024-03-20'),
(24, 'Bulletproof Vest', 'BV024', 24, 'Active', 'Good', '2020-09-10', '2024-06-15'),
(25, 'Combat Helmet', 'CH025', 25, 'Active', 'Excellent', '2021-11-01', '2024-07-11'),
(26, 'Field Radio', 'FR026', 26, 'Lost', 'Poor', '2016-10-25', '2023-09-10'),
(27, 'Night Vision Goggles', 'NVG027',27, 'Active', 'Good', '2018-04-22', '2024-05-22'),
(28, 'First Aid Kit', 'FAK028', 28, 'Active', 'Excellent', '2020-07-13', '2024-06-05'),
(29, 'Grenade Launcher', 'GL029', 29, 'Active', 'Good', '2019-12-02', '2024-04-30'),
(30, 'Binoculars', 'BN030', 30, 'Active', 'Good', '2017-03-28', '2024-02-19'),
(31, 'INSAS Rifle', 'INSAS031',31, 'Active', 'Excellent', '2019-01-15', '2024-06-08'),
(32, 'AK-47 Rifle', 'AK47032', 32, 'Active', 'Good', '2020-02-18', '2024-05-14'),
(33, 'Glock Pistol', 'GLK033', 33, 'Decommissioned', 'Poor', '2014-06-10', '2023-11-20'),
(34, 'Bulletproof Vest', 'BV034', 34, 'Active', 'Good', '2018-12-05', '2024-03-17'),
(35, 'Combat Helmet', 'CH035', 35, 'Active', 'Excellent', '2019-08-22', '2024-07-07'),
(36, 'Field Radio', 'FR036', 36, 'Active', 'Good', '2017-09-19', '2024-04-29'),
(37, 'Night Vision Goggles', 'NVG037', 37, 'Active', 'Excellent', '2021-05-12', '2024-06-22'),
(38, 'First Aid Kit', 'FAK038', 38, 'Active', 'Good', '2020-11-23', '2024-05-29'),
(39, 'Grenade Launcher', 'GL039', 39, 'Active', 'Good', '2018-10-01', '2024-04-01'),
(40, 'Binoculars', 'BN040', 40, 'Active', 'Excellent', '2019-05-14', '2024-01-22'),
(41, 'INSAS Rifle', 'INSAS041', 41, 'Active', 'Good', '2020-03-07', '2024-06-12'),
(42, 'AK-47 Rifle', 'AK47042', 42, 'Active', 'Excellent', '2019-09-25', '2024-05-20'),
(43, 'Glock Pistol', 'GLK043', 43, 'Active', 'Good', '2021-02-14', '2024-06-10'),
(44, 'Bulletproof Vest', 'BV044', 44, 'Active', 'Excellent', '2018-07-19', '2024-03-29'),
(45, 'Combat Helmet', 'CH045', 45, 'Active', 'Good', '2017-11-30', '2024-07-01'),
(46, 'Field Radio', 'FR046', 46, 'In Repair', 'Fair', '2016-05-22', '2023-12-15'),
(47, 'Night Vision Goggles', 'NVG047', 47, 'Active', 'Excellent', '2019-04-10', '2024-06-18'),
(48, 'First Aid Kit', 'FAK048', 48, 'Active', 'Good', '2020-10-05', '2024-05-21'),
(49, 'Grenade Launcher', 'GL049', 49, 'Active', 'Good', '2018-01-14', '2024-04-25'),
(50, 'Binoculars', 'BN050', 50, 'Active', 'Excellent', '2017-08-30', '2024-02-15');

SELECT * FROM WEAPONS;

-- 1. List all  weapon assigned to soldiers along with soldier name
SELECT w. weapon_id, w.weapon_name, s.first_name, s.last_name
FROM  weapons w
right JOIN Soldiers s ON w.assigned_to = s.soldier_id;

-- 2. Count  weapon by status
SELECT status, COUNT(*) AS total FROM weapons GROUP BY status;

-- 3. Find  weapon in 'Poor' condition
SELECT * FROM  weapons WHERE  weapon_condition = 'Poor';

-- 4. List  weapon last serviced more than 14 month ago
SELECT * FROM  weapons
WHERE last_serviced < DATE_SUB(CURDATE(), INTERVAL 14 month);

-- 5. Update status of  weapon_id = 10 to 'In Repair'
UPDATE  weapons SET status = 'In Repair' WHERE weapon_id = 10;

-- 6. Delete weapon that is 'Decommissioned'
DELETE FROM  weapons WHERE status = 'Decommissioned';

-- 7. Find  weapon not assigned to any soldier
SELECT * FROM  weapons WHERE assigned_to IS NULL;

-- 8. Count  weapon per condition
SELECT  weapon_condition, COUNT(*) AS count FROM  weapons GROUP BY  weapon_condition;

-- 9. Find newest purchased weapon (max purchase_date)
SELECT * FROM  weapons ORDER BY purchase_date DESC LIMIT 3;

-- 10. List  weapon with serial_number starting with 'IN'
SELECT * FROM  weapons WHERE serial_number LIKE 'IN%';
-----------------------------------------------------------------------------------------------------------------------------------------------------------
-- 5)MISSIONS TABLE:

CREATE TABLE Missions (
    mission_id INT PRIMARY KEY,
    mission_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    assigned_unit INT NOT NULL,
    lead_soldier_id INT NOT NULL,
    location VARCHAR(100),
    objective TEXT,
    outcome VARCHAR(50) CHECK (outcome IN ('Success', 'Failure', 'Ongoing', 'Cancelled')),
    risk_level VARCHAR(20) CHECK (risk_level IN ('Low', 'Medium', 'High', 'Critical')),
    FOREIGN KEY (assigned_unit) REFERENCES Units(unit_id),
    FOREIGN KEY (lead_soldier_id) REFERENCES Soldiers(soldier_id)
    );
    drop table missions;
INSERT INTO Missions (mission_id, mission_name, start_date, end_date, assigned_unit, lead_soldier_id, location, objective, outcome, risk_level) 
VALUES
(1, 'Operation Vijay', '2024-01-10', '2024-01-20', 1, 1, 'Jammu', 'Secure border region', 'Success', 'High'),
(2, 'Operation Trishul', '2024-02-01', '2024-02-15', 2, 2, 'Srinagar', 'Counter insurgency', 'Ongoing', 'Critical'),
(3, 'Operation Rakshak', '2024-03-05', '2024-03-25', 3, 3, 'Pulwama', 'Anti-terror operations', 'Success', 'High'),
(4, 'Operation Suraksha', '2024-04-10', NULL, 4, 4, 'Leh', 'Maintain peace', 'Ongoing', 'Medium'),
(5, 'Operation Prahar', '2024-05-01', '2024-05-10', 5, 5, 'Pathankot', 'Border patrol', 'Success', 'Low'),
(6, 'Operation Shakti', '2024-06-12', '2024-06-22', 6, 6, 'Chennai', 'Disaster relief', 'Success', 'Medium'),
(7, 'Operation Vajra', '2024-07-01', NULL, 7, 7, 'Pune', 'Anti-smuggling', 'Ongoing', 'Medium'),
(8, 'Operation Tejas', '2024-07-20', '2024-08-05', 8, 8, 'Mumbai', 'Urban security', 'Success', 'Low'),
(9, 'Operation Prajwal', '2024-08-10', '2024-08-20', 9, 9, 'Lucknow', 'Counter insurgency', 'Success', 'High'),
(10, 'Operation Shourya', '2024-09-01', NULL, 10, 10, 'Kolkata', 'Anti-terror patrol', 'Ongoing', 'Critical'),
(11, 'Operation Udaan', '2024-01-15', '2024-01-25', 11, 11, 'Deolali', 'Airfield security', 'Success', 'Medium'),
(12, 'Operation Prerna', '2024-02-20', '2024-03-01', 12, 12, 'Ahmednagar', 'Training support', 'Success', 'Low'),
(13, 'Operation Arjun', '2024-03-15', NULL, 13, 13, 'Nasik', 'Reconnaissance', 'Ongoing', 'High'),
(14, 'Operation Viraat', '2024-04-05', '2024-04-20', 14, 14, 'Varanasi', 'Border security', 'Success', 'Medium'),
(15, 'Operation Pratibha', '2024-05-10', '2024-05-25', 15, 15, 'Kanpur', 'Humanitarian aid', 'Success', 'Low'),
(16, 'Operation Teerth', '2024-06-01', NULL, 16, 16, 'Ahmednagar', 'Counter smuggling', 'Ongoing', 'Medium'),
(17, 'Operation Samarth', '2024-07-15', '2024-07-30', 17, 17, 'Jodhpur', 'Desert patrol', 'Success', 'High'),
(18, 'Operation Raksha', '2024-08-05', '2024-08-25', 18, 18, 'Bikaner', 'Border patrol', 'Success', 'Medium'),
(19, 'Operation Veer', '2024-09-10', NULL, 19, 19, 'Hisar', 'Training exercise', 'Ongoing', 'Low'),
(20, 'Operation Mitra', '2024-10-01', '2024-10-15', 20, 20, 'Ambala', 'Community outreach', 'Success', 'Low'),
(21, 'Operation Shakti', '2024-01-22', '2024-02-02', 21, 21, 'Roorkee', 'Disaster relief', 'Success', 'Medium'),
(22, 'Operation Yudh', '2024-02-28', NULL, 22, 22, 'Chennai', 'Combat readiness', 'Ongoing', 'High'),
(23, 'Operation Prakash', '2024-03-18', '2024-04-01', 23, 23, 'Bangalore', 'Urban security', 'Success', 'Medium'),
(24, 'Operation Triveni', '2024-04-15', NULL, 24, 24, 'Pune', 'River patrol', 'Ongoing', 'Low'),
(25, 'Operation Jyoti', '2024-05-20', '2024-06-05', 25, 25, 'Hyderabad', 'Communication setup', 'Success', 'Low'),
(26, 'Operation Sagar', '2024-06-10', '2024-06-25', 26, 26, 'Delhi Cantt', 'Coastal security', 'Success', 'Medium'),
(27, 'Operation Veerangana', '2024-07-05', NULL, 27, 27, 'Lucknow', 'Women empowerment', 'Ongoing', 'Low'),
(28, 'Operation Trikuta', '2024-08-01', '2024-08-15', 28, 28, 'Chandigarh', 'Mountain patrol', 'Success', 'High'),
(29, 'Operation Vayu', '2024-08-20', '2024-09-05', 29, 29, 'Mumbai', 'Air surveillance', 'Success', 'Medium'),
(30, 'Operation Rakshak', '2024-09-10', NULL, 30, 30, 'Kolkata', 'Anti-smuggling', 'Ongoing', 'Medium'),
(31, 'Operation Tejaswi', '2024-01-05', '2024-01-20', 31, 31, 'Agra', 'Reconnaissance', 'Success', 'High'),
(32, 'Operation Amar', '2024-02-10', '2024-02-25', 32, 32, 'Jodhpur', 'Desert patrol', 'Success', 'Medium'),
(33, 'Operation Shakti', '2024-03-12', NULL, 33, 33, 'Pathankot', 'Border security', 'Ongoing', 'Critical'),
(34, 'Operation Veer', '2024-04-18', '2024-05-05', 34, 34, 'Ambala', 'Training exercise', 'Success', 'Low'),
(35, 'Operation Raksha', '2024-05-22', NULL, 35, 35, 'Delhi', 'Combat readiness', 'Ongoing', 'High'),
(36, 'Operation Prerna', '2024-06-15', '2024-07-01', 36, 36, 'New Delhi', 'Humanitarian aid', 'Success', 'Low'),
(37, 'Operation Mitra', '2024-07-10', '2024-07-20', 37, 37, 'Chennai', 'Community outreach', 'Success', 'Low'),
(38, 'Operation Tejas', '2024-08-05', NULL, 38, 38, 'Mumbai', 'Urban security', 'Ongoing', 'Medium'),
(39, 'Operation Arjun', '2024-08-25', '2024-09-10', 39, 39, 'Kolkata', 'Counter insurgency', 'Success', 'High'),
(40, 'Operation Suraksha', '2024-09-15', NULL, 40, 40, 'Bangalore', 'Disaster relief', 'Ongoing', 'Medium'),
(41, 'Operation Prahar', '2024-01-28', '2024-02-12', 41, 41, 'Shimla', 'Border patrol', 'Success', 'Medium'),
(42, 'Operation Yodha', '2024-02-18', NULL, 42, 42, 'Guwahati', 'Counter insurgency', 'Ongoing', 'Critical'),
(43, 'Operation Vijay', '2024-03-22', '2024-04-05', 43, 43, 'Imphal', 'Secure region', 'Success', 'High'),
(44, 'Operation Shourya', '2024-04-25', NULL, 44, 44, 'Shillong', 'Anti-terror patrol', 'Ongoing', 'High'),
(45, 'Operation Teerth', '2024-05-30', '2024-06-15', 45, 45, 'Nagpur', 'Training support', 'Success', 'Low'),
(46, 'Operation Vajra', '2024-06-20', NULL, 46, 46, 'Dehradun', 'Disaster relief', 'Ongoing', 'Medium'),
(47, 'Operation Trishul', '2024-07-22', '2024-08-10', 47, 47, 'Ranchi', 'Combat readiness', 'Success', 'High'),
(48, 'Operation Pratibha', '2024-08-18', NULL, 48, 48, 'Patna', 'Community outreach', 'Ongoing', 'Low'),
(49, 'Operation Samarth', '2024-09-05', '2024-09-25', 49, 49, 'Bhubaneswar', 'Border security', 'Success', 'Medium'),
(50, 'Operation Mitra', '2024-10-10', NULL, 50, 50, 'Chandigarh', 'Training exercise', 'Ongoing', 'Low');

SELECT * FROM MISSIONS;

-- 1. List all missions with assigned unit name and lead soldier full name
SELECT m.mission_id, m.mission_name, u.unit_name, s.first_name, s.last_name
FROM Missions m
JOIN Units u ON m.assigned_unit = u.unit_id
JOIN Soldiers s ON m.lead_soldier_id = s.soldier_id;

-- 2. Count missions by outcome
SELECT outcome, COUNT(*) AS total FROM Missions GROUP BY outcome;

-- 3. List missions with risk level 'Critical'
SELECT * FROM Missions WHERE risk_level = 'Critical';

-- 4. Find missions that started before 2024-05-01 and are ongoing
SELECT * FROM Missions WHERE start_date < '2024-05-01' AND outcome = 'Ongoing';

-- 5. Update outcome of a mission to 'Success'
UPDATE Missions SET outcome = 'Success' WHERE mission_id = 3;

-- 6. Delete missions that were cancelled
DELETE FROM Missions WHERE outcome = 'Cancelled';

-- 7. Count missions per location
SELECT location, COUNT(*) AS mission_count FROM Missions GROUP BY location;

-- 8. Find missions led by soldiers from unit 10
SELECT m.mission_id, m.mission_name FROM Missions m
JOIN Soldiers s ON m.lead_soldier_id = s.soldier_id
WHERE s.unit_id = 4;

-- 9. List missions ordered by risk_level DESC, then start_date ASC
SELECT * FROM Missions ORDER BY 
  CASE risk_level 
    WHEN 'Critical' THEN 4
    WHEN 'High' THEN 3
    WHEN 'Medium' THEN 2
    WHEN 'Low' THEN 1
  END DESC, start_date ASC;

-- 10. Find missions with null end_date (still ongoing)
SELECT * FROM Missions WHERE end_date IS NULL;


