CREATE DATABASE IF NOT EXISTS inventaris_lsp;
USE inventaris_lsp;

DROP TABLE IF EXISTS produk;

CREATE TABLE produk (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_produk VARCHAR(20) NOT NULL UNIQUE,
    nama_produk VARCHAR(100) NOT NULL,
    kategori VARCHAR(50) NOT NULL,
    harga DECIMAL(12,2) NOT NULL,
    stok INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO produk (kode_produk, nama_produk, kategori, harga, stok) VALUES
('P001', 'Pulpen', 'Alat Tulis', 3000, 50),
('P002', 'Buku Tulis', 'Alat Tulis', 5000, 30),
('P003', 'Mouse', 'Elektronik', 75000, 10),
('P004', 'Keyboard', 'Elektronik', 150000, 8),
('P005', 'Kertas A4', 'Alat Kantor', 45000, 25),
('P006', 'Flashdisk', 'Elektronik', 85000, 12);
