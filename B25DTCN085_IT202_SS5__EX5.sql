/*
Cơ chế hoạt động: Cấu trúc này đóng vai trò như một câu lệnh if-else nhúng trực tiếp vào câu SELECT.
 Dữ liệu từ cột total_orders sẽ được quét qua từng điều kiện.
 Khi thỏa mãn điều kiện nào, hệ thống sẽ gán nhãn tương ứng (Kim Cương, Vàng, Bạc) để hiển thị ra cột ảo mới mà không cần phải thay đổi cấu trúc bảng gốc bằng lệnh DDL.
*/
/*Trong cơ sở dữ liệu, NULL đại diện cho trạng thái "chưa xác định" (unknown).
 Bất kỳ phép so sánh toán học nào với NULL đều không thể trả về TRUE hay FALSE. 
Nếu để trôi nổi, dữ liệu NULL sẽ rơi vào nhánh ELSE một cách bị động hoặc trả thẳng ra kết quả trống, làm hỏng logic của đội Marketing.*/
#SOURCE:
CREATE TABLE USERS(
	ID INT PRIMARY KEY,
    Ten_Khach_Hang VARCHAR(50) NOT NULL,
    Tuoi INT CHECK (Tuoi >= 0)
);
SELECT 
    Ten_Khach_Hang,
    CASE 
        WHEN total_orders IS NULL THEN 'Mới đăng ký' 
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 AND total_orders <= 500 THEN 'Vàng'
        WHEN total_orders < 100 THEN 'Bạc'
        ELSE 'Lỗi dữ liệu' 
    END AS Xep_Hang
FROM 
    Users;