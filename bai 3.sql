-- 1. Phân tích bài toán (I/O)
-- Input: Bảng CUSTOMERS chứa dữ liệu thô.
-- Output: Chỉ cần 2 cột: FullName và Email.
-- Tại sao không nên dùng SELECT *?
-- Hiệu năng: Bảng có "hàng chục cột" và "triệu bản ghi". SELECT * buộc hệ thống phải truy xuất toàn bộ dữ liệu, gây lãng phí bộ nhớ và băng thông, dẫn đến nghẽn cổ chai.
-- Tính bảo mật & Rủi ro: Truy xuất các cột không cần thiết (như Ngày sinh, Địa chỉ) làm lộ thông tin nhạy cảm của khách hàng không cần thiết.
-- Sự cố hệ thống: Nếu hệ thống gửi mail tự động nhận được các giá trị NULL hoặc dữ liệu rác từ các cột khác, nó có thể gặp lỗi crash (như bạn đã nêu).
-- 2. Thiết kế logic lọc dữ liệu
-- Để giải quyết các "bẫy dữ liệu" (Edge Cases), logic ta cần thực hiện các phép lọc theo thứ tự sau:
-- Lọc Địa điểm: Chỉ lấy khách hàng ở 'Hà Nội'.
-- Lọc Thời gian: Khách hàng không mua hàng trong 6 tháng qua. Với ngày hiện tại là 01/04/2026, thời điểm 6 tháng trước là 01/10/2025. Vậy LastPurchaseDate < '2025-10-01'.
-- Loại bỏ Email lỗi: Loại bỏ các bản ghi có Email là NULL hoặc giá trị trống.
-- Loại bỏ tài khoản bị khóa: Chỉ lấy khách hàng có Status = 'Active'.
-- 3. Triển khai Code SQL
-- Đây là câu lệnh tối ưu và an toàn nhất cho yêu cầu của Sếp:
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate < '2025-10-01'
  AND Status = 'Active'
  AND Email IS NOT NULL 
  AND Email <> ''; -- Loại bỏ cả trường hợp email là chuỗi rỗng