# Phiếu săn lỗi · 10 dòng · Chu trình 1 · vox

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Cước 64.000 VND, đặt 08:02, kết thúc 08:31, vào kho 08:32. Các phép kiểm đã áp dụng đều đạt. | — |
| 2 | CX1002 | Lỗi | Đầy đủ | `gia_cuoc_vnd` trống dù `trang_thai=hoan_thanh`. | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh=Doi tac` ngoài danh mục. Giá trị chuẩn là `doi_tac`. | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `ket_thuc_luc=08:05` sớm hơn `dat_luc=08:20` ngày 22/11. | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | Kết thúc 22/11 lúc 09:01, vào kho 25/11 lúc 10:15, chậm 73 giờ 14 phút so với ngưỡng 2 giờ. | Marketing |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id=CX1005` lặp với dòng 5. | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd=47` thấp hơn ngưỡng sàng lọc 5.000 VND. Cần đối chiếu chứng từ để xác nhận đơn vị. | Tài chính |
| 8 | CX1008 | Lỗi | Hợp lệ | `tai_xe_id=TX0023-B` sai mẫu TX và bốn số. Khả năng cùng tài xế với TX0023 cần xác nhận từ sổ tài xế. | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | `ket_thuc_luc=2026-12-22 09:05` nằm sau cả giờ vào kho của dòng và mốc sàng lọc 25/11 lúc 10:15. | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd=-45000`, dưới 0 VND đối với chuyến hoàn thành. | Tài chính |

**Cặp chấm chéo là:** vox đối chiếu CSV với đầu ra script. Đây là lần làm cá nhân.

**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Khi so hai cách phân loại dòng 8, script xếp Duy nhất do nghi có bí danh. Phiếu chọn Hợp lệ vì sai mẫu có thể chứng minh ngay. Cần sổ tài xế để kết luận thực thể bị trùng.
