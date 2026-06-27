create database Tourist_Navigator;
use Tourist_Navigator;

-- user table-- 

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    gender VARCHAR(10),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- state table-- 

CREATE TABLE States (
    state_id INT PRIMARY KEY AUTO_INCREMENT,
    state_name VARCHAR(100) NOT NULL
);

-- cities table-- 

CREATE TABLE Cities (
    city_id INT PRIMARY KEY AUTO_INCREMENT,
    city_name VARCHAR(100) NOT NULL,
    state_id INT,
    FOREIGN KEY (state_id) REFERENCES States(state_id)
);

-- categories table-- 

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- tourist place-- 

CREATE TABLE Tourist_Places (
    place_id INT PRIMARY KEY AUTO_INCREMENT,
    place_name VARCHAR(100) NOT NULL,
    category_id INT,
    city_id INT,
    description TEXT,
    entry_fee DECIMAL(10,2),
    opening_time TIME,
    closing_time TIME,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (city_id) REFERENCES Cities(city_id)
);

-- hotels-- 

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100) NOT NULL,
    place_id INT,
    address VARCHAR(255),
    phone VARCHAR(15),
    price_per_night DECIMAL(10,2),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Restaurant-- 

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    place_id INT,
    cuisine_type VARCHAR(50),
    phone VARCHAR(15),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Transport--

CREATE TABLE Transport (
    transport_id INT PRIMARY KEY AUTO_INCREMENT,
    place_id INT,
    transport_type VARCHAR(50),
    source VARCHAR(100),
    destination VARCHAR(100),
    fare DECIMAL(10,2),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Tour_place--  
CREATE TABLE Tour_Packages (
    package_id INT PRIMARY KEY AUTO_INCREMENT,
    package_name VARCHAR(100),
    place_id INT,
    duration_days INT,
    price DECIMAL(10,2),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Bookings-- 

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    package_id INT,
    booking_date DATE,
    travel_date DATE,
    number_of_people INT,
    booking_status VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (package_id) REFERENCES Tour_Packages(package_id)
);

-- Payments-- 

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_date DATE,
    payment_status VARCHAR(50),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

-- Reviews-- 

CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    place_id INT,
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Rating-- 

CREATE TABLE Ratings (
    rating_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    place_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Favourites-- 

CREATE TABLE Favorites (
    favorite_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    place_id INT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Gallery-- 

CREATE TABLE Gallery (
    image_id INT PRIMARY KEY AUTO_INCREMENT,
    place_id INT,
    image_url VARCHAR(255),
    FOREIGN KEY (place_id) REFERENCES Tourist_Places(place_id)
);

-- Insert Dtats-- 

INSERT INTO States (state_name) VALUES ('Tamil Nadu'),('Kerala'),('Karnataka'),('Andhra Pradesh'),('Telangana');
INSERT INTO Cities (city_name, state_id) VALUES ('Chennai',1),('Madurai',1),('Coimbatore',1),('Ooty',1),('Kodaikanal',1),('Kochi',2),('Munnar',2),('Bengaluru',3),('Mysuru',3),('Hyderabad',5);
INSERT INTO Categories (category_name) VALUES ('Beach'),('Hill Station'),('Temple'),('Waterfall'),('Wildlife'),('Historical'),('Adventure'),('Museum');
INSERT INTO Users
(full_name,email,password,phone,gender,date_of_birth)
VALUES
('Ruby','ruby@gmail.com','ruby123','9876543210','Female','2002-05-10'),
('Arun','arun@gmail.com','arun123','9876543211','Male','2001-08-15'),
('Priya','priya@gmail.com','priya123','9876543212','Female','2000-11-20'),
('Karthik','karthik@gmail.com','karthik123','9876543213','Male','1999-03-12'),
('Divya','divya@gmail.com','divya123','9876543214','Female','2003-09-25');
INSERT INTO Tourist_Places
(place_name, category_id, city_id, description, entry_fee, opening_time, closing_time)
VALUES
('Marina Beach',1,1,'Largest urban beach in India',0,'05:00:00','09:00:00'),
('Meenakshi Amman Temple',3,2,'Famous temple in Madurai',50,'05:00:00','09:30:00'),
('Botanical Garden',2,4,'Beautiful garden in Ooty',40,'08:00:00','06:00:00'),
('Ooty Lake',2,4,'Boating and sightseeing',30,'09:00:00','06:00:00'),
('Kodai Lake',2,5,'Popular tourist attraction',25,'08:00:00','06:00:00'),
('Mattupetty Dam',4,7,'Scenic dam in Munnar',20,'09:00:00','05:00:00'),
('Mysore Palace',6,9,'Historic palace',100,'10:00:00','05:30:00'),
('Lalbagh Botanical Garden',8,8,'Famous botanical garden',30,'06:00:00','07:00:00'),
('Charminar',6,10,'Historic monument',25,'09:30:00','05:30:00'),
('Fort Kochi Beach',1,6,'Beautiful beach in Kochi',0,'05:00:00','09:00:00');
INSERT INTO Hotels
(hotel_name, place_id, address, phone, price_per_night)
VALUES
('Sea View Hotel',1,'Chennai','9876500001',2500),
('Temple Residency',2,'Madurai','9876500002',1800),
('Hill Top Resort',3,'Ooty','9876500003',3500),
('Lake View Inn',4,'Ooty','9876500004',3000),
('Kodai Heaven',5,'Kodaikanal','9876500005',3200),
('Green Valley Resort',6,'Munnar','9876500006',4000),
('Royal Palace Hotel',7,'Mysuru','9876500007',4500),
('Garden Stay',8,'Bengaluru','9876500008',2800),
('Heritage Inn',9,'Hyderabad','9876500009',2600),
('Beach Resort',10,'Kochi','9876500010',3800);
INSERT INTO Restaurants
(restaurant_name, place_id, cuisine_type, phone)
VALUES
('Beach Cafe',1,'South Indian','9000000001'),
('Temple Foods',2,'Vegetarian','9000000002'),
('Garden Restaurant',3,'Multi Cuisine','9000000003'),
('Lake Restaurant',4,'Chinese','9000000004'),
('Kodai Food Court',5,'South Indian','9000000005'),
('Dam View Restaurant',6,'Kerala','9000000006'),
('Palace Dining',7,'North Indian','9000000007'),
('Lalbagh Cafe',8,'Fast Food','9000000008'),
('Hyderabad Biryani',9,'Biryani','9000000009'),
('Sea Food Point',10,'Sea Food','9000000010');
INSERT INTO Transport
(place_id, transport_type, source, destination, fare)
VALUES
(1,'Bus','Chennai Central','Marina Beach',20),
(2,'Taxi','Madurai Junction','Temple',150),
(3,'Bus','Ooty Bus Stand','Botanical Garden',15),
(4,'Auto','Ooty Bus Stand','Lake',80),
(5,'Taxi','Kodai Bus Stand','Kodai Lake',120),
(6,'Bus','Munnar Town','Mattupetty Dam',30),
(7,'Bus','Mysuru Bus Stand','Palace',20),
(8,'Metro','Majestic','Lalbagh',40),
(9,'Metro','Secunderabad','Charminar',50),
(10,'Bus','Kochi Station','Fort Kochi',25);
INSERT INTO Tour_Packages
(package_name, place_id, duration_days, price)
VALUES
('Chennai Beach Tour',1,1,999),
('Madurai Temple Tour',2,2,2499),
('Ooty Family Package',3,3,5999),
('Ooty Lake Tour',4,2,2999),
('Kodai Honeymoon Package',5,3,6999),
('Munnar Nature Tour',6,2,3499),
('Mysore Heritage Tour',7,2,3999),
('Bangalore Garden Tour',8,1,1499),
('Hyderabad City Tour',9,2,3299),
('Kochi Beach Tour',10,2,2799);
INSERT INTO Bookings
(user_id, package_id, booking_date, travel_date, number_of_people, booking_status)
VALUES
(1,1,'2026-06-01','2026-06-10',2,'Confirmed'),
(2,3,'2026-06-02','2026-06-15',4,'Confirmed'),
(3,5,'2026-06-03','2026-06-18',2,'Pending'),
(4,7,'2026-06-04','2026-06-20',3,'Confirmed'),
(5,10,'2026-06-05','2026-06-25',5,'Cancelled'),
(1,2,'2026-06-06','2026-07-01',1,'Confirmed'),
(2,4,'2026-06-07','2026-07-05',2,'Pending'),
(3,6,'2026-06-08','2026-07-10',4,'Confirmed'),
(4,8,'2026-06-09','2026-07-12',2,'Confirmed'),
(5,9,'2026-06-10','2026-07-15',3,'Pending');
INSERT INTO Payments
(booking_id, amount, payment_method, payment_date, payment_status)
VALUES
(1,999,'UPI','2026-06-01','Paid'),
(2,5999,'Card','2026-06-02','Paid'),
(3,6999,'Net Banking','2026-06-03','Pending'),
(4,3999,'UPI','2026-06-04','Paid'),
(5,2799,'Card','2026-06-05','Refunded'),
(6,2499,'UPI','2026-06-06','Paid'),
(7,2999,'Card','2026-06-07','Pending'),
(8,3499,'Net Banking','2026-06-08','Paid'),
(9,1499,'UPI','2026-06-09','Paid'),
(10,3299,'Card','2026-06-10','Pending');
INSERT INTO Reviews
(user_id, place_id, review_text, review_date)
VALUES
(1,1,'Amazing beach!','2026-06-11'),
(2,3,'Beautiful garden.','2026-06-12'),
(3,5,'Very peaceful place.','2026-06-13'),
(4,7,'Historic palace.','2026-06-14'),
(5,10,'Loved the beach.','2026-06-15');
INSERT INTO Ratings (user_id, place_id, rating) VALUES (1,1,5),(2,3,4),(3,5,5),(4,7,4),(5,10,5);
INSERT INTO Favorites (user_id, place_id) VALUES (1,3),(1,5),(2,1),(3,7),(4,10),(5,2);
INSERT INTO Gallery (place_id, image_url) VALUES (1,'marina.jpg'),(2,'meenakshi.jpg'),(3,'botanical.jpg'),(4,'ootylake.jpg'),(5,'kodailake.jpg'),(6,'mattupetty.jpg'),(7,'mysorepalace.jpg'),(8,'lalbagh.jpg'),(9,'charminar.jpg'),(10,'fortkochi.jpg');

SELECT * FROM Users;

SELECT * FROM Tourist_Places;

SELECT * FROM Tourist_Places
WHERE entry_fee > 30;

SELECT * FROM Hotels
ORDER BY price_per_night DESC;

SELECT * FROM Bookings
WHERE booking_status = 'Confirmed';

SELECT COUNT(*) AS Total_Users
FROM Users;

SELECT AVG(price_per_night) AS Average_Price
FROM Hotels;

SELECT MAX(price) AS Highest_Package
FROM Tour_Packages;

SELECT MIN(fare) AS Lowest_Fare
FROM Transport;

SELECT SUM(amount) AS Total_Amount
FROM Payments
WHERE payment_status='Paid';

-- joins-- 

SELECT u.full_name, b.booking_id, b.travel_date, b.booking_status
FROM Users u
INNER JOIN Bookings b
ON u.user_id = b.user_id;

SELECT tp.place_name, c.category_name
FROM Tourist_Places tp
INNER JOIN Categories c
ON tp.category_id = c.category_id;

SELECT tp.place_name, c.city_name
FROM Tourist_Places tp
INNER JOIN Cities c
ON tp.city_id = c.city_id;

SELECT c.city_name, s.state_name
FROM Cities c
INNER JOIN States s
ON c.state_id = s.state_id;

SELECT h.hotel_name, tp.place_name
FROM Hotels h
INNER JOIN Tourist_Places tp
ON h.place_id = tp.place_id;

SELECT r.restaurant_name, tp.place_name
FROM Restaurants r
INNER JOIN Tourist_Places tp
ON r.place_id = tp.place_id;

SELECT p.package_name, tp.place_name, p.price
FROM Tour_Packages p
INNER JOIN Tourist_Places tp
ON p.place_id = tp.place_id;

SELECT u.full_name, p.amount, p.payment_status
FROM Users u
INNER JOIN Bookings b
ON u.user_id = b.user_id
INNER JOIN Payments p
ON b.booking_id = p.booking_id;

SELECT u.full_name, b.booking_status
FROM Users u
LEFT JOIN Bookings b
ON u.user_id = b.user_id;

SELECT u.full_name, b.booking_status
FROM Users u
RIGHT JOIN Bookings b
ON u.user_id = b.user_id;

SELECT c.category_name, COUNT(tp.place_id) AS Total_Places
FROM Categories c
INNER JOIN Tourist_Places tp
ON c.category_id = tp.category_id
GROUP BY c.category_name;

SELECT c.category_name, COUNT(tp.place_id) AS Total_Places
FROM Categories c
INNER JOIN Tourist_Places tp
ON c.category_id = tp.category_id
GROUP BY c.category_name
HAVING COUNT(tp.place_id) > 1;

SELECT full_name
FROM Users
WHERE user_id IN (
    SELECT user_id
    FROM Bookings
    WHERE booking_status = 'Confirmed'
);

SELECT place_name, entry_fee
FROM Tourist_Places
WHERE entry_fee = (
    SELECT MAX(entry_fee)
    FROM Tourist_Places
);

SELECT hotel_name, price_per_night
FROM Hotels
WHERE price_per_night >
(
    SELECT AVG(price_per_night)
    FROM Hotels
);

SELECT package_name, price
FROM Tour_Packages
WHERE price > 3000;

CREATE VIEW Place_Details AS
SELECT tp.place_name,
       c.category_name,
       ci.city_name
FROM Tourist_Places tp
INNER JOIN Categories c
ON tp.category_id = c.category_id
INNER JOIN Cities ci
ON tp.city_id = ci.city_id;

SELECT * FROM Place_Details;

DELIMITER //

CREATE PROCEDURE GetHotels()
BEGIN
    SELECT * FROM Hotels;
END //

DELIMITER ;

CALL GetHotels();

DELIMITER //

CREATE PROCEDURE GetPlaceByCity(IN city INT)
BEGIN
    SELECT *
    FROM Tourist_Places
    WHERE city_id = city;
END //

DELIMITER ;

CALL GetPlaceByCity(4);

CREATE TABLE Booking_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    message VARCHAR(255)
);

DELIMITER //

CREATE TRIGGER booking_log_trigger
AFTER INSERT ON Bookings
FOR EACH ROW
BEGIN
    INSERT INTO Booking_Log (booking_id, message)
    VALUES (NEW.booking_id, 'New Booking Added');
END //

DELIMITER ;

INSERT INTO Bookings
(user_id, package_id, booking_date, travel_date, number_of_people, booking_status)
VALUES
(1,1,CURDATE(),'2026-08-15',2,'Confirmed');

SELECT * FROM Booking_Log;