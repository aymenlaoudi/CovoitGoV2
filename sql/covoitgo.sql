CREATE DATABASE covoigoV2;
USE covoigoV2;


DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS users;

CREATE TABLE users(
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL,
    phone VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    type ENUM ('Passager','Conducteur') NOT NULL DEFAULT 'Passager'
    );

CREATE TABLE trips(
    id_trip INT AUTO_INCREMENT PRIMARY KEY,
    driver_id INT NOT NULL,
    departure VARCHAR(50) NOT NULL,
    destination VARCHAR(50) NOT NULL,
    date DATE NOT NULL,
    depart_time VARCHAR(10) NOT NULL,
    price DECIMAL NOT NULL,
    available_seats INT NOT NULL ,
    FOREIGN KEY (driver_id) REFERENCES users(id_user) ON DELETE CASCADE
    );

CREATE TABLE reservations ( 
    id_reservation INT AUTO_INCREMENT PRIMARY KEY, 
    user_id INT NOT NULL,
    trip_id INT NOT NULL,
    status ENUM ('pending','confirmed','cancelled') DEFAULT 'pending',
    date DATE NOT NULL , FOREIGN KEY (user_id) REFERENCES users(id_user) ON DELETE CASCADE ,
    FOREIGN KEY (trip_id) REFERENCES trips(id_trip) ON DELETE CASCADE
    );

CREATE TABLE reviews (
    id_review INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    comment TEXT,
    created_at TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id_reservation) ON DELETE CASCADE
    );


-- 5 USERS
INSERT INTO users (name, email, phone, password, type) VALUES
('Khalid',    'khalid@gmail.com',    '0612441821', '123456', 'Conducteur'),
('Salah', 'yassine@gmail.com', '0698706543', '123456', 'Passager'),
('Amine',   'amine@gmail.com',   '0610876213', '123456', 'Conducteur'),
('Fatima',  'fatima@gmail.com',  '0698002726', '123456', 'Passager'),
('Omar',    'omar@gmail.com',    '0653467892', '123456', 'Passager');

-- 6 TRIPS (driver_id: 1=Sara, 3=Amine)
INSERT INTO trips (driver_id, departure, destination, date, depart_time, price, available_seats) VALUES
(1, 'Casablanca', 'Rabat',      '2025-06-10', '08:00', 50.00,  3),
(1, 'Rabat',      'Tanger',     '2025-06-12', '09:30', 80.00,  4),
(3, 'Casablanca', 'Marrakech',  '2025-06-15', '07:00', 120.00, 2),
(3, 'Marrakech',  'Agadir',     '2025-06-18', '10:00', 90.00,  3),
(3, 'Fes',        'Meknes',     '2025-06-20', '14:00', 40.00,  4),
(1, 'Rabat',      'Casablanca', '2025-06-22', '16:00', 50.00,  3);

-- 8 RESERVATIONS (passengers: 2=Yassine, 4=Fatima, 5=Omar)
INSERT INTO reservations (user_id, trip_id, status, date) VALUES
(2, 1, 'confirmed', '2025-06-01'),
(4, 1, 'pending',   '2025-06-01'),
(5, 2, 'confirmed', '2025-06-02'),
(2, 3, 'confirmed', '2025-06-03'),
(4, 4, 'pending',   '2025-06-04'),
(5, 5, 'confirmed', '2025-06-05'),
(2, 5, 'cancelled', '2025-06-05'),
(4, 6, 'confirmed', '2025-06-06');

-- 3 REVIEWS
INSERT INTO reviews (reservation_id, comment, created_at) VALUES
(1,'Super conducteur, ponctuel.', '2026-12-15 10:30:00'),
(3,'Bon trajet, voiture propre.', '2026-12-20 09:45:00'),
(4,'Tres bien, je recommande.', '2026-12-21 22:12:00');