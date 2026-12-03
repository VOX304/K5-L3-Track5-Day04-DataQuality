# Hợp đồng chất lượng dữ liệu · CaseCo · vox

Bản đề xuất cho tình huống lab. Đầu mối cung cấp và bên sử dụng duyệt phiên bản cùng định nghĩa trường trước khi áp dụng ngoài bài lab.

**Bên cung cấp:** Đầu mối ứng dụng chuyến đi và đầu mối hệ thống thanh toán.

**Bên sử dụng:** Giám đốc Kinh doanh dùng dashboard doanh thu, Khoa học dữ liệu dùng đặc trưng chấm điểm tài xế và Data Engineering vận hành pipeline.

**Owner hợp đồng (chức danh):** Trưởng khối Tài chính.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND | Số nguyên từ 0 trở lên. Chuyến hoàn thành phải có giá cước. Chấp nhận giá 0 khi miễn phí theo nghiệp vụ. | DQ-R01, DQ-R02, DQ-R09, DQ-R17 | conformity, completeness, accuracy |
| chuyen_di.trang_thai | TEXT | Mã phân biệt hoa thường | hoan_thanh hoặc huy. Chuyến hoan_thanh phải có giờ kết thúc hợp lệ. | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | TX và 4 chữ số | Bắt buộc có mã đúng định dạng trên chuyến hoàn thành. Có thể trống khi hủy trước khi gán tài xế. | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | Mã phân biệt hoa thường | ung_dung, doi_tac hoặc doanh_nghiep | DQ-R07 | conformity |
| thanh_toan.so_tien | INTEGER | VND | Số nguyên từ 0 trở lên cho thanh toán thành công. Tổng tiền thành công theo chuyến lệch giá cước tối đa 1.000 VND trong phạm vi đủ điều kiện của DQ-R09. | DQ-R09, DQ-R15 | consistency, completeness, conformity |
| thanh_toan.don_vi | TEXT | Mã đơn vị phân biệt hoa thường | VND | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14

Bên cung cấp gửi phiên bản lược đồ, ví dụ trước và sau thay đổi, và ngày chuyển đổi. Data Engineering chạy song song trên cùng kỳ và đối chiếu tổng ngày/kênh. Chủ thể nghiệp vụ của CDE xác nhận kết quả trước khi chuyển.

**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Owner của quy tắc bị trượt quyết định theo SLA. Trưởng khối Tài chính quyết định với DQ-R08 hoặc DQ-R09, Data Engineering thi hành. Giám đốc Kinh doanh nhận thông báo và dùng kỳ đã duyệt gần nhất cho đến khi xử lý xong.

**dbt contract có bắt được đổi đơn vị không:** Kiểm kiểu và tên cột vẫn đạt khi 74.000 VND đổi thành 74 nghìn VND vì cả hai đều là INTEGER. DQ-R08 phát hiện khi nhãn đổi thành nghin_VND. Nếu nhãn vẫn là VND trong lúc giá trị đã đổi đơn vị, DQ-R09 đối chiếu với giá cước theo chuyến để phát hiện lệch vượt dung sai.
