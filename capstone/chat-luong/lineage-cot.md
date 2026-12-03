# Lineage cấp cột · CaseCo · vox

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

**Thay đổi:** Tuần 48 có 15 bản ghi thanh toán thành công gắn nhãn `nghin_VND`. Nếu hệ thống gửi số tiền tính theo nghìn đồng, 74 nghĩa là 74.000 VND.

**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` → `doanh_thu_theo_kenh.doanh_thu_vnd`. Với bản ghi ghép được vào chuyến hoàn thành, bước 03 cộng thẳng 74 vào nhóm ngày/kênh. Cột `don_vi` lưu ở staging nhưng biểu thức `SUM` bỏ qua cột này. `so_chuyen` không đổi nếu số dòng ghép giữ nguyên.

**Báo cho:** Trưởng khối Tài chính quyết định cho phát hành lại báo cáo. Báo thêm Giám đốc Kinh doanh, đầu mối hệ thống thanh toán và Data Engineering để giữ bản đã duyệt, khoanh vùng các nhóm ngày/kênh và chạy lại từ dữ liệu nguồn đã xác nhận.

**Chặn, cảnh báo hay cách ly:** Chặn công bố batch doanh thu theo DQ-R08. Soát lại DQ-R09 trên batch đã sửa trước khi công bố.

**Vì sao:** Số doanh thu bị thấp đi dù SQL chạy thành công và kiểu số nguyên vẫn hợp lệ. Nếu dùng báo cáo để phân bổ ngân sách theo kênh, người dùng có thể ra quyết định dựa trên doanh thu thấp hơn thực tế.

## Chất lượng cho mô hình

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Chuyến `CX48142` xuất hiện hai lần cho `TX0051`. Bước 04 đếm 9 lượt đặt cho tài xế này. Nếu giữ đúng một bản ghi cho mỗi chuyến, cùng phạm vi dữ liệu cho 8 lượt. Ba dòng có trạng thái `hoan thanh` rơi khỏi nhánh tính `gia_tb_vnd`; riêng `TX0051`, dòng cước 30.000 VND thấp hơn giá trung bình hiện tại 120.625 VND, nên riêng việc bỏ sót dòng đó kéo trung bình lên so với khi đưa dòng đó vào cùng tập đang tính.

**Lệch giữa lúc huấn luyện và lúc chạy:** Nếu huấn luyện dùng cả những chuyến đã chuẩn hóa về `hoan_thanh` mà bước 04 lúc chấm điểm đọc trạng thái gốc, `gia_tb_vnd` được tính trên hai tập chuyến khác nhau. Chạy hai nhánh trên cùng ảnh chụp và cùng mốc thời gian, so theo `tai_xe_id`. Ngưỡng là 0 tài xế bị thiếu ở một phía, lệch trạng thái NULL hoặc lệch `gia_tb_vnd` quá 1 VND. Dừng phát điểm khi vi phạm và chạy lại sau khi hai nhánh cùng dùng một phiên bản định nghĩa đặc trưng.

**Quy tắc nào của nhóm nên chạy trước bước 4:** Chạy DQ-R03 trên bảng gốc để phát hiện trạng thái ngoài miền, DQ-R05 và DQ-R06 để phát hiện thiếu hoặc sai mã tài xế, DQ-R10 để phát hiện dòng chuyến trùng và DQ-R01/DQ-R02 để kiểm giá cước. Các quy tắc đầu vào hỗ trợ soát đặc trưng cùng với phép đối chiếu giữa hai nhánh.
