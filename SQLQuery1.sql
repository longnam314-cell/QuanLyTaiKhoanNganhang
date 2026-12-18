-- ============================================================
-- CƠ SỞ DỮ LIỆU: HỆ THỐNG QUẢN LÝ TÀI KHOẢN NGÂN HÀNG
-- ============================================================

CREATE DATABASE IF NOT EXISTS QuanLyTaiKhoanNganHang
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE QuanLyTaiKhoanNganHang;


-- 1. CHI NHÁNH

CREATE TABLE CHI_NHANH (
    MaCN            VARCHAR(10) PRIMARY KEY,
    TenChiNhanh     NVARCHAR(100) NOT NULL,
    DiaChi          NVARCHAR(255),
    SoDienThoai     VARCHAR(15)
);

-- ============================================================
-- 2. LOẠI TÀI KHOẢN
-- ============================================================
CREATE TABLE LOAI_TAI_KHOAN (
    MaLoai          VARCHAR(10) PRIMARY KEY,
    TenLoai         NVARCHAR(50) NOT NULL,          -- Thanh toán / Tiết kiệm / Vay...
    LaiSuat         DECIMAL(5,2) DEFAULT 0,         -- % lãi suất
    MoTa            NVARCHAR(255)
);

-- ============================================================
-- 3. NHÂN VIÊN
-- ============================================================
CREATE TABLE NHAN_VIEN (
    MaNV            VARCHAR(10) PRIMARY KEY,
    HoTen           NVARCHAR(100) NOT NULL,
    ChucVu          NVARCHAR(50),                   -- Giao dịch viên / Kiểm soát viên...
    SoDienThoai     VARCHAR(15),
    MaCN            VARCHAR(10),
    CONSTRAINT FK_NV_CN FOREIGN KEY (MaCN) REFERENCES CHI_NHANH(MaCN)
);

-- ============================================================
-- 4. KHÁCH HÀNG
-- ============================================================
CREATE TABLE KHACH_HANG (
    MaKH            VARCHAR(10) PRIMARY KEY,
    HoTen           NVARCHAR(100) NOT NULL,
    CMND_CCCD       VARCHAR(20) UNIQUE,
    NgaySinh        DATE,
    DiaChi          NVARCHAR(255),
    SoDienThoai     VARCHAR(15),
    Email           VARCHAR(100)
);

-- ============================================================
-- 5. TÀI KHOẢN
-- ============================================================
CREATE TABLE TAI_KHOAN (
    SoTaiKhoan      VARCHAR(20) PRIMARY KEY,
    SoDu            DECIMAL(18,2) DEFAULT 0,
    NgayMo          DATE,
    TrangThai       NVARCHAR(20) DEFAULT N'Đang hoạt động',  -- Đang hoạt động / Đã khóa / Đã đóng
    MaKH            VARCHAR(10) NOT NULL,
    MaLoai          VARCHAR(10) NOT NULL,
    MaCN            VARCHAR(10) NOT NULL,
    CONSTRAINT FK_TK_KH   FOREIGN KEY (MaKH)   REFERENCES KHACH_HANG(MaKH),
    CONSTRAINT FK_TK_LOAI FOREIGN KEY (MaLoai) REFERENCES LOAI_TAI_KHOAN(MaLoai),
    CONSTRAINT FK_TK_CN   FOREIGN KEY (MaCN)   REFERENCES CHI_NHANH(MaCN)
);

-- ============================================================
-- 6. GIAO DỊCH
-- ============================================================
CREATE TABLE GIAO_DICH (
    MaGD            INT AUTO_INCREMENT PRIMARY KEY,
    SoTien          DECIMAL(18,2) NOT NULL,
    LoaiGD          NVARCHAR(30) NOT NULL,          -- Nạp tiền / Rút tiền / Chuyển khoản / Thanh toán...
    ThoiGian        DATETIME DEFAULT CURRENT_TIMESTAMP,
    NoiDung         NVARCHAR(255),
    SoTaiKhoan      VARCHAR(20) NOT NULL,
    MaNV            VARCHAR(10),                    -- Nhân viên thực hiện (có thể NULL nếu giao dịch online)
    CONSTRAINT FK_GD_TK FOREIGN KEY (SoTaiKhoan) REFERENCES TAI_KHOAN(SoTaiKhoan),
    CONSTRAINT FK_GD_NV FOREIGN KEY (MaNV) REFERENCES NHAN_VIEN(MaNV)
);

-- ============================================================
-- DỮ LIỆU MẪU
-- ============================================================

-- Chi nhánh
INSERT INTO CHI_NHANH (MaCN, TenChiNhanh, DiaChi, SoDienThoai) VALUES
('CN01', N'Chi nhánh Hà Nội', N'123 Đường Láng, Đống Đa, Hà Nội', '0241234567'),
('CN02', N'Chi nhánh TP.HCM', N'456 Nguyễn Huệ, Q.1, TP.HCM', '0281234567'),
('CN03', N'Chi nhánh Đà Nẵng', N'78 Bạch Đằng, Hải Châu, Đà Nẵng', '0236123456');

-- Loại tài khoản
INSERT INTO LOAI_TAI_KHOAN (MaLoai, TenLoai, LaiSuat, MoTa) VALUES
('L01', N'Tài khoản Thanh toán', 0.10, N'Tài khoản giao dịch hàng ngày'),
('L02', N'Tài khoản Tiết kiệm', 5.50, N'Tài khoản gửi tiết kiệm có kỳ hạn'),
('L03', N'Tài khoản Vay', 8.00, N'Tài khoản vay vốn');

-- Nhân viên
INSERT INTO NHAN_VIEN (MaNV, HoTen, ChucVu, SoDienThoai, MaCN) VALUES
('NV01', N'Nguyễn Văn An', N'Giao dịch viên', '0901234567', 'CN01'),
('NV02', N'Trần Thị Bình', N'Kiểm soát viên', '0912345678', 'CN01'),
('NV03', N'Lê Văn Cường', N'Giao dịch viên', '0923456789', 'CN02');

-- Khách hàng
INSERT INTO KHACH_HANG (MaKH, HoTen, CMND_CCCD, NgaySinh, DiaChi, SoDienThoai, Email) VALUES
('KH01', N'Phạm Minh Đức', '001234567890', '1995-05-15', N'Hà Nội', '0934567890', 'ducpm@email.com'),
('KH02', N'Hoàng Thị Em', '001234567891', '1998-08-20', N'TP.HCM', '0945678901', 'emht@email.com'),
('KH03', N'Vũ Văn Phong', '001234567892', '1990-12-01', N'Đà Nẵng', '0956789012', 'phongvv@email.com');

-- Tài khoản
INSERT INTO TAI_KHOAN (SoTaiKhoan, SoDu, NgayMo, TrangThai, MaKH, MaLoai, MaCN) VALUES
('1900123456789', 15000000, '2023-01-15', N'Đang hoạt động', 'KH01', 'L01', 'CN01'),
('1900123456790', 50000000, '2023-03-20', N'Đang hoạt động', 'KH01', 'L02', 'CN01'),
('1900987654321', 8500000,  '2022-11-10', N'Đang hoạt động', 'KH02', 'L01', 'CN02'),
('1900111222333', 2000000,  '2024-02-01', N'Đang hoạt động', 'KH03', 'L01', 'CN03');

-- Giao dịch
INSERT INTO GIAO_DICH (SoTien, LoaiGD, ThoiGian, NoiDung, SoTaiKhoan, MaNV) VALUES
(2000000, N'Nạp tiền', '2024-12-01 09:30:00', N'Nạp tiền mặt tại quầy', '1900123456789', 'NV01'),
(500000,  N'Rút tiền', '2024-12-05 14:15:00', N'Rút tiền ATM', '1900123456789', NULL),
(1000000, N'Chuyển khoản', '2024-12-10 11:00:00', N'Chuyển cho Hoàng Thị Em', '1900123456789', 'NV01'),
(3000000, N'Nạp tiền', '2024-12-12 16:45:00', N'Nạp lương', '1900987654321', 'NV03');

