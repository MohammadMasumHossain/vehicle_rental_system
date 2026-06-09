# Vehicle Rental System Database

## Project Overview

The Vehicle Rental System is a PostgreSQL database project designed to manage vehicle rental operations. The system stores information about users, vehicles, and bookings while maintaining relationships through primary keys and foreign keys.

This project demonstrates:

- Database design using ERD
- One-to-Many and Many-to-One relationships
- Primary Key and Foreign Key constraints
- SQL queries using JOIN, NOT EXISTS, WHERE, GROUP BY, and HAVING

---

## Database Tables

### Users

Stores information about system users.

| Column | Type |
|----------|----------|
| user_id | SERIAL PRIMARY KEY |
| name | VARCHAR(100) |
| email | VARCHAR(100) UNIQUE |
| password | VARCHAR(255) |
| phone | VARCHAR(20) |
| role | Admin / Customer |

### Vehicles

Stores information about available vehicles.

| Column | Type |
|----------|----------|
| vehicle_id | SERIAL PRIMARY KEY |
| name | VARCHAR(100) |
| type | car / bike / truck |
| model | VARCHAR(50) |
| registration_number | UNIQUE |
| rental_price | DECIMAL(10,2) |
| status | available / rented / maintenance |

### Bookings

Stores rental booking information.

| Column | Type |
|----------|----------|
| booking_id | SERIAL PRIMARY KEY |
| user_id | Foreign Key |
| vehicle_id | Foreign Key |
| start_date | DATE |
| end_date | DATE |
| status | pending / confirmed / completed / cancelled |
| total_cost | DECIMAL(10,2) |

---

## Relationships

### Users → Bookings

One user can make multiple bookings.

### Vehicles ← Bookings

One vehicle can have multiple bookings.

### Foreign Keys

- Bookings.user_id references Users.user_id
- Bookings.vehicle_id references Vehicles.vehicle_id

---

## SQL Queries

### Query 1: INNER JOIN

Retrieve booking information along with customer name and vehicle name.

```sql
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
```

### Query 2: NOT EXISTS

Find all vehicles that have never been booked.

```sql
SELECT *
FROM Vehicles
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings
    WHERE Bookings.vehicle_id = Vehicles.vehicle_id
);
```

### Query 3: WHERE

Retrieve all available vehicles of type car.

```sql
SELECT *
FROM Vehicles
WHERE type = 'car'
AND status = 'available';
```

### Query 4: GROUP BY and HAVING

Find vehicles that have more than two bookings.

```sql
SELECT
    Vehicles.name,
    COUNT(Bookings.booking_id)
FROM Vehicles
INNER JOIN Bookings
    ON Vehicles.vehicle_id = Bookings.vehicle_id
GROUP BY Vehicles.vehicle_id, Vehicles.name
HAVING COUNT(Bookings.booking_id) > 2;
```

---



Contains:
- Query 1 (JOIN)
- Query 2 (NOT EXISTS)
- Query 3 (WHERE)
- Query 4 (GROUP BY and HAVING)
