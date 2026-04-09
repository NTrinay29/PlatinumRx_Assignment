CREATE TABLE users(
    user_id VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address VARCHAR(200)
);

CREATE TABLE bookings(
    booking_id VARCHAR(100) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(100),
    user_id VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items(
    item_id VARCHAR(100) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate INT
);

CREATE TABLE booking_commercials(
    id VARCHAR(100) PRIMARY KEY,
    booking_id VARCHAR(100),
    bill_id VARCHAR(100),
    bill_date DATETIME,
    item_id VARCHAR(100),
    item_quantity FLOAT CHECK (item_quantity >= 0),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);



INSERT INTO users VALUES 
('21wrcxuy-67erfn','John Doe','9700000001','john.doe@example.com','ABC City'),
('u2','Alice','9700000002','alice@mail.com','XYZ City'),
('u3','Bob','9700000003','bob@mail.com','LMN City'),
('u4','Charlie','9700000004','charlie@mail.com','PQR City');

INSERT INTO bookings VALUES 
('bk-09f3e-95hj','2021-09-23 07:36:48','rm-bhf9-aerjn','21wrcxuy-67erfn'),
('bk-101','2021-10-05 10:00:00','rm-101','u2'),
('bk-102','2021-10-15 12:00:00','rm-102','u3'),
('bk-103','2021-11-10 09:30:00','rm-103','21wrcxuy-67erfn'),
('bk-104','2021-11-20 11:45:00','rm-104','u2'),
('bk-105','2021-11-25 14:00:00','rm-105','u3'),
('bk-106','2021-10-25 16:00:00','rm-106','u4');

INSERT INTO items VALUES 
('itm-a9e8-q8fu','Tawa Paratha',18),
('itm-a07vh-aer8','Mix Veg',89),
('itm-100','Paneer Butter Masala',200),
('itm-101','Dal Fry',120),
('itm-102','Rice',80),
('itm-w978-23u4','Special Dish',150);

INSERT INTO booking_commercials VALUES 
('q34r-3q4o8-q34u','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a9e8-q8fu',3),
('q3o4-ahf32-o2u4','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a07vh-aer8',1),
('c101','bk-101','bill101','2021-10-05 12:00:00','itm-100',3),
('c102','bk-101','bill101','2021-10-05 12:00:00','itm-101',2),
('c103','bk-102','bill102','2021-10-15 13:00:00','itm-100',5),
('c104','bk-102','bill102','2021-10-15 13:00:00','itm-102',4),
('c105','bk-106','bill103','2021-10-25 17:00:00','itm-101',10),
('c106','bk-103','bill104','2021-11-10 11:00:00','itm-100',2),
('c107','bk-103','bill104','2021-11-10 11:00:00','itm-102',3),
('c108','bk-104','bill105','2021-11-20 13:00:00','itm-101',4),
('c109','bk-104','bill105','2021-11-20 13:00:00','itm-100',1),
('c110','bk-105','bill106','2021-11-25 15:00:00','itm-102',6),
('c111','bk-105','bill106','2021-11-25 15:00:00','itm-w978-23u4',2);