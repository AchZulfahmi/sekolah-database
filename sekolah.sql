CREATE DATABASE sekolah;

-- Tabel siswa
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

-- Tabel nilai
CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id),
    mata_pelajaran VARCHAR(100),
    nilai INT
);


INSERT INTO siswa (nama, umur, jurusan)
VALUES 
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'Bahasa'),
('Eko', 16, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai)
VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 90),
(2, 'Ekonomi', 88),
(3, 'Kimia', 75),
(4, 'Bahasa Inggris', 95),
(5, 'Sosiologi', 80);


-- Menampilkan semua siswa
SELECT * FROM siswa;

-- Menampilkan siswa jurusan IPA
SELECT * FROM siswa WHERE jurusan = 'IPA';

-- Menampilkan rata-rata nilai per siswa
SELECT siswa.nama, AVG(nilai.nilai) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama;


-- Mengubah jurusan salah satu siswa
UPDATE siswa SET jurusan = 'Bahasa' WHERE id = 2;

-- Menghapus salah satu data nilai
DELETE FROM nilai WHERE id = 3;
