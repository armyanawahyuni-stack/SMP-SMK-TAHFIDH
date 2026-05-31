-- 1. Tabel Pengguna (Guru / Admin)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_lengkap VARCHAR(150),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    role ENUM('Admin', 'Guru SMP', 'Guru SMK')
);

-- 2. Tabel Jurnal Guru & Kelas
CREATE TABLE jurnal_harian (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tanggal DATE,
    id_guru INT,
    kelas VARCHAR(50),
    materi_diajarkan TEXT,
    catatan_kejadian TEXT,
    FOREIGN KEY (id_guru) REFERENCES users(id)
);

-- 3. Tabel Siswa
CREATE TABLE siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nisn VARCHAR(20) UNIQUE,
    nama_siswa VARCHAR(150),
    tingkat ENUM('SMP', 'SMK'),
    kelas VARCHAR(50)
);

-- 4. Tabel Nilai & Asesmen
CREATE TABLE nilai_asesmen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    mata_pelajaran VARCHAR(100),
    nilai_pengetahuan INT, -- Nilai Tugas/Harian
    nilai_ats INT,         -- Asesmen Tengah Semester
    nilai_aas INT,         -- Asesmen Akhir Semester
    nilai_akhir INT,       -- Hasil kalkulasi otomatis
    FOREIGN KEY (id_siswa) REFERENCES siswa(id)
);