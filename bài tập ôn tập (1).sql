create database QuanLyKhachSan;
use QuanLyKhachSan;

create table Phong (
MaPhong varchar(10) Primary Key,
SoPhong varchar(10),
LoaiPhong varchar(50),
GiaMoiDem DECIMAL(10,2),
Tang INT
);

create table KhachHang (
MaKhachHang varchar(10) Primary Key,
HoTen varchar(150) Not NUll,
Email varchar(255) UNIQUE,
SoDienThoai varchar(15) UNIQUE,
NgaySinh DATE
);

create table DatPhong (
MaDatPhong INT AUTO_INCREMENT Primary Key,
MaKhachHang VARCHAR(10),
MaPhong vARCHAR(10),
NgayNhanPhong DATE,
NgayTraPhong DATE,
TrangThaiDatPhong ENUM('DaXacNhan', 'DaHuy', 'DaHoanThanh'),
CONSTRAINT fk_datphong_khachhang 
FOREIGN KEY (MaKhachHang) REFERENCES KhachHang(MaKhachHang),

CONSTRAINT fk_datphong_phong
FOREIGN KEY (MaPhong) REFERENCES Phong(MaPhong)
);

create table HoaDon (
MaHoaDon INT AUTO_INCREMENT Primary Key,
MaDatPhong INT,
PhuongThucThanhToan ENUM('TheTinDung', 'TienMat', 'ChuyenKhoan'),
TongTien decimal(10,2),
NgayThanhToan DATE,
TrangThaiThanhToan ENUM('DaThanhToan', 'ChuaThanhToan', 'DaHoanTien'),
Constraint fk_HoaDon_DatPhong
Foreign KEy (MaDatPhong) References DatPhong(MaDatPhong)
);

Alter table KhachHang
ADD GioiTinh Enum('Nam', 'Nữ', 'Khác');

alter table DatPhong
add SoLuongKhach INT NOT NULL Default 1; 

alter table Phong
modify GiaMoiDem decimal(10,2);  

ALTER TABLE Phong
ADD CONSTRAINT chk_giamoidem CHECK (GiaMoiDem >= 0)

INSERT INTO KhachHang (MaKhachHang, HoTen, Email, SoDienThoai, NgaySinh, GioiTinh) 
VALUES 
('KH001', 'Nguyễn Văn An', 'an.nguyen@test.com', '0987654321', '1990-01-01', 'Nam'),
('KH002', 'Trần Thị Bích', 'bich.tran@test.com', '0987654322', '1992-05-05', 'Nữ'),
('KH003', 'Lê Văn Cường', 'cuong.le@test.com', '0987654323', '1985-08-15', 'Nam'),
('KH004', 'Phạm Thị Dung', 'dung.pham@test.com', '0987654324', '1995-12-20', 'Nữ'),
('KH005', 'Hoàng Văn Em', 'em.hoang@test.com', '0987654325', '2000-02-28', 'Nam');

INSERT INTO Phong (MaPhong, SoPhong, LoaiPhong, GiaMoiDem, Tang) VALUES 
('P101', '101', 'Tiêu chuẩn', 500.00, 1),
('P102', '102', 'Tiêu chuẩn', 500.00, 1),
('P201', '201', 'Cao cấp', 1000.00, 2),
('P202', '202', 'Cao cấp', 1000.00, 2),
('P301', '301', 'Suite', 2000.00, 3); 

INSERT INTO DatPhong (MaDatPhong, MaKhachHang, MaPhong, NgayNhanPhong, NgayTraPhong, TrangThaiDatPhong, SoLuongKhach) VALUES
(1, 'KH001', 'P101', '2025-06-01', '2025-06-03', 'DaXacNhan', 1),
(2, 'KH002', 'P201', '2025-06-02', '2025-06-05', 'DaHuy', 2),
(3, 'KH003', 'P301', '2025-06-04', '2025-06-06', 'DaHoanThanh', 2),
(4, 'KH004', 'P102', '2025-06-05', '2025-06-07', 'DaXacNhan', 1),
(5, 'KH005', 'P202', '2025-06-01', '2025-06-02', 'DaHoanThanh', 1),
(6, 'KH001', 'P201', '2025-07-01', '2025-07-05', 'DaXacNhan', 2),
(7, 'KH002', 'P101', '2025-07-02', '2025-07-03', 'DaXacNhan', 1),
(8, 'KH003', 'P202', '2025-07-10', '2025-07-12', 'DaHuy', 2);

INSERT INTO HoaDon (MaHoaDon, MaDatPhong, PhuongThucThanhToan, TongTien, NgayThanhToan, TrangThaiThanhToan) VALUES 
(1, 1, 'TheTinDung', 1000.00, '2025-06-01', 'DaThanhToan'),
(2, 2, 'ChuyenKhoan', 0.00, '2025-06-02', 'DaHoanTien'),
(3, 3, 'TienMat', 4000.00, '2025-06-06', 'DaThanhToan'),
(4, 4, 'TheTinDung', 1000.00, '2025-05-05', 'ChuaThanhToan'),
(5, 5, 'TienMat', 1000.00, '2025-06-02', 'DaThanhToan'),
(6, 6, 'TheTinDung', 4000.00, '2025-07-01', 'DaThanhToan'),
(7, 8, 'ChuyenKhoan', 500.00, '2025-07-10', 'ChuaThanhToan');

-- Cập nhật TrangThaiThanhToan thành "DaThanhToan" cho các hóa đơn có TongTien > 2000 VÀ PhuongThucThanhToan là "ChuyenKhoan".
UPDATE hoadon
SET TrangThaiThanhToan = 'DaThanhToan'
Where TongTien > 2000
AND PhuongThucThanhToan = 'Chuyenkhoan';

-- Cập nhật TrangThaiThanhToan thành "ChuaThanhToan" cho các hóa đơn có PhuongThucThanhToan là "TienMat" VÀ TongTien < 500.
update hoadon
SET TrangThaiThanhToan = 'ChuaThanhToan'
where PhuongThucThanhToan = 'TienMat'
AND TongTien < 500;

-- Thử thách: Chỉ thực hiện các cập nhật trên cho những hóa đơn có NgayThanhToan trước ngày hiện tại (CURRENT_DATE).
UPDATE HoaDon
SET TrangThaiThanhToan = 'DaThanhToan'
WHERE TongTien > 2000
AND PhuongThucThanhToan = 'ChuyenKhoan'
AND NgayThanhToan < CURRENT_DATE;

UPDATE HoaDon
SET TrangThaiThanhToan = 'ChuaThanhToan'
WHERE PhuongThucThanhToan = 'TienMat'
AND TongTien < 500
AND NgayThanhToan < CURRENT_DATE;

-- Viết câu lệnh DELETE để xóa tất cả các bản ghi trong bảng HoaDon có 
-- TrangThaiThanhToan là "DaHoanTien" VÀ PhuongThucThanhToan là "ChuyenKhoan".

DELETE FROM hoadon
WHERE TrangThaiThanhToan = 'DaHoanTien'
AND PhuongThucThanhToan = 'ChuyenKhoan'; 

-- Lấy danh sách 5 khách hàng lớn tuổi nhất (sắp xếp theo ngày sinh tăng dần), hiển thị 
-- các thông tin: MaKhachHang, HoTen, Email, NgaySinh, GioiTinh.
select MaKhachHang, HoTen, Email, NgaySinh, GioiTinh from khachhang
order by NgaySinh ASC
limit 5; 

-- Lấy thông tin tất cả các phòng (MaPhong, LoaiPhong, GiaMoiDem, Tang), sắp xếp theo giá mỗi đêm giảm dần.
select MaPhong, LoaiPhong, GiaMoiDem, Tang from phong
order by GiaMoiDem DESC;

-- Lấy danh sách khách hàng (MaKhachHang, HoTen) và thông tin phòng họ đã đặt (SoPhong, LoaiPhong) với 
-- trạng thái đặt phòng (TrangThaiDatPhong) là "DaHuy".

select k.MaKhachHang, k.HoTen, p.SoPhong, p.LoaiPhong, d.TrangThaiDatPhong
from datphong d 
inner join khachhang k 
on d.MaKhachHang = k. MaKhachHang
JOIN Phong p ON d.MaPhong = p. MaPhong
where d. TrangThaiDatPhong = 'DaHuy';


-- Lấy danh sách các đơn đặt phòng (MaDatPhong, HoTen của khách hàng, LoaiPhong của phòng, SoLuongKhach) có trạng 
-- thái là "DaXacNhan", sắp xếp theo số lượng khách giảm dần.

select d.MaDatPhong, k.HoTen, p.LoaiPhong, d.SoLuongKhach
from datphong d
join khachhang k on d. MaKhachHang = k.MaKhachHang 
join phong p on d. MaPhong = p. MaPhong
where TrangThaiDatPhong = 'DaXacNhan'
order by SoLuongKhach DESC; 


-- Lấy danh sách khách hàng (HoTen, SoPhong, NgayNhanPhong) cho các đơn đặt phòng 
-- có SoLuongKhach >= 2, sắp xếp theo tên khách hàng (A-Z).

select k.HoTen, p.SoPhong, d.NgayNhanPhong 
from datphong d
join khachhang k on d.MaKhachHang = k.MaKhachHang
join phong p on d.MaPhong = p.MaPhong
where SoLuongKhach >= 2
order by HoTen ASC; 


-- Lấy danh sách các khách hàng (HoTen, SoDienThoai, Email) đã đặt phòng cho 
-- ít nhất 2 người và có trạng thái hóa đơn là 'ChuaThanhToan'.
select k.HoTen, k.SoDienThoai, k.Email
from datphong d
join khachhang k on k.MaKhachHang = d.MaKhachHang
join hoadon h on h.MaDatPhong = d.MaDatPhong 
where d.SoLuongKhach >= 2
AND TrangThaiThanhToan = 'ChuaThanhToan'; 

-- Lấy danh sách khách hàng và tổng số tiền họ đã thanh toán thành công (trạng thái 'DaThanhToan'). 
-- Hiển thị HoTen và TongTienDaThanhToan.
select k.HoTen, sum(h.TongTien) as TongTienDaThanhToan
from datphong d
join khachhang k on k.MaKhachHang = d.MaKhachHang
join hoadon h on h.MaDatPhong = d.MaDatPhong
where h.TrangThaiThanhToan = 'DaThanhToan'
group by k.HoTen; 

-- Lấy danh sách 3 đơn đặt phòng đầu tiên có SoLuongKhach > 1, sắp xếp theo ngày nhận phòng (NgayNhanPhong) tăng dần.
select k.HoTen, d.NgayNhanPhong
from datphong d
join khachhang k on k.MaKhachHang = d.MaKhachHang
where d.SoLuongKhach > 1
order by NgayNhanPhong ASC; 

Lấy thông tin về loại phòng (LoaiPhong) được đặt nhiều nhất.
select k.HoTen ,p.LoaiPhong
from datphong d
join khachhang k on k.MaKhachHang = d.MaKhachHang
join phong p on p.MaPhong = d.MaPhong
order by LoaiPhong DESC
limit 1;

Lấy danh sách các khách hàng sinh trước năm 1995 và đã có ít nhất một hóa đơn với trạng thái "DaThanhToan".
SELECT DISTINCT 
k.HoTen,
k.MaKhachHang,
k.NgaySinh,
k.Email
FROM KhachHang k
INNER JOIN DatPhong d ON k.MaKhachHang = d.MaKhachHang
INNER JOIN HoaDon h ON d.MaDatPhong = h.MaDatPhong
WHERE k.NgaySinh < '1995-01-01'
AND h.TrangThaiThanhToan = 'DaThanhToan';




