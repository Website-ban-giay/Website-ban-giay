Create DATABASE if not EXISTS shop_giay;
Use shop_giay;

CREATE table tai_khoan (
    id INT Auto_increment PRIMARY KEY,
    ten_dang_nhap Varchar(50) not NULL,
    mat_khau VARCHAR(255) not NULL,
    email VARCHAR(100) not Null,
    Vai_tro Enum('nguoi_dung', 'admin') DEFAULT 'nguoi_dung'
);
 Create TABLE danh_muc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_danh_muc VARCHAR(255)
 );

 CREATE table san_pham (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_san_pham VARCHAR(255) not NULL,
    gia DECIMAL(10,2) not Null,
    hinh_anh VARCHAR(255),
    mo_ta TEXT,
    id_danh_muc INT,
    Foreign Key (id_danh_muc) REFERENCES danh_muc(id)
 );

CREATE TABLE don_hang (
     id INT AUTO_INCREMENT PRIMARY KEY,
     id_nguoi_dung INT,
     ngay_dat DATETIME DEFAULT CURRENT_TIMESTAMP,
     tong_tien DECIMAL(10,2),
     Foreign Key (id_nguoi_dung) REFERENCES tai_khoan(id)
);

CREATE TABLE chi_tiet_don_hang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_don_hang INT,
    id_san_pham INT,
    so_luong INT,
    gia DECIMAL(10,2),
    Foreign Key (id_don_hang) REFERENCES don_hang(id),
    Foreign Key (id_san_pham) REFERENCES san_pham(id)
);

