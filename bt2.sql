CREATE DATABASE Booking;
USE Booking ;

CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Phòng Đơn Standard', 500000),
(1, 'Phòng Đôi Superior', 800000),
(2, 'Phòng Vip', 200000),
(2, 'Phòng Gia Đình', 1200000);
SELECT 
    hotel_id, 
    MIN(price_per_night) AS min_price
FROM 
    Rooms
GROUP BY 
    hotel_id;