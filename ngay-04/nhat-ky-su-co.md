# Nhật ký sự cố chất lượng dữ liệu · vox

### DQ-1 · Báo cáo cộng thanh toán khác đơn vị

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R08 · 15 thanh toán thành công có đơn vị khác VND; ngưỡng 0 dòng. |
| Phát hiện lúc, bởi | 03/12/2026 23:54 UTC+7, Codex CLI trong phiên phân tích lab 01a23cd4-5c77-7b83-91f7-bccf230e0b70. |
| Mức độ | 1 · Sai tổng doanh thu dùng để quyết định. |
| Owner | Trưởng khối Tài chính |
| SLA | 2 giờ từ lúc phát hiện để khoanh vùng. |
| Ảnh hưởng | 15 khoản ở kênh đối tác. Nếu nhãn nguồn đúng, 1.512 nghìn VND được cộng thành 1.512 VND, riêng lỗi này làm thiếu 1.510.488 VND. |
| Trạng thái | Mở trong tình huống lab. Đã khoanh vùng bước SQL và các bản ghi. Chờ đối soát nguồn và duyệt phát hành lại. |

**Dữ kiện:** Hai CSV tuần 48 và kết quả truy vấn SQLite tại các bước 02 và 03.

- **D1.** `thanh_toan_tuan48.csv`, dòng dữ liệu 10, có `TT480010` thành công, số tiền `160` và đơn vị `nghin_VND`. Chuyến tương ứng ghi giá cước `160000` VND ở dòng dữ liệu 11.
- **D2.** [Bước 02](../du-lieu/sql/02_stg_thanh_toan.sql) giữ mọi thanh toán thành công và chép nguyên `so_tien`, `don_vi` vào staging.
- **D3.** [Bước 03](../du-lieu/sql/03_doanh_thu_theo_kenh.sql) ghép theo mã chuyến rồi tính `SUM(t.so_tien)` trong cột `doanh_thu_vnd` mà không dùng `don_vi`.
- **D4.** Đối chiếu trên SQLite cho thấy cả 15 thanh toán khác VND đều ghép được vào dòng báo cáo kênh `doi_tac`. Tổng số tiền gốc của các dòng đó là 1.512.
- **D5.** Dữ liệu và SQL trong lab chưa cung cấp lịch sử cấu hình xuất dữ liệu hoặc phê duyệt thay đổi của đối tác.

**5 lần vì sao**

1. Vì sao doanh thu kênh đối tác có thể thấp hơn thực thu? Báo cáo đang cộng giá trị 160 vào cột VND cho khoản ghi 160 nghìn VND. (D1, D3)
2. Vì sao hai đơn vị được cộng như nhau? Phép tổng lấy số tiền trực tiếp và không tham chiếu đơn vị. (D3)
3. Vì sao staging đưa khoản này đến phép tổng? Điều kiện đầu vào của staging chỉ kiểm trạng thái thành công, nên khoản khác VND vẫn đi qua. (D2)
4. Vì sao đây là rủi ro toàn lô? Ghép theo mã chuyến không kiểm tra đơn vị, nên cả 15 bản ghi đều đóng góp vào số liệu tổng. Hai bước hiện thiếu điểm chặn đơn vị trước khi công bố. (D2, D3, D4)
5. Vì sao hệ thống nguồn xuất nghìn VND và tại sao thay đổi chưa được chặn ở nguồn? Chưa xác minh. Cần lịch sử cấu hình xuất và hợp đồng của lô. (D5)

**Nguyên nhân gốc:** Ở pipeline, bước nhận và bước tổng hợp đều chưa ràng buộc đơn vị trước khi ghi doanh thu VND. Ở hệ thống cung cấp, nguyên nhân phát sinh đơn vị khác vẫn chờ xác minh.

**Nhánh xương cá:** Hệ thống, tại bước kiểm tra dữ liệu đầu vào của báo cáo.

**Sửa ở nguồn:** Yêu cầu đầu mối thanh toán đối chiếu chứng từ và xuất lại khoản bị ảnh hưởng dưới dạng số nguyên VND. Giữ bản gốc để đối soát, tạm chặn phân vùng ngày và kênh liên quan. Chạy lại lô, đối chiếu tổng trước và sau, rồi để owner duyệt công bố.

**Quy tắc mới:** Đưa DQ-R08 lên cổng phát hành. Mỗi lô, đếm thanh toán thành công có `don_vi` khác VND hoặc thiếu. Vượt 0 dòng thì chặn lô báo cáo liên quan và báo ngay Owner và custodian. Đóng khi lô cấp lại đạt DQ-R08, đối soát doanh thu đạt và owner xác nhận.

**Cần hỏi thêm:** Đầu mối thanh toán cung cấp log xuất lô, tài liệu trường tiền và chứng từ; Data Engineering cung cấp phiên bản cấu hình nhập; Trưởng khối Tài chính xác nhận phạm vi số liệu cần công bố lại.
