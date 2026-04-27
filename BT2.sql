CREATE DATABASE  Session5;
USE Session5;
-- Tạo lại bảng với cột created_at để lưu thời gian gia nhập
CREATE TABLE Restaurants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(255),
    created_at DATETIME
);

INSERT INTO Restaurants (restaurant_name, created_at) VALUES 
('Quán Cũ Năm Ngoái', '2023-01-01 10:00:00'),
('Tiệm Bánh 2024', '2024-05-20 08:30:00'),
('Cơm Tấm 2025', '2025-12-15 11:00:00'),
('Phở Gia Truyền', '2026-04-01 09:00:00'),
('Bún Chả Hà Nội', '2026-04-10 14:20:00'),
('Trà Sữa Mới 1', '2026-04-25 15:00:00'),
('Buffet Mới 2', '2026-04-26 10:00:00'),
('Lẩu Băng Chuyền Mới Nhất', '2026-04-27 19:00:00');

-- ==========================================================================
-- BÀI TẬP: SỬA LỖI MODULE "TOP 5 QUÁN MỚI LÊN SÀN"
-- ==========================================================================

-- 1. ĐOẠN CODE SQL CỦA FRESHER (CÓ LỖI)
-- SELECT restaurant_name, created_at
-- FROM Restaurants
-- LIMIT 5;

-- 2. PHÂN TÍCH LỖI HỔNG KIẾN TRÚC
/*
- Nguyên nhân: Cơ sở dữ liệu quan hệ (RDBMS) không cam kết thứ tự mặc định cho dữ liệu trả về[cite: 121]. 
- Vấn đề: Khi sử dụng LIMIT mà không có mệnh đề ORDER BY, hệ thống sẽ lấy 5 dòng ngẫu nhiên dựa trên 
  cách nó quét ổ cứng tại thời điểm đó[cite: 63, 122]. 
- Hậu quả: Danh sách "Top 5 quán mới" bị hiển thị lộn xộn, bao gồm cả những quán cũ từ năm ngoái, 
  không đúng với yêu cầu nghiệp vụ của Product Owner[cite: 59, 122].
*/

-- 3. CÂU LỆNH SQL ĐÃ SỬA LỖI (VÁ LỖI)
-- Sử dụng ORDER BY dựa trên cột created_at với kiểu DESC (giảm dần) để đưa quán mới nhất lên đầu[cite: 72, 80].
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;

-- GIẢI THÍCH: 
-- - ORDER BY created_at DESC: Sắp xếp thời gian từ gần nhất đến xa nhất[cite: 72].
-- - LIMIT 5: Sau khi đã có thứ tự chuẩn, chúng ta chỉ lấy 5 kết quả đầu tiên[cite: 80, 87].
-- - Kết quả: Luôn cố định 5 quán mới nhất mỗi khi khách hàng refresh App[cite: 81].
