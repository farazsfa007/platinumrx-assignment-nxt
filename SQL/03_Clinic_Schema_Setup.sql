CREATE TABLE clinics (
    cid VARCHAR PRIMARY KEY,
    clinic_name VARCHAR,
    city VARCHAR,
    state VARCHAR,
    country VARCHAR
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('C001', 'HealthCare Clinic', 'Delhi', 'Delhi', 'India'),
('C002', 'Wellness Center', 'Mumbai', 'Maharashtra', 'India'),
('C003', 'LifeCare Clinic', 'Lucknow', 'UP', 'India');

CREATE TABLE customer (
    uid VARCHAR PRIMARY KEY,
    name VARCHAR,
    mobile VARCHAR
);

INSERT INTO customer (uid, name, mobile) VALUES
('CU001', 'Rahul Sharma', '9876543210'),
('CU002', 'Ayesha Khan', '9123456780'),
('CU003', 'Arjun Verma', '9988776655');

CREATE TABLE clinic_sales (
    oid VARCHAR PRIMARY KEY,
    uid VARCHAR,
    cid VARCHAR,
    amount NUMERIC,
    datetime TIMESTAMP,
    sales_channel VARCHAR
);

INSERT INTO clinic_sales 
(oid, uid, cid, amount, datetime, sales_channel) VALUES

('O001', 'CU001', 'C001', 5000, '2021-10-05 10:00:00', 'Online'),
('O002', 'CU002', 'C002', 8000, '2021-10-15 12:00:00', 'Offline'),
('O003', 'CU003', 'C003', 6000, '2021-11-10 14:00:00', 'Online'),
('O004', 'CU001', 'C001', 7000, '2021-11-20 16:00:00', 'Referral'),
('O005', 'CU002', 'C002', 9000, '2021-11-25 18:00:00', 'Online');

CREATE TABLE expenses (
    eid VARCHAR PRIMARY KEY,
    cid VARCHAR,
    description TEXT,
    amount NUMERIC,
    datetime TIMESTAMP
);

INSERT INTO expenses 
(eid, cid, description, amount, datetime) VALUES

('E001', 'C001', 'Medicines', 2000, '2021-10-06 10:00:00'),
('E002', 'C002', 'Equipment', 3000, '2021-10-16 12:00:00'),
('E003', 'C003', 'Staff Salary', 2500, '2021-11-11 14:00:00'),
('E004', 'C001', 'Maintenance', 1500, '2021-11-21 16:00:00'),
('E005', 'C002', 'Supplies', 2000, '2021-11-26 18:00:00');

SELECT * FROM users;
SELECT * FROM bookings;
SELECT * FROM booking_commercials;