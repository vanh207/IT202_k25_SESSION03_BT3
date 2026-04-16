-- 1. Phân tích & Đề xuất 2 giải pháp
-- Giải pháp 1: Xóa vật lý
-- Sử dụng lệnh DELETE để loại bỏ hoàn toàn các dòng có Status = 'Canceled' ra khỏi bảng ORDERS.
-- Giải pháp 2: Xóa logic
-- Không xóa dữ liệu, mà đánh dấu các đơn hàng đó bằng một cột trạng thái (ở đây là cột IsDeleted đã được thiết kế sẵn).
-- 2.So sánh ưu nhược điểm
-- a. Xóa vật lý 
-- Cách làm: dùng lệnh DELETE để xóa sạch dữ liệu đó ra khỏi hệ thống.
-- Kết quả: Dữ liệu biến mất hoàn toàn.
-- Điểm yếu chí mạng: không bao giờ tìm lại được thông tin đơn hàng đó.
-- b.Xóa logic
-- Cách làm: Thay vì xóa, chỉ đánh dấu một cột (ví dụ: IsDeleted = 1) cho đơn hàng đó.
-- Kết quả: Dữ liệu vẫn còn đó, nhưng khi chạy báo cáo bán hàng hằng ngày, chỉ cần thêm điều kiện WHERE IsDeleted = 0 là hệ thống sẽ tự động bỏ qua chúng.
-- Điểm mạnh: Đây là "vàng" cho bộ phận Kế toán. Khi cần kiểm toán chỉ cần tìm những đơn hàng có IsDeleted = 1 là xong. Mọi lịch sử vẫn còn nguyên vẹn.
-- 3. Thiết kế & Triển khai
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';
CREATE INDEX idx_orders_isdeleted ON ORDERS(IsDeleted);
