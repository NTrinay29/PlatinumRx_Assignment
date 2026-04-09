CREATE TABLE clinics(
    cid TEXT PRIMARY KEY,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

CREATE TABLE customer(
    uid TEXT PRIMARY KEY,
    name TEXT,
    mobile TEXT
);

CREATE TABLE clinic_sales(
    oid TEXT PRIMARY KEY,
    uid TEXT,
    cid TEXT,
    amount INTEGER,
    datetime DATETIME,
    sales_channel TEXT,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses(
    eid TEXT PRIMARY KEY,
    cid TEXT,
    description TEXT,
    amount INTEGER,
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics VALUES 
('cnc-0100001','XYZ Clinic','Bangalore','Karnataka','India'),
('cnc-0100002','ABC Clinic','Mumbai','Maharashtra','India'),
('cnc-0100003','Care Clinic','Bangalore','Karnataka','India'),
('cnc-0100004','Health Plus','Delhi','Delhi','India'),
('cnc-0100005','Care Plus','Mumbai','Maharashtra','India');

INSERT INTO customer VALUES 
('u1','John Doe','9700000001'),
('u2','Alice','9700000002'),
('u3','Bob','9700000003'),
('u4','Charlie','9700000004');

INSERT INTO clinic_sales VALUES 
('ord-001','u1','cnc-0100001',20000,'2021-10-05 10:00:00','online'),
('ord-002','u2','cnc-0100001',15000,'2021-10-10 12:00:00','offline'),
('ord-003','u3','cnc-0100002',30000,'2021-10-15 13:00:00','online'),
('ord-004','u4','cnc-0100003',12000,'2021-11-01 09:00:00','partner'),
('ord-005','u1','cnc-0100002',25000,'2021-11-10 11:00:00','online'),
('ord-006','u2','cnc-0100003',18000,'2021-11-15 14:00:00','offline'),
('ord-007','u3','cnc-0100004',22000,'2021-10-20 16:00:00','partner'),
('ord-008','u4','cnc-0100004',27000,'2021-11-25 17:00:00','online'),
('ord-009','u1','cnc-0100005',18000,'2021-10-12 10:00:00','offline'),
('ord-010','u2','cnc-0100003',16000,'2021-10-18 12:00:00','online');

INSERT INTO expenses VALUES 
('exp-001','cnc-0100001','supplies',5000,'2021-10-05 08:00:00'),
('exp-002','cnc-0100002','maintenance',7000,'2021-10-10 09:00:00'),
('exp-003','cnc-0100003','staff salary',6000,'2021-11-01 08:00:00'),
('exp-004','cnc-0100004','equipment',8000,'2021-10-20 07:00:00'),
('exp-005','cnc-0100001','utilities',4000,'2021-11-10 08:00:00'),
('exp-006','cnc-0100002','rent',9000,'2021-11-15 09:00:00'),
('exp-007','cnc-0100005','rent',5000,'2021-10-12 08:00:00'),
('exp-008','cnc-0100003','maintenance',4000,'2021-10-18 09:00:00');