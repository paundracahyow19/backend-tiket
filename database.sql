-- Create Database
CREATE DATABASE IF NOT EXISTS paundra_ekspres;
USE paundra_ekspres;

-- Table users
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- Table kereta
CREATE TABLE IF NOT EXISTS kereta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_kereta VARCHAR(100) NOT NULL,
    asal VARCHAR(100) NOT NULL,
    tujuan VARCHAR(100) NOT NULL,
    jam_berangkat TIME NOT NULL,
    jam_tiba TIME NOT NULL,
    harga DECIMAL(10, 2) NOT NULL
);

-- Table tiket
CREATE TABLE IF NOT EXISTS tiket (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    kereta_id INT,
    tanggal DATE NOT NULL,
    jumlah_penumpang INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (kereta_id) REFERENCES kereta(id) ON DELETE CASCADE
);

-- Dummy Data for users
INSERT INTO users (nama, email, password) VALUES 
('Rahman', 'rahman@example.com', 'password123'),
('Budi', 'budi@example.com', 'budi123');

-- Dummy Data for kereta
INSERT INTO kereta (nama_kereta, asal, tujuan, jam_berangkat, jam_tiba, harga) VALUES 
('Paundra Ekspres Gold', 'Surabaya', 'Jakarta', '08:00:00', '16:00:00', 500000),
('Paundra Ekspres Silver', 'Bandung', 'Jogja', '10:00:00', '15:00:00', 350000),
('Paundra Ekspres Bronze', 'Semarang', 'Solo', '07:00:00', '08:30:00', 100000);

-- Dummy Data for tiket
INSERT INTO tiket (user_id, kereta_id, tanggal, jumlah_penumpang) VALUES 
(1, 1, '2026-05-15', 2),
(2, 2, '2026-05-16', 1);
