CREATE TABLE users (
    user_id VARCHAR PRIMARY KEY,
    name VARCHAR,
    phone_number VARCHAR,
    mail_id VARCHAR,
    billing_address TEXT
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('U001', 'Rahul Sharma', '9876543210', 'rahul@gmail.com', 'Delhi'),
('U002', 'Ayesha Khan', '9123456780', 'ayesha@gmail.com', 'Mumbai'),
('U003', 'Arjun Verma', '9988776655', 'arjun@gmail.com', 'Lucknow');

CREATE TABLE bookings (
    booking_id VARCHAR PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR,
    user_id VARCHAR,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('B001', '2021-10-05 10:00:00', 'R101', 'U001'),
('B002', '2021-11-12 12:30:00', 'R102', 'U002'),
('B003', '2021-11-20 15:00:00', 'R103', 'U001'),
('B004', '2021-10-25 18:45:00', 'R104', 'U003');

CREATE TABLE items (
    item_id VARCHAR PRIMARY KEY,
    item_name VARCHAR,
    item_rate NUMERIC
);

INSERT INTO items (item_id, item_name, item_rate) VALUES
('I001', 'Tawa Paratha', 20),
('I002', 'Mix Veg', 100),
('I003', 'Paneer Butter Masala', 250),
('I004', 'Tea', 10);

CREATE TABLE booking_commercials (
    id VARCHAR PRIMARY KEY,
    booking_id VARCHAR,
    bill_id VARCHAR,
    bill_date TIMESTAMP,
    item_id VARCHAR,
    item_quantity NUMERIC,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO booking_commercials 
(id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES

('BC001', 'B001', 'BL001', '2021-10-05 12:00:00', 'I001', 5),
('BC002', 'B001', 'BL001', '2021-10-05 12:00:00', 'I003', 2),

('BC003', 'B004', 'BL002', '2021-10-25 19:00:00', 'I002', 3),
('BC004', 'B004', 'BL002', '2021-10-25 19:00:00', 'I004', 10),

('BC005', 'B002', 'BL003', '2021-11-12 13:00:00', 'I003', 3),
('BC006', 'B002', 'BL003', '2021-11-12 13:00:00', 'I002', 2),

('BC007', 'B003', 'BL004', '2021-11-20 16:00:00', 'I001', 10),
('BC008', 'B003', 'BL004', '2021-11-20 16:00:00', 'I004', 5);
