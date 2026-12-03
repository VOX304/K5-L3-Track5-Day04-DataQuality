# Quy tắc chất lượng cho CDE · vox

Chạy kiểm tra trên lô nhập hằng ngày lúc 06:00 trước bước 01–04. Kiểm lại batch dùng cho đặc trưng trước 07:00 thứ Hai. Theo dõi kết quả theo mã, ngày và khóa bản ghi. SLA tính từ lúc ghi nhận sự cố. Mức 1 khoanh vùng trong 2 giờ, mức 2 trong 8 giờ, mức 3 trong 24 giờ. Với cảnh báo nghi vấn, steward đối chiếu chứng từ nguồn trước khi xác nhận lỗi.

`python -m labkit --chay-luat` trả số bản ghi theo từng quy tắc. Dùng [SLA](sla.csv) để định tuyến. Cách ly tách bản ghi khỏi bản công bố và đánh dấu phần bị thiếu. Owner xem xét tác động trước khi cho xuất bản lại.

## Kiểm thử SQL

Tuần 48 có kết quả khác 0 ở 13/17 quy tắc. Bốn quy tắc dưới đây trả 0 ở tuần 48 và đã được kiểm lại bằng các lô giả lập độc lập trong SQLite.

| Mã | Kết quả tuần 48 | Đột biến trong lô giả lập | Số bản ghi vi phạm |
|---|---:|---|---:|
| DQ-R04 | 0 | Chuyến hoàn thành có ngày kết thúc 30/02 | 1 |
| DQ-R15 | 0 | Giao dịch thành công có số tiền là chữ | 1 |
| DQ-R16 | 0 | Giao dịch thành công tham chiếu mã chuyến chưa có | 1 |
| DQ-R17 | 0 | Giá cước là chuỗi `69k` | 1 |

Trong lô đối chứng, 17/17 quy tắc trả 0. Lô gồm chuyến miễn phí có mã `FREE100`, tài xế có nhiều chuyến, chuyến hủy để trống cước, một chuyến thanh toán tách giao dịch và hai giá trị đúng biên 1.000 VND và 2 giờ. Khi đưa từng vi phạm tương ứng vào các bản sao độc lập của lô, 17/17 quy tắc mục tiêu trả 1. Đây là các lô tự kiểm của bài.

### DQ-R01 · Giá cước âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến có giá cước kiểu số nguyên |
| Ngưỡng | 0 dòng có giá cước âm |
| Đo bằng | `dq_rules.sql` DQ-R01 trước bước biến đổi · Đếm giá cước < 0 VND |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính và Kế toán và Nhóm Phân tích kinh doanh. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Giữ doanh thu và giá cước trung bình khỏi giảm do giá cước âm. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R02 · Chuyến hoàn thành thiếu giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến có trạng thái `hoan_thanh` |
| Ngưỡng | 0 chuyến thiếu giá cước |
| Đo bằng | `dq_rules.sql` DQ-R02 trước bước biến đổi · Đếm ô NULL trong nhóm hoàn thành. Giá 0 là một giá trị có mặt |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Tránh làm lệch giá cước trung bình dùng để chấm điểm tài xế. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến |
| Ngưỡng | 0 dòng trống hoặc ngoài danh sách 2 giá trị |
| Đo bằng | `dq_rules.sql` DQ-R03 trước bước biến đổi · Đếm trạng thái NULL hoặc khác cả `hoan_thanh` lẫn `huy`. So khớp chính xác |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Nhóm Phân tích kinh doanh và Nhóm Khoa học dữ liệu. Khoanh vùng trong 2 giờ. |
| Phục vụ quyết định | Giữ đủ chuyến trong báo cáo và giữ đúng mẫu số, tử số khi tính đặc trưng tài xế. |

**Nguồn:** Codex · **Hành động khi trượt:** chặn

### DQ-R04 · Trạng thái hoàn thành cần giờ kết thúc

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến có trạng thái `hoan_thanh` |
| Ngưỡng | 0 chuyến thiếu giờ kết thúc hợp lệ |
| Đo bằng | `dq_rules.sql` DQ-R04 trước bước biến đổi · Đếm chuyến có giờ kết thúc thiếu, không đọc được hoặc không đúng định dạng YYYY-MM-DD HH:MM |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Nhóm Phân tích kinh doanh và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Ghi doanh thu vào đúng ngày và xác định đúng thời điểm chuyến cuối. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R05 · Chuyến hoàn thành thiếu mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến có trạng thái `hoan_thanh` |
| Ngưỡng | 0 chuyến thiếu mã tài xế |
| Đo bằng | `dq_rules.sql` DQ-R05 trước bước biến đổi · Đếm ô NULL hoặc chỉ có khoảng trắng |
| Owner | Trưởng bộ phận Vận hành Tài xế |
| Khi trượt | Mở sự cố mức 2, báo Trưởng bộ phận Vận hành Tài xế và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Tránh bỏ chuyến hoàn thành khỏi hồ sơ dùng để ưu tiên nhận chuyến và tính thưởng. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R06 · Mã tài xế sai định dạng

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi mã có mặt, có thể lặp qua nhiều chuyến |
| Ngưỡng | 0 mã ngoài mẫu TX + 4 chữ số |
| Đo bằng | `dq_rules.sql` DQ-R06 trước bước biến đổi · Đếm các dòng có mã hiện diện nhưng không khớp mẫu chính xác. Chuyển mã có hậu tố cho steward kiểm tra khả năng trùng hồ sơ |
| Owner | Trưởng bộ phận Vận hành Tài xế |
| Khi trượt | Mở sự cố mức 2, báo Trưởng bộ phận Vận hành Tài xế và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Tránh tách đặc trưng của một tài xế sang một định danh khác do mã ngoài chuẩn. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R07 · Kênh ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến |
| Ngưỡng | 0 dòng trống hoặc ngoài danh sách 3 giá trị |
| Đo bằng | `dq_rules.sql` DQ-R07 trước bước biến đổi · Đếm kênh NULL hoặc khác cả `ung_dung`, `doi_tac`, `doanh_nghiep` |
| Owner | Giám đốc Kinh doanh |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh và Nhóm Phân tích kinh doanh. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Giữ doanh thu đúng nhóm kênh để phân bổ ngân sách. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R08 · Đơn vị thanh toán khác VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi bản ghi thanh toán |
| Ngưỡng | 0 dòng trống hoặc khác VND |
| Đo bằng | `dq_rules.sql` DQ-R08 trước bước biến đổi · Đếm đơn vị NULL hoặc khác chính xác `VND`. Kiểm ở nguồn trước bước 02 |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Kế toán và Nhóm Phân tích kinh doanh. Khoanh vùng trong 2 giờ. |
| Phục vụ quyết định | Giữ doanh thu khỏi bị cộng lẫn các thang đơn vị. |

**Nguồn:** Codex · **Hành động khi trượt:** chặn

### DQ-R09 · Đối soát tiền thanh toán với giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · chuyến hoàn thành có mã duy nhất, có thanh toán thành công, giá cước nguyên ≥ 5.000 VND và không có mã khuyến mãi |
| Ngưỡng | Chênh lệch tuyệt đối ≤ 1.000 VND mỗi chuyến và 0 chuyến vượt ngưỡng |
| Đo bằng | `dq_rules.sql` DQ-R09 trước bước biến đổi · Cộng theo mã chuyến để chấp nhận thanh toán tách nhỏ. Chỉ đối soát khi toàn bộ giao dịch thành công của chuyến có đơn vị VND và số tiền nguyên không âm. So tổng với giá cước VND |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Kế toán và Nhóm Phân tích kinh doanh. Khoanh vùng trong 2 giờ. |
| Phục vụ quyết định | Ngăn số tiền không khớp đi vào doanh thu theo kênh. Quy tắc đơn vị và số tiền xử lý các nhóm giao dịch chưa đủ điều kiện đối soát. |

**Nguồn:** Codex · **Hành động khi trượt:** chặn

### DQ-R10 · Mã chuyến lặp

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · mọi mã chuyến có mặt |
| Ngưỡng | 1 bản ghi mỗi mã và 0 bản ghi thừa |
| Đo bằng | `dq_rules.sql` DQ-R10 trước bước biến đổi · Gom theo mã, đếm n − 1 bản ghi thừa trong mỗi nhóm có n > 1, rồi cộng các nhóm |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Nhóm Phân tích kinh doanh và Nhóm Khoa học dữ liệu. Khoanh vùng trong 2 giờ. |
| Phục vụ quyết định | Ngăn JOIN đếm doanh thu nhiều lần và COUNT(*) làm phồng số chuyến. |

**Nguồn:** Codex · **Hành động khi trượt:** chặn

### DQ-R11 · Kết thúc trước lúc đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · mọi chuyến có cả hai mốc giờ đọc được |
| Ngưỡng | 0 chuyến có thời lượng âm |
| Đo bằng | `dq_rules.sql` DQ-R11 trước bước biến đổi · Đếm trường hợp giờ kết thúc đứng trước giờ đặt |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Nhóm Phân tích kinh doanh và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Ngăn phân doanh thu sai ngày và tránh sử dụng mốc chuyến cuối bất hợp lý. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R12 · Ghi nhận vào kho muộn

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · mọi chuyến có mốc sự kiện và giờ ghi nhận đọc được |
| Ngưỡng | Độ trễ ≤ 2 giờ mỗi chuyến và 0 chuyến vượt ngưỡng |
| Đo bằng | `dq_rules.sql` DQ-R12 trước bước biến đổi · Đếm chuyến có giờ ghi nhận trừ giờ kết thúc lớn hơn 7.200 giây. Với chuyến hủy thiếu giờ kết thúc, dùng giờ đặt |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Vận hành và Nhóm Phân tích kinh doanh. Khoanh vùng trong 24 giờ. |
| Phục vụ quyết định | Đánh dấu ngày báo cáo cần tính lại vì dữ liệu đến muộn. Kiểm lại trước khi chốt báo cáo. |

**Nguồn:** Codex · **Hành động khi trượt:** cảnh báo

### DQ-R13 · Kết thúc sau thời điểm trích

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · mọi chuyến có giờ kết thúc đọc được |
| Ngưỡng | 0 mốc kết thúc sau lúc trích |
| Đo bằng | `dq_rules.sql` DQ-R13 trước bước biến đổi · Đếm giờ kết thúc lớn hơn tham số `:ngay_trich` của lô đang kiểm |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Nhóm Phân tích kinh doanh và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Tránh xuất doanh thu vào ngày tương lai và tránh đưa đặc trưng chuyến tương lai vào mô hình. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R14 · Giá cước nghi lệch thang đơn vị

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến hoàn thành có giá cước dương kiểu số nguyên và không có mã khuyến mãi |
| Ngưỡng | Gắn nghi vấn khi 0 < giá cước < 5.000 VND |
| Đo bằng | `dq_rules.sql` DQ-R14 trước bước biến đổi · Đếm các giá trong dải nghi vấn. Đối chiếu hóa đơn gốc với steward để xác nhận đơn vị |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Tài chính và Kế toán và Nhóm Phân tích kinh doanh. Khoanh vùng trong 24 giờ. |
| Phục vụ quyết định | Khoanh vùng khả năng ghi nghìn đồng trước khi phân tích giá. Miễn phí và giảm giá theo mã được xét riêng. |

**Nguồn:** Codex · **Hành động khi trượt:** cảnh báo

### DQ-R15 · Số tiền giao dịch thành công không hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.so_tien` · mọi giao dịch có trạng thái `thanh_cong` |
| Ngưỡng | 0 giao dịch thiếu số tiền, sai kiểu số nguyên hoặc âm |
| Đo bằng | `dq_rules.sql` DQ-R15 trước bước biến đổi · Đếm ô có kiểu khác integer (gồm NULL) hoặc số tiền < 0 VND |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Kế toán và Nhóm Phân tích kinh doanh. Khoanh vùng trong 2 giờ. |
| Phục vụ quyết định | Ngăn phép SUM bỏ qua tiền thiếu hoặc đưa tiền sai vào báo cáo. |

**Nguồn:** Codex · **Hành động khi trượt:** chặn

### DQ-R16 · Thanh toán thành công không tìm thấy chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.chuyen_id` · mọi giao dịch có trạng thái `thanh_cong` |
| Ngưỡng | 0 giao dịch thành công không có chuyến tương ứng |
| Đo bằng | `dq_rules.sql` DQ-R16 trước bước biến đổi · Đếm dòng không tìm thấy khóa đúng bằng mã chuyến trong bảng chuyến đi |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính và Kế toán và Nhóm Phân tích kinh doanh. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Đưa vào hàng đợi đối soát để tiền đã thu nằm ngoài JOIN không bị bỏ qua. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly

### DQ-R17 · Giá cước có mặt nhưng sai kiểu

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến có giá cước |
| Ngưỡng | 0 dòng có kiểu khác số nguyên |
| Đo bằng | `dq_rules.sql` DQ-R17 trước bước biến đổi · Đếm giá cước không NULL có kiểu SQLite khác integer |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính và Nhóm Phân tích kinh doanh và Nhóm Khoa học dữ liệu. Khoanh vùng trong 8 giờ. |
| Phục vụ quyết định | Tránh để AVG và phép cộng ép chuỗi sai thành 0. |

**Nguồn:** Codex · **Hành động khi trượt:** cách ly
