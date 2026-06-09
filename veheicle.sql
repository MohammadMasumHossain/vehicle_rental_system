CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('Admin', 'Customer'))
);
CREATE TABLE Vehicles (
    vehicle_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
    model VARCHAR(50) NOT NULL,
    registration_number VARCHAR(50) UNIQUE NOT NULL,
    rental_price DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('available', 'rented', 'maintenance'))
);
CREATE TABLE Bookings (
    booking_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled')),
    total_cost DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES Users(user_id),

    CONSTRAINT fk_vehicle
        FOREIGN KEY (vehicle_id)
        REFERENCES Vehicles(vehicle_id)
);


-- 1. join
 SELECT
    Bookings.booking_id,
    Users.name,
    Vehicles.name,
    Bookings.start_date,
    Bookings.end_date,
    Bookings.status
FROM Bookings
INNER JOIN Users
    ON Bookings.user_id = Users.user_id
INNER JOIN Vehicles
    ON Bookings.vehicle_id = Vehicles.vehicle_id;

-- 2. EXISTS
SELECT *
FROM Vehicles
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings
    WHERE Bookings.vehicle_id = Vehicles.vehicle_id
);


-- 3.WHERE

SELECT *
FROM Vehicles
WHERE type = 'car'
AND status = 'available';

-- 4.  GROUP BY and HAVING
SELECT
    Vehicles.name,
    COUNT(Bookings.booking_id)
FROM Vehicles
INNER JOIN Bookings
    ON Vehicles.vehicle_id = Bookings.vehicle_id
GROUP BY Vehicles.vehicle_id, Vehicles.name
HAVING COUNT(Bookings.booking_id) > 2;