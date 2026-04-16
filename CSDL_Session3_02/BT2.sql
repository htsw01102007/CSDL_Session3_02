-- 1. Cầu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
	ShipperID INT PRIMARY KEY AUTO_INCREMENT,
	ShipperName VARCHAR(255),
	Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LÔI 1: Hệ thống báo "Syntax Eror"
-- Hãy tìm xem dầu nháy đơn đang bị thiêu ở đâu?
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');
-- 3. DÒNG LỆNH LÔI 2: Hệ thống chạy được nhưng dữ liệu bị
-- "Kẹt" (Thiều thông tin)

-- Lỗi 1:
-- cột Phone bị NULL vì INSERT INTO SHIPPERS tất cả các cột
-- của bảng SHIPPERS nhưng VALUES ('Viettel Post') chỉ truyền
-- vào 1 giá trị 

-- Lỗi 2:
-- INSERT INTO SHIPPERS truyền lần lượt vào ShipperID, ShipperName, Phone
-- Nên VALUES ('Viettel Post') đang truyền vào sai vị trí

INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0987665567');