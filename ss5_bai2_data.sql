create database bai2ss5;
use bai2ss5;

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2,1) CHECK (rating >= 0 AND rating <= 5),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
INSERT INTO restaurants (restaurant_name, address, district, rating, created_at) VALUES
('Nhà hàng A', '12 Nguyễn Huệ', 'Quận 1', 4.5, '2026-04-19 10:00:00'),
('Quán ăn B', '45 Lê Lợi', 'Quận 1', 3.8, '2026-04-18 09:00:00'),
('Nhà hàng C', '78 Trần Hưng Đạo', 'Quận 3', 4.2, '2026-04-17 08:30:00'),
('Quán ăn D', '22 Võ Văn Tần', 'Quận 3', 4.8, '2026-04-16 12:00:00'),
('Nhà hàng E', '90 Điện Biên Phủ', 'Quận 2', 4.6, '2026-04-15 14:20:00'),
('Quán ăn F', '11 Hai Bà Trưng', 'Quận 1', 4.1, '2026-04-14 11:10:00'),
('Nhà hàng G', '33 Cách Mạng Tháng 8', 'Quận 3', 3.9, '2026-04-13 16:45:00'),
('Quán ăn H', '55 Pasteur', 'Quận 1', 4.7, '2025-12-01 10:00:00'),
('Nhà hàng I', '66 Nam Kỳ Khởi Nghĩa', 'Quận 3', 4.3, '2025-10-10 09:00:00'),
('Quán ăn J', '77 Lý Tự Trọng', 'Quận 1', 4.0, '2025-08-20 08:00:00');

SELECT restaurant_name, created_at
FROM restaurants
ORDER BY created_at DESC
LIMIT 5;
