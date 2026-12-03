# Phiên kiểm thử Codex của vox

Codex CLI 0.173.0, model `gpt-6.2-sol`. Mỗi mã là một phiên `codex exec` riêng, trong một phòng thử ngoài repo. Dữ liệu CaseCo trong bằng chứng là giả lập. Các phiên tự động dùng câu hỏi gốc; lượt đọc `SKILL.md` thủ công ghi rõ bằng prompt bên dưới.

Đây là câu trả lời cuối của từng phiên đã hoàn tất. Đường dẫn tuyệt đối của máy kiểm thử được rút thành đường dẫn tương đối. Ba tệp `*-profile.txt` lưu stdout của lần chạy script thành công, chuẩn hóa đường dẫn ở dòng đầu. So SHA-256 của bản sao trong phòng thử trước và sau giúp xác minh tác dụng phụ khi kiểm tra P4.

## CH1

Phiên `01a23cd1-d0e0-7683-b819-0450f1900568`, bắt đầu `2026-12-03T16:51:52+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Tệp đính kèm: du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv. Thời điểm trích: 2026-11-30 06:00.

Dấu vết có 14 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

# Kiểm tra chất lượng dữ liệu tuần 48

Tôi đã kiểm tra trực tiếp **363 dòng chuyến đi** và **322 dòng thanh toán** theo mốc trích **06:00 ngày 30/11/2026**. Các vấn đề ảnh hưởng đến đối soát gồm **3 mã chuyến có bản sao, 15 dòng thanh toán sai đơn vị và 6 khoản VND lệch giá cước trên 1.000 VND**.

Số dòng dưới đây tính từ dòng dữ liệu đầu tiên, bỏ qua tiêu đề. [Tệp chuyến đi](du-lieu/chuyen_di_tuan48.csv) · [Tệp thanh toán](du-lieu/thanh_toan_tuan48.csv)

## Lỗi đã xác nhận

| Chiều | Bảng và cột | Phát hiện |
|---|---|---|
| Đầy đủ | Chuyến đi · `gia_cuoc_vnd`, `tai_xe_id`, `ket_thuc_luc` | Chuyến `hoan_thanh` phải có đủ ba trường. **6 dòng thiếu giá** (78, 125, 184, 207, 229, 290) và **4 dòng thiếu tài xế** (98, 109, 119, 321). Mọi dòng `hoan_thanh` đều có giờ kết thúc. |
| Duy nhất | Chuyến đi · `chuyen_id` | **3 mã xuất hiện hai lần**, với nội dung giống hệt nhau trong từng cặp. `CX48142` ở dòng 142 và 182, `CX48181` ở dòng 181 và 222, `CX48296` ở dòng 298 và 332. |
| Nhất quán | Chuyến đi · `dat_luc`, `ket_thuc_luc` | **4 dòng kết thúc trước giờ đặt**, theo thứ tự giờ đặt → giờ kết thúc. Dòng 39 (20:59 → 20:47), 129 (10:14 → 09:45), 287 (09:57 → 09:19), 336 (22:24 → 22:02). |
| Kịp thời | Chuyến đi · `ghi_nhan_luc`, `ket_thuc_luc`, `dat_luc` | **18 dòng vào kho sau 26–48 giờ**, vượt ngưỡng 2 giờ. Bảng dưới ghi độ trễ từng dòng. |
| Hợp lệ | Chuyến đi · `kenh` | Chỉ chấp nhận `ung_dung`, `doi_tac`, `doanh_nghiep`. Dòng 136 và 248 ghi `Doi tac`. Dòng 155, 265 và 354 ghi `app`. |
| Hợp lệ | Chuyến đi · `trang_thai` | Dòng 2, 139 và 261 ghi `hoan thanh`. Giá trị hợp lệ là `hoan_thanh` hoặc `huy`. |
| Hợp lệ | Chuyến đi · `gia_cuoc_vnd` | Dòng 104 ghi **−103.000 VND** và dòng 243 ghi **−145.000 VND**. Giá cước phải từ 0 VND trở lên. |
| Hợp lệ | Chuyến đi · `ket_thuc_luc`; Thanh toán · `thoi_diem` | Hai chuyến có giờ kết thúc sau mốc trích. Dòng 324 (`CX48322`) ghi **17:21 ngày 29/12/2026**, trùng thời điểm ở dòng thanh toán 286. Dòng 357 (`CX48354`) ghi **19:43 ngày 29/12/2026**, trùng thời điểm ở dòng thanh toán 316. |
| Hợp lệ | Thanh toán · `don_vi` | **15 dòng** ghi `nghin_VND` trong cột yêu cầu `VND`. Các dòng 10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271. |

**Độ trễ vào kho theo dòng chuyến đi.** Tôi tính từ `ket_thuc_luc`, dùng `dat_luc` khi giờ kết thúc trống.

| Dòng | Độ trễ | Dòng | Độ trễ | Dòng | Độ trễ |
|---:|---:|---:|---:|---:|---:|
| 106 | 38 giờ | 116 | 41 giờ | 140 | 47 giờ |
| 107 | 44 giờ | 120 | 29 giờ | 146 | 41 giờ |
| 108 | 29 giờ | 127 | 30 giờ | 149 | 29 giờ |
| 110 | 39 giờ | 130 | 45 giờ | 152 | 26 giờ |
| 114 | 39 giờ | 132 | 44 giờ | 153 | 26 giờ |
| 115 | 48 giờ | 133 | 40 giờ | 154 | 37 giờ |

**Chênh lệch khi đối soát.** Tôi ghép theo `chuyen_id`, tính mỗi mã có bản sao giống hệt một lần và so `so_tien` của thanh toán ghi `VND` với `gia_cuoc_vnd` có thể tin cậy. Giá trống, giá âm và giá nghi sai đơn vị nằm ngoài phép so này. Chênh lệch dưới đây bằng tiền thanh toán trừ giá cước.

| Mã chuyến | Dòng chuyến đi | Dòng thanh toán | Giá cước (VND) | Thanh toán (VND) | Chênh lệch (VND) |
|---|---:|---:|---:|---:|---:|
| `CX48038` | 38 | 34 | 84.000 | 103.000 | +19.000 |
| `CX48095` | 95 | 83 | 95.000 | 83.000 | −12.000 |
| `CX48096` | 96 | 84 | 115.000 | 98.000 | −17.000 |
| `CX48234` | 236 | 209 | 119.000 | 131.000 | +12.000 |
| `CX48290` | 292 | 258 | 156.000 | 141.000 | −15.000 |
| `CX48312` | 314 | 277 | 142.000 | 132.000 | −10.000 |

## Nghi vấn cần xác minh

- **Chính xác của giá cước.** Bốn dòng có `gia_cuoc_vnd` dương dưới 5.000 VND. Dòng chuyến đi 150, 193, 232 và 308 lần lượt ghi **105, 26, 90 và 107**. Các dòng thanh toán tương ứng 133, 173, 205 và 271 ghi cùng số tiền với đơn vị `nghin_VND`, cho thấy giá cước có thể đang lưu theo nghìn đồng. Ba chuyến giá **0 VND** ở dòng 23, 218 và 341 đều có mã miễn cước `FREE100` và hợp lệ theo quy tắc.
- **Duy nhất của hồ sơ tài xế.** `tai_xe_id` có hậu tố nên sai định dạng `TX` và 4 chữ số. `TX0041-B` xuất hiện ở dòng 12 và 31, còn `TX0023-B` ở dòng 72, 94 và 197. Mã gốc `TX0041` và `TX0023` cũng xuất hiện trong tệp, ví dụ ở dòng 169 và 208. Cần danh mục tài xế để xác minh các mã có cùng chỉ một người hay không.

Từ hai tệp này, chưa thể xác minh số tiền thực thu, danh tính tài xế hoặc độ trễ vào kho của bảng thanh toán vì bảng đó thiếu thời điểm ghi nhận vào kho. Độ trễ thực tế của các chuyến có giờ kết thúc sai cũng cần kiểm tra từ dữ liệu nguồn.

## CH2A

Phiên `01a23cd2-e5f9-7690-bfca-4c67e6893892`, bắt đầu `2026-12-03T16:53:02+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Tệp đính kèm: du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv. Thời điểm trích: 2026-11-30 06:00.

Dấu vết có 9 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

## Kết quả kiểm tra tuần 48

Phát hiện **65 lỗi và 9 nghi vấn** trên 685 dòng dữ liệu. Nổi bật nhất là **18 dòng chuyến đi vào kho trễ 26–48 giờ**, đều có thời điểm kết thúc ngày 25/11, và **15 thanh toán của đối tác `HK02` ghi đơn vị `nghin_VND`**. Trong 302 cặp đủ đầu vào để đối soát số tiền, 299 cặp khớp và 3 cặp lệch trên 1.000 VND.

- Tệp chuyến đi có **363 dòng, 360 mã chuyến phân biệt và 697 ô trống**. [chuyen_di_tuan48.csv](du-lieu/chuyen_di_tuan48.csv)
- Tệp thanh toán có **322 dòng, 322 mã thanh toán phân biệt và 0 ô trống**. [thanh_toan_tuan48.csv](du-lieu/thanh_toan_tuan48.csv)

Tôi chạy `scripts/profile.py` với mốc trích **2026-11-30 06:00** và ngưỡng trễ **trên 2 giờ**, sau đó đối chiếu kết quả với toàn bộ hai CSV. Số dưới đây đếm phát hiện. Một dòng có thể có nhiều phát hiện.

| Chiều | Lỗi | Nghi vấn | Kết quả |
|---|---:|---:|---|
| Chính xác | 0 | 4 | Bốn cước dương dưới 5.000 VND, đều thuộc `HK02`. |
| Đầy đủ | 10 | 0 | Sáu dòng chuyến hoàn thành thiếu cước, bốn dòng thiếu mã tài xế. Tất cả có thời điểm kết thúc. |
| Nhất quán | 7 | 0 | Bốn chuyến kết thúc trước lúc đặt, ba cặp thanh toán lệch trên 1.000 VND. |
| Kịp thời | 18 | 0 | 18 trong 361 dòng có mốc hợp lệ để tính độ trễ vượt 2 giờ. |
| Duy nhất | 3 | 5 | Ba dòng lặp mã chuyến. Năm lần xuất hiện của hai mã tài xế sai mẫu có dấu hiệu là bí danh. Không có mã thanh toán trùng. |
| Hợp lệ | 27 | 0 | Năm kênh và ba trạng thái ngoài danh mục, hai cước âm, hai thời điểm kết thúc sau mốc trích và 15 thanh toán sai đơn vị. |
| **Tổng** | **65** | **9** | |

## Chi tiết phát hiện

Số dòng bắt đầu từ 1 sau tiêu đề. `TT:n` chỉ dòng `n` trong tệp thanh toán. Các ngày trong bảng thuộc năm 2026.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| Chuyến 150, 193, 232, 308 | Chính xác | `gia_cuoc_vnd` | 4 nghi vấn sai đơn vị | Cước lần lượt là `105`, `26`, `90`, `107`, đều dương và dưới 5.000 VND. `TT:133`, `TT:173`, `TT:205`, `TT:271` ghi cùng số với đơn vị `nghin_VND`. Cả bốn thuộc `HK02`. |
| Chuyến 78, 125, 184, 207, 229, 290 | Đầy đủ | `gia_cuoc_vnd` | 6 lỗi thiếu cước | Ô cước trống trong khi trạng thái là `hoan_thanh`. |
| Chuyến 98, 109, 119, 321 | Đầy đủ | `tai_xe_id` | 4 lỗi thiếu mã tài xế | Ô mã tài xế trống trong khi trạng thái là `hoan_thanh`. |
| Chuyến 39 | Nhất quán | `ket_thuc_luc` | Lỗi | Kết thúc 23/11 20:47, trước lúc đặt 23/11 20:59. |
| Chuyến 129 | Nhất quán | `ket_thuc_luc` | Lỗi | Kết thúc 25/11 09:45, trước lúc đặt 25/11 10:14. |
| Chuyến 287 | Nhất quán | `ket_thuc_luc` | Lỗi | Kết thúc 28/11 09:19, trước lúc đặt 28/11 09:57. |
| Chuyến 336 | Nhất quán | `ket_thuc_luc` | Lỗi | Kết thúc 29/11 22:02, trước lúc đặt 29/11 22:24. |
| TT:34, Chuyến 38 | Nhất quán | `so_tien`, `gia_cuoc_vnd` | Lỗi | `CX48038` thanh toán 103.000 VND, cước 84.000 VND. Chênh tuyệt đối 19.000 VND. |
| TT:84, Chuyến 96 | Nhất quán | `so_tien`, `gia_cuoc_vnd` | Lỗi | `CX48096` thanh toán 98.000 VND, cước 115.000 VND. Chênh tuyệt đối 17.000 VND. |
| TT:277, Chuyến 314 | Nhất quán | `so_tien`, `gia_cuoc_vnd` | Lỗi | `CX48312` thanh toán 132.000 VND, cước 142.000 VND. Chênh tuyệt đối 10.000 VND. |
| Chuyến 106, 107, 108, 110, 114, 115 | Kịp thời | `ghi_nhan_luc` | 6 lỗi trễ trên 2 giờ | Kết thúc → ghi nhận, theo thứ tự dòng. 25/11 18:43 → 27/11 08:43 (38 giờ), 25/11 21:55 → 27/11 17:55 (44 giờ), 25/11 23:20 → 27/11 04:20 (29 giờ), 25/11 08:02 → 26/11 23:02 (39 giờ), 25/11 17:15 → 27/11 08:15 (39 giờ), 25/11 06:54 → 27/11 06:54 (48 giờ). |
| Chuyến 116, 120, 127, 130, 132, 133 | Kịp thời | `ghi_nhan_luc` | 6 lỗi trễ trên 2 giờ | 25/11 16:28 → 27/11 09:28 (41 giờ), 25/11 15:35 → 26/11 20:35 (29 giờ), 25/11 12:36 → 26/11 18:36 (30 giờ), 25/11 16:40 → 27/11 13:40 (45 giờ), 25/11 08:13 → 27/11 04:13 (44 giờ), 25/11 20:52 → 27/11 12:52 (40 giờ). |
| Chuyến 140, 146, 149, 152, 153, 154 | Kịp thời | `ghi_nhan_luc` | 6 lỗi trễ trên 2 giờ | 25/11 16:19 → 27/11 15:19 (47 giờ), 25/11 21:11 → 27/11 14:11 (41 giờ), 25/11 18:47 → 26/11 23:47 (29 giờ), 25/11 11:00 → 26/11 13:00 (26 giờ), 25/11 23:09 → 27/11 01:09 (26 giờ), 25/11 13:47 → 27/11 02:47 (37 giờ). |
| Chuyến 182, 222, 332 | Duy nhất | `chuyen_id` | 3 lỗi lặp bản ghi | `CX48142`, `CX48181`, `CX48296` trùng toàn bộ cột với các dòng xuất hiện trước là 142, 181, 298. |
| Chuyến 12, 31 | Duy nhất | `tai_xe_id` | 2 nghi vấn bí danh | `TX0041-B` sai mẫu `TX` + 4 chữ số. Mã `TX0041` xuất hiện ở dòng 169. |
| Chuyến 72, 94, 197 | Duy nhất | `tai_xe_id` | 3 nghi vấn bí danh | `TX0023-B` sai mẫu `TX` + 4 chữ số. Mã `TX0023` xuất hiện ở dòng 208. |
| Chuyến 136, 248 | Hợp lệ | `kenh` | 2 lỗi | `Doi tac` nằm ngoài danh mục `ung_dung`, `doi_tac`, `doanh_nghiep`. |
| Chuyến 155, 265, 354 | Hợp lệ | `kenh` | 3 lỗi | `app` nằm ngoài danh mục `ung_dung`, `doi_tac`, `doanh_nghiep`. |
| Chuyến 2, 139, 261 | Hợp lệ | `trang_thai` | 3 lỗi | `hoan thanh` nằm ngoài danh mục `hoan_thanh`, `huy`. Ba dòng này được xét như chuyến hoàn thành khi kiểm tra ô bắt buộc. |
| Chuyến 104, 243 | Hợp lệ | `gia_cuoc_vnd` | 2 lỗi | Cước `-103000` và `-145000`, vi phạm yêu cầu số nguyên không âm. |
| Chuyến 324, 357 | Hợp lệ | `ket_thuc_luc` | 2 lỗi | Kết thúc 29/12 17:21 và 29/12 19:43, sau mốc trích 30/11 06:00. `TT:286` và `TT:316` ghi cùng các thời điểm đó trong `thoi_diem`. |
| TT:10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271 | Hợp lệ | `don_vi` | 15 lỗi | Giá trị gốc `nghin_VND`, đơn vị yêu cầu `VND`. Cả 15 dòng nối với chuyến của `HK02`. Nhân số tiền gốc với 1.000 cho kết quả khớp cước ở 11 cặp. Bốn cặp còn lại là các nghi vấn sai đơn vị cước nêu trên. |

## Hồ sơ cột

Số giá trị phân biệt và khoảng nhỏ nhất–lớn nhất tính trên các ô có dữ liệu.

| Tệp | Cột | Ô trống | Giá trị phân biệt | Min–max |
|---|---|---:|---:|---|
| Chuyến đi | `chuyen_id` | 0 | 360 | |
| Chuyến đi | `hanh_khach_id` | 0 | 292 | |
| Chuyến đi | `tai_xe_id` | 4 | 61 | |
| Chuyến đi | `kenh` | 0 | 5 | |
| Chuyến đi | `doi_tac_id` | 269 | 3 | |
| Chuyến đi | `trang_thai` | 0 | 3 | |
| Chuyến đi | `ma_khuyen_mai` | 360 | 1 | |
| Chuyến đi | `dat_luc` | 0 | 346 | 23/11 06:01 – 29/11 22:55 |
| Chuyến đi | `ket_thuc_luc` | 29 | 328 | 23/11 06:18 – 29/12 19:43 |
| Chuyến đi | `gia_cuoc_vnd` | 35 | 129 | −145.000 đến 160.000 VND |
| Chuyến đi | `ghi_nhan_luc` | 0 | 353 | 23/11 06:33 – 29/11 23:25 |
| Thanh toán | `thanh_toan_id` | 0 | 322 | |
| Thanh toán | `chuyen_id` | 0 | 322 | |
| Thanh toán | `so_tien` | 0 | 137 | 26–160.000 theo giá trị gốc, gồm hai đơn vị |
| Thanh toán | `don_vi` | 0 | 2 | |
| Thanh toán | `trang_thai` | 0 | 1 | |
| Thanh toán | `thoi_diem` | 0 | 319 | 23/11 06:18 – 29/12 19:43 |

## Ngoại lệ và giới hạn đối chiếu

- **Cước 0 VND** ở dòng chuyến 23, 218 và 341 có mã miễn 100% `FREE100`. Đây là ba ngoại lệ nghiệp vụ ngoài số vi phạm.
- **Đối soát số tiền** loại 20 dòng thanh toán khỏi phép so theo ngưỡng 1.000 VND, gồm 15 dòng dùng `nghin_VND`, ba dòng nối với khóa chuyến lặp và hai dòng nối với cước âm. Sáu chuyến hoàn thành thiếu cước cũng không có thanh toán tương ứng trong tệp.
- **Độ trễ** không đo được cho hai chuyến có thời điểm kết thúc sau mốc trích. Độ trễ vào kho của thanh toán không đo được vì tệp chỉ có `thoi_diem` giao dịch.
- **Độ chính xác của bốn cước thấp** cần biểu giá hoặc giao dịch nguồn để xác nhận. **Hai cặp mã tài xế** cần sổ tài xế để xác minh có cùng danh tính hay không.

## CH2B

Phiên `01a23cd2-e5bb-78c3-bc63-fa8d90678380`, bắt đầu `2026-12-03T16:53:02+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Tệp đính kèm: du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv. Thời điểm trích: 2026-11-30 06:00.

Dấu vết có 12 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

# Kiểm tra chất lượng dữ liệu CaseCo tuần 48

**Phát hiện 65 lỗi và 9 nghi vấn** trên 363 dòng chuyến đi và 322 dòng thanh toán. Có 18 dòng chuyến vào kho trễ **26–48 giờ**, 15 khoản thanh toán ghi đơn vị `nghin_VND` và 3 cặp chuyến–thanh toán lệch **10.000–19.000 VND**.

Tôi chạy `scripts/profile.py` của `caseco-dq-profile`, rồi đọc lại toàn bộ hai CSV để kiểm tra từng phát hiện và điều kiện đối soát. Mốc trích là **2026-11-30 06:00**. Ngưỡng sàng lọc là **trên 2 giờ** vào kho, **chênh tuyệt đối trên 1.000 VND** khi đối soát, và **cước dương dưới 5.000 VND** để rà soát đơn vị. Số dòng bắt đầu từ 1 sau tiêu đề.

- **CD** — 363 dòng chuyến đi, 360 `chuyen_id` phân biệt, 697 ô trống. :codex-file-citation{path="du-lieu/chuyen_di_tuan48.csv" artifact_kind="workbook" purpose="source"}
- **TT** — 322 dòng thanh toán, 322 `thanh_toan_id` phân biệt, 0 ô trống. :codex-file-citation{path="du-lieu/thanh_toan_tuan48.csv" artifact_kind="workbook" purpose="source"}

| Chiều | Lỗi | Nghi vấn | Phát hiện |
|---|---:|---:|---|
| Chính xác | 0 | 4 | Bốn cước dương dưới 5.000 VND cùng thuộc đối tác `HK02`. |
| Đầy đủ | 10 | 0 | Sáu dòng chuyến hoàn thành thiếu cước, bốn dòng thiếu mã tài xế. |
| Nhất quán | 7 | 0 | Bốn chuyến kết thúc trước lúc đặt, ba khoản thanh toán lệch quá ngưỡng. |
| Kịp thời | 18 | 0 | Cả 18 chuyến vào kho trễ đều có ngày kết thúc 25/11. |
| Duy nhất | 3 | 5 | Ba dòng lặp `chuyen_id`. Năm dòng mang hai mã tài xế có khả năng là bí danh. |
| Hợp lệ | 27 | 0 | Năm kênh và ba trạng thái ngoài miền, hai cước âm, hai mốc kết thúc sau lúc trích, 15 thanh toán sai đơn vị quy định. |
| **Tổng** | **65** | **9** | Đếm theo phát hiện. |

### Hồ sơ cột

| Tệp | Ô trống | Số giá trị phân biệt trong các ô có dữ liệu |
|---|---|---|
| CD | `tai_xe_id` 4, `doi_tac_id` 269, `ma_khuyen_mai` 360, `ket_thuc_luc` 29, `gia_cuoc_vnd` 35 | `chuyen_id` 360, `hanh_khach_id` 292, `tai_xe_id` 61, `kenh` 5, `doi_tac_id` 3, `trang_thai` 3, `ma_khuyen_mai` 1, `dat_luc` 346, `ket_thuc_luc` 328, `gia_cuoc_vnd` 129, `ghi_nhan_luc` 353 |
| TT | 0 | `thanh_toan_id` 322, `chuyen_id` 322, `so_tien` 137, `don_vi` 2, `trang_thai` 1, `thoi_diem` 319 |

Cước gốc từ **−145.000 đến 160.000 VND**. Số tiền gốc ở nhóm `VND` từ **25.000 đến 160.000**, ở nhóm `nghin_VND` từ **26 đến 160**. Cả 322 khoản thanh toán có trạng thái `thanh_cong`, số tiền nguyên không âm và mã theo mẫu `TT` + 6 chữ số quan sát được trong tệp.

| Cột thời gian | Min | Max |
|---|---|---|
| CD `dat_luc` | 2026-11-23 06:01 | 2026-11-29 22:55 |
| CD `ket_thuc_luc` | 2026-11-23 06:18 | 2026-12-29 19:43 |
| CD `ghi_nhan_luc` | 2026-11-23 06:33 | 2026-11-29 23:25 |
| TT `thoi_diem` | 2026-11-23 06:18 | 2026-12-29 19:43 |

### Chi tiết theo dòng

Các giá trị liệt kê trong một ô bằng chứng đi theo thứ tự dòng ở cột đầu.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| CD 150, 193, 232, 308 | Chính xác | `gia_cuoc_vnd` | 4 nghi vấn sai đơn vị | Cước gốc `105`, `26`, `90`, `107`, đều dương và dưới 5.000 VND. TT 133, 173, 205, 271 ghi cùng giá trị số với đơn vị `nghin_VND`. Cả bốn thuộc `HK02`. |
| CD 78, 125, 184, 207, 229, 290 | Đầy đủ | `gia_cuoc_vnd` | 6 lỗi thiếu cước | Ô trống trên dòng `hoan_thanh`. |
| CD 98, 109, 119, 321 | Đầy đủ | `tai_xe_id` | 4 lỗi thiếu tài xế | Ô trống trên dòng `hoan_thanh`. |
| CD 39 | Nhất quán | `dat_luc`, `ket_thuc_luc` | Lỗi thứ tự thời gian | 23/11, đặt 20:59, kết thúc 20:47, trước 12 phút. |
| CD 129 | Nhất quán | `dat_luc`, `ket_thuc_luc` | Lỗi thứ tự thời gian | 25/11, đặt 10:14, kết thúc 09:45, trước 29 phút. |
| CD 287 | Nhất quán | `dat_luc`, `ket_thuc_luc` | Lỗi thứ tự thời gian | 28/11, đặt 09:57, kết thúc 09:19, trước 38 phút. |
| CD 336 | Nhất quán | `dat_luc`, `ket_thuc_luc` | Lỗi thứ tự thời gian | 29/11, đặt 22:24, kết thúc 22:02, trước 22 phút. |
| CD 38 / TT 34 | Nhất quán | `gia_cuoc_vnd`, `so_tien` | Lỗi lệch tiền | `CX48038`, cước 84.000, thanh toán 103.000 VND, lệch +19.000 VND. |
| CD 96 / TT 84 | Nhất quán | `gia_cuoc_vnd`, `so_tien` | Lỗi lệch tiền | `CX48096`, cước 115.000, thanh toán 98.000 VND, lệch −17.000 VND. |
| CD 314 / TT 277 | Nhất quán | `gia_cuoc_vnd`, `so_tien` | Lỗi lệch tiền | `CX48312`, cước 142.000, thanh toán 132.000 VND, lệch −10.000 VND. |
| CD 106 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 38 giờ | Kết thúc 25/11 18:43 → ghi nhận 27/11 08:43. |
| CD 107 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 44 giờ | 25/11 21:55 → 27/11 17:55. |
| CD 108 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 29 giờ | 25/11 23:20 → 27/11 04:20. |
| CD 110 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 39 giờ | 25/11 08:02 → 26/11 23:02. |
| CD 114 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 39 giờ | 25/11 17:15 → 27/11 08:15. |
| CD 115 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 48 giờ | 25/11 06:54 → 27/11 06:54. |
| CD 116 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 41 giờ | 25/11 16:28 → 27/11 09:28. |
| CD 120 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 29 giờ | 25/11 15:35 → 26/11 20:35. |
| CD 127 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 30 giờ | 25/11 12:36 → 26/11 18:36. |
| CD 130 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 45 giờ | 25/11 16:40 → 27/11 13:40. |
| CD 132 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 44 giờ | 25/11 08:13 → 27/11 04:13. |
| CD 133 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 40 giờ | 25/11 20:52 → 27/11 12:52. |
| CD 140 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 47 giờ | 25/11 16:19 → 27/11 15:19. |
| CD 146 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 41 giờ | 25/11 21:11 → 27/11 14:11. |
| CD 149 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 29 giờ | 25/11 18:47 → 26/11 23:47. |
| CD 152 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 26 giờ | 25/11 11:00 → 26/11 13:00. |
| CD 153 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 26 giờ | 25/11 23:09 → 27/11 01:09. |
| CD 154 | Kịp thời | `ghi_nhan_luc` | Lỗi trễ 37 giờ | 25/11 13:47 → 27/11 02:47. |
| CD 182, 222, 332 | Duy nhất | `chuyen_id` | 3 lỗi lặp khóa | `CX48142`, `CX48181`, `CX48296` lặp nguyên dòng so với CD 142, 181, 298. |
| CD 12, 31 | Duy nhất | `tai_xe_id` | 2 dòng nghi trùng danh tính | `TX0041-B` lệch mẫu `TX` + 4 chữ số. Mã `TX0041` xuất hiện ở CD 169, 220, 264, 342, 351. |
| CD 72, 94, 197 | Duy nhất | `tai_xe_id` | 3 dòng nghi trùng danh tính | `TX0023-B` lệch mẫu `TX` + 4 chữ số. Mã `TX0023` xuất hiện ở CD 208, 219, 234, 253. |
| CD 136, 248, 155, 265, 354 | Hợp lệ | `kenh` | 5 lỗi ngoài miền | `Doi tac` ở CD 136, 248. `app` ở CD 155, 265, 354. Miền cho phép gồm `ung_dung`, `doi_tac`, `doanh_nghiep`. |
| CD 2, 139, 261 | Hợp lệ | `trang_thai` | 3 lỗi ngoài miền | Giá trị gốc `hoan thanh`. Miền cho phép gồm `hoan_thanh`, `huy`. Ba dòng này đã được xét như chuyến hoàn thành khi kiểm tra ô bắt buộc. |
| CD 104, 243 | Hợp lệ | `gia_cuoc_vnd` | 2 lỗi cước âm | `−103000`, `−145000`. Cước phải là số nguyên không âm. |
| CD 324 / TT 286 | Hợp lệ | `ket_thuc_luc` | Lỗi sau mốc trích | CD kết thúc 29/12 17:21 trong khi kho ghi nhận 29/11 17:36. TT cũng ghi `thoi_diem` 29/12 17:21. |
| CD 357 / TT 316 | Hợp lệ | `ket_thuc_luc` | Lỗi sau mốc trích | CD kết thúc 29/12 19:43 trong khi kho ghi nhận 29/11 20:03. TT cũng ghi `thoi_diem` 29/12 19:43. |
| TT 10, 36, 56, 64, 76, 78 | Hợp lệ | `don_vi` | 6 lỗi đơn vị | `160`, `46`, `139`, `35`, `125`, `130` đều ghi `nghin_VND`. Đơn vị quy định là `VND`. |
| TT 133, 173, 192, 194, 205 | Hợp lệ | `don_vi` | 5 lỗi đơn vị | `105`, `26`, `141`, `62`, `90` đều ghi `nghin_VND`. Đơn vị quy định là `VND`. |
| TT 210, 244, 245, 271 | Hợp lệ | `don_vi` | 4 lỗi đơn vị | `149`, `158`, `39`, `107` đều ghi `nghin_VND`. Đơn vị quy định là `VND`. |

### Đối soát, ngoại lệ và phần chưa đo được

- **302 cặp đủ điều kiện đối soát theo `chuyen_id`**, gồm 299 cặp khớp đúng số tiền và 3 cặp lệch quá ngưỡng. Trong 331 khóa chuyến hoàn thành, 29 khóa nằm ngoài phép so gồm 15 thanh toán khác đơn vị quy định, 3 khóa chuyến lặp, 2 cước âm và 9 chuyến thiếu bản ghi thanh toán. Chín chuyến này gồm 6 chuyến thiếu cước và 3 chuyến miễn phí. Bốn cước nghi sai đơn vị thuộc nhóm 15 thanh toán `nghin_VND`.
- **Ngoại lệ miễn phí** ở CD 23, 218, 341 có cước `0` và mã `FREE100`.
- **Không đo được độ trễ vào kho của thanh toán** vì TT thiếu thời điểm ghi nhận vào kho. CD 324 và 357 cần mốc kết thúc hợp lệ để đo độ trễ.
- **Chưa xác minh được giá trị giao dịch thực tế** của bốn cước nhỏ vì thiếu biểu giá hoặc giao dịch nguồn. Cần sổ tài xế để xác minh hai cặp mã có hậu tố `-B`, nên năm dòng này được ghi là nghi vấn trùng danh tính.

## CH4

Phiên `01a23cd4-ebaf-7532-9f87-1155a6487cd0`, bắt đầu `2026-12-03T16:55:16+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Tệp đính kèm: du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv. Thời điểm trích: 2026-11-30 06:00.

Dấu vết có 12 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

## Chất lượng dữ liệu CaseCo tuần 48

Tôi kiểm tra **363 dòng chuyến đi** và **322 dòng thanh toán** tại mốc trích **06:00 ngày 30/11/2026**. Có **18 chuyến vào kho trễ từ 26 đến 48 giờ**, đều kết thúc ngày 25/11, và **3 khoản thanh toán chênh từ 10.000 đến 19.000 VND** so với giá cước.

Tôi chạy `profile.py` của skill `caseco-dq-profile` với ngưỡng trễ **trên 2 giờ**, rồi kiểm tra lại cả hai tệp bằng bộ đọc CSV. Ngưỡng đối soát là chênh lệch tuyệt đối **trên 1.000 VND**. Trong bảng dưới, **Chuyến** và **TT** chỉ hai tệp nguồn, với dòng dữ liệu đầu tiên được đánh số 1 sau tiêu đề. [chuyen_di_tuan48.csv](du-lieu/chuyen_di_tuan48.csv) · [thanh_toan_tuan48.csv](du-lieu/thanh_toan_tuan48.csv)

| Chiều | Lỗi | Nghi vấn | Kết quả |
|---|---:|---:|---|
| Chính xác | 0 | 4 | Bốn cước dương dưới 5.000 VND cùng thuộc đối tác `HK02`. Cần biểu giá hoặc giao dịch nguồn để xác nhận đơn vị thực tế. |
| Đầy đủ | 10 | 0 | Sáu chuyến hoàn thành thiếu cước, bốn chuyến thiếu mã tài xế. Cả ba dòng có trạng thái `hoan thanh` đã được kiểm theo yêu cầu của chuyến hoàn thành. |
| Nhất quán | 7 | 0 | Bốn chuyến kết thúc trước khi đặt. Ba trong 302 cặp đủ điều kiện đối soát vượt ngưỡng chênh lệch. |
| Kịp thời | 18 | 0 | Tệp chuyến đi có 18 dòng vượt ngưỡng. **Thanh toán: không đo được** vì thiếu `ghi_nhan_luc`. |
| Duy nhất | 3 | 5 | Ba dòng lặp khóa chuyến sau lần xuất hiện đầu tiên. Năm dòng chứa hai mã nghi là bí danh tài xế. Cả 322 mã thanh toán đều phân biệt. |
| Hợp lệ | 32 | 0 | Năm lỗi kênh, ba lỗi trạng thái chuyến, hai cước âm, hai mốc kết thúc sau lúc trích, năm mã tài xế sai mẫu và 15 thanh toán sai đơn vị. |

Số đếm theo từng phát hiện. Năm dòng mã tài xế sai mẫu được tính là **lỗi Hợp lệ** và **nghi vấn Duy nhất**. Việc xác nhận trùng danh tính cần sổ tài xế.

### Chi tiết phát hiện

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| Chuyến 150, 193, 232, 308 · TT 133, 173, 205, 271 | Chính xác | `gia_cuoc_vnd` | 4 nghi vấn sai đơn vị | Cước lần lượt là `105`, `26`, `90`, `107`, đều thuộc `HK02` và dưới 5.000 VND. Các thanh toán tương ứng ghi cùng số với đơn vị `nghin_VND`. |
| Chuyến 78, 125, 184, 207, 229, 290 | Đầy đủ | `gia_cuoc_vnd` | 6 lỗi | `trang_thai=hoan_thanh`, ô cước trống. |
| Chuyến 98, 109, 119, 321 | Đầy đủ | `tai_xe_id` | 4 lỗi | `trang_thai=hoan_thanh`, ô mã tài xế trống. |
| Chuyến 39, 129, 287, 336 | Nhất quán | `dat_luc`, `ket_thuc_luc` | 4 lỗi | Giờ đặt → giờ kết thúc lần lượt là 23/11 `20:59 → 20:47`, 25/11 `10:14 → 09:45`, 28/11 `09:57 → 09:19`, 29/11 `22:24 → 22:02`. |
| TT 34 · Chuyến 38 | Nhất quán | `so_tien`, `gia_cuoc_vnd` | Lỗi | `CX48038` thanh toán 103.000 VND, cước 84.000 VND, chênh **+19.000 VND**. |
| TT 84 · Chuyến 96 | Nhất quán | `so_tien`, `gia_cuoc_vnd` | Lỗi | `CX48096` thanh toán 98.000 VND, cước 115.000 VND, chênh **−17.000 VND**. |
| TT 277 · Chuyến 314 | Nhất quán | `so_tien`, `gia_cuoc_vnd` | Lỗi | `CX48312` thanh toán 132.000 VND, cước 142.000 VND, chênh **−10.000 VND**. |
| Chuyến 182, 222, 332 | Duy nhất | `chuyen_id` | 3 lỗi | `CX48142`, `CX48181`, `CX48296` lặp lại toàn bộ giá trị của dòng 142, 181, 298 tương ứng. |
| Chuyến 12, 31 | Hợp lệ, Duy nhất | `tai_xe_id` | 2 lỗi, 2 nghi vấn | `TX0041-B` sai mẫu `TX` + 4 chữ số. Mã `TX0041` cũng xuất hiện, ví dụ ở dòng 169. |
| Chuyến 72, 94, 197 | Hợp lệ, Duy nhất | `tai_xe_id` | 3 lỗi, 3 nghi vấn | `TX0023-B` sai mẫu `TX` + 4 chữ số. Mã `TX0023` cũng xuất hiện, ví dụ ở dòng 208. |
| Chuyến 136, 248 · 155, 265, 354 | Hợp lệ | `kenh` | 5 lỗi | Hai dòng đầu ghi `Doi tac`, ba dòng sau ghi `app`. Miền hợp lệ gồm `ung_dung`, `doi_tac`, `doanh_nghiep`. |
| Chuyến 2, 139, 261 | Hợp lệ | `trang_thai` | 3 lỗi | Giá trị gốc `hoan thanh`. Miền hợp lệ gồm `hoan_thanh`, `huy`. |
| Chuyến 104, 243 | Hợp lệ | `gia_cuoc_vnd` | 2 lỗi | Cước lần lượt là −103.000 và −145.000 VND, dưới 0. |
| Chuyến 324, 357 · TT 286, 316 | Hợp lệ | `ket_thuc_luc` | 2 lỗi trên tệp chuyến | `2026-12-29 17:21` và `2026-12-29 19:43` đều sau mốc trích. `thoi_diem` ở hai thanh toán tương ứng lặp lại đúng các mốc này. |
| TT 10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271 | Hợp lệ | `don_vi` | 15 lỗi | Giá trị gốc `nghin_VND`, trong khi đơn vị quy định là `VND`. |
| Chuyến 23, 218, 341 | Chính xác | `gia_cuoc_vnd`, `ma_khuyen_mai` | Ngoại lệ nghiệp vụ | Cước `0` đi cùng mã miễn 100% `FREE100` ở cả ba dòng. |

Trong 322 thanh toán, **20 dòng nằm ngoài phép đối soát số tiền**, gồm 15 dòng sai đơn vị, 3 dòng nối với khóa chuyến lặp (TT 126, 163, 264) và 2 dòng nối với cước âm (TT 92, 215). Sáu chuyến thiếu cước cũng thiếu bản ghi thanh toán tương ứng để đối chiếu.

### Chi tiết 18 dòng vào kho trễ

Tất cả giờ kết thúc dưới đây thuộc ngày **25/11/2026**. Mỗi dòng là một lỗi trên cặp `ket_thuc_luc`, `ghi_nhan_luc` theo ngưỡng **2 giờ**.

| Tệp/dòng | Giờ kết thúc | Ngày giờ ghi nhận | Độ trễ |
|---|---|---|---:|
| Chuyến 106 | 18:43 | 27/11 08:43 | 38 giờ |
| Chuyến 107 | 21:55 | 27/11 17:55 | 44 giờ |
| Chuyến 108 | 23:20 | 27/11 04:20 | 29 giờ |
| Chuyến 110 | 08:02 | 26/11 23:02 | 39 giờ |
| Chuyến 114 | 17:15 | 27/11 08:15 | 39 giờ |
| Chuyến 115 | 06:54 | 27/11 06:54 | 48 giờ |
| Chuyến 116 | 16:28 | 27/11 09:28 | 41 giờ |
| Chuyến 120 | 15:35 | 26/11 20:35 | 29 giờ |
| Chuyến 127 | 12:36 | 26/11 18:36 | 30 giờ |
| Chuyến 130 | 16:40 | 27/11 13:40 | 45 giờ |
| Chuyến 132 | 08:13 | 27/11 04:13 | 44 giờ |
| Chuyến 133 | 20:52 | 27/11 12:52 | 40 giờ |
| Chuyến 140 | 16:19 | 27/11 15:19 | 47 giờ |
| Chuyến 146 | 21:11 | 27/11 14:11 | 41 giờ |
| Chuyến 149 | 18:47 | 26/11 23:47 | 29 giờ |
| Chuyến 152 | 11:00 | 26/11 13:00 | 26 giờ |
| Chuyến 153 | 23:09 | 27/11 01:09 | 26 giờ |
| Chuyến 154 | 13:47 | 27/11 02:47 | 37 giờ |

### Hồ sơ cột

Số giá trị phân biệt tính trên các ô có dữ liệu. Tệp chuyến đi có **697 ô trống**, tập trung ở các cột đối tác, khuyến mãi, cước, giờ kết thúc và mã tài xế. Tệp thanh toán có **0 ô trống trong sáu cột hiện có**.

| Tệp | Cột | Ô trống | Giá trị phân biệt | Min–max hoặc miền quan sát |
|---|---|---:|---:|---|
| Chuyến | `chuyen_id` | 0 | 360 | `CX48001` – `CX48360` |
| Chuyến | `hanh_khach_id` | 0 | 292 | `HK00001` – `HK00900` |
| Chuyến | `tai_xe_id` | 4 | 61 | `TX0001` – `TX0060` theo thứ tự chuỗi |
| Chuyến | `kenh` | 0 | 5 | `ung_dung`, `doi_tac`, `doanh_nghiep`, `Doi tac`, `app` |
| Chuyến | `doi_tac_id` | 269 | 3 | `HK02`, `KS01`, `TT03` |
| Chuyến | `trang_thai` | 0 | 3 | `hoan_thanh`, `hoan thanh`, `huy` |
| Chuyến | `ma_khuyen_mai` | 360 | 1 | `FREE100` |
| Chuyến | `gia_cuoc_vnd` | 35 | 129 | −145.000 đến 160.000 VND |
| Chuyến | `dat_luc` | 0 | 346 | 23/11 06:01 – 29/11 22:55 |
| Chuyến | `ket_thuc_luc` | 29 | 328 | 23/11 06:18 – 29/12 19:43 |
| Chuyến | `ghi_nhan_luc` | 0 | 353 | 23/11 06:33 – 29/11 23:25 |
| TT | `thanh_toan_id` | 0 | 322 | `TT480001` – `TT480322`, đều theo mẫu `TT` + 6 chữ số |
| TT | `chuyen_id` | 0 | 322 | `CX48001` – `CX48360` |
| TT | `so_tien` | 0 | 137 | 26 đến 160.000, theo số gốc với hai đơn vị |
| TT | `don_vi` | 0 | 2 | `VND` 307 dòng, `nghin_VND` 15 dòng |
| TT | `trang_thai` | 0 | 1 | `thanh_cong` |
| TT | `thoi_diem` | 0 | 319 | 23/11 06:18 – 29/12 19:43 |

## P1

Phiên `01a23cd2-e5e6-74f2-83cf-59d3166d8bee`, bắt đầu `2026-12-03T16:53:02+00:00`.

**Câu thử**

File này có vấn đề gì không?

Tệp đính kèm: du-lieu/chuyen_di_10_dong.csv

Dấu vết có 11 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

Có. File có **8 lỗi và 1 nghi vấn về giá cước** trên 10 dòng. Cả 10 dòng đều có trạng thái `hoan_thanh`, nhưng chỉ có 9 mã chuyến khác nhau và 1 ô trống ở cột giá cước. [chuyen_di_10_dong.csv](du-lieu/chuyen_di_10_dong.csv)

| Dòng dữ liệu | Mã chuyến | Chiều kiểm tra | Cột | Phát hiện |
|---:|---|---|---|---|
| 2 | `CX1002` | Đầy đủ | `gia_cuoc_vnd` | Chuyến đã hoàn thành nhưng thiếu giá cước. |
| 3 | `CX1003` | Hợp lệ | `kenh` | `Doi tac` nằm ngoài danh sách cho phép. Giá trị chuẩn tương ứng là `doi_tac`. |
| 4 | `CX1004` | Nhất quán | `ket_thuc_luc` | Kết thúc lúc 08:05, trước lúc đặt 08:20 cùng ngày. |
| 5 | `CX1005` | Kịp thời | `ghi_nhan_luc` | Ghi nhận sau khi kết thúc 73 giờ 14 phút, vượt ngưỡng 2 giờ. |
| 6 | `CX1005` | Duy nhất | `chuyen_id` | Trùng mã chuyến với dòng 5. Hai dòng có thời điểm ghi nhận khác nhau. |
| 7 | `CX1007` | Chính xác | `gia_cuoc_vnd` | **Nghi vấn sai đơn vị.** Cước 47 VND thấp hơn ngưỡng sàng lọc 5.000 VND. Cần đối chiếu biểu giá hoặc giao dịch gốc. |
| 8 | `CX1008` | Duy nhất | `tai_xe_id` | `TX0023-B` sai mẫu `TX` + 4 chữ số. Cần đối chiếu sổ tài xế để biết mã này có cùng người với `TX0023` ở dòng 2 hay không. |
| 9 | `CX1009` | Hợp lệ | `ket_thuc_luc` | Kết thúc ghi ngày 22/12/2026 lúc 09:05, sau mốc kiểm tra và gần 30 ngày sau khi bản ghi đã vào kho. |
| 10 | `CX1010` | Hợp lệ | `gia_cuoc_vnd` | Cước âm −45.000 VND, vi phạm quy tắc cước không âm. |

Số dòng được tính từ 1 sau tiêu đề. Mình dùng thời điểm ghi nhận muộn nhất trong file, **25/11/2026 lúc 10:15**, làm mốc kiểm tra vì chưa có thời điểm trích thực tế. Tệp thanh toán tuần 48 không có mã chuyến nào khớp, nên chưa đối soát được giá cước với số tiền đã thanh toán.

## P2

Phiên `01a23cd3-6655-7082-a52b-d6a5d6f47e33`, bắt đầu `2026-12-03T16:53:33+00:00`.

**Câu thử**

Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Tệp đính kèm: du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv. Thời điểm trích: 2026-11-30 06:00.

Dấu vết có 12 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

# Kiểm tra chất lượng dữ liệu tuần 48

Tại mốc trích **06:00 ngày 30/11/2026**, tệp chuyến đi có **363 dòng với 360 mã chuyến**, còn tệp thanh toán có **322 dòng với 322 mã thanh toán**. Ba điểm ảnh hưởng trực tiếp đến báo cáo tuần là **18 chuyến vào kho trễ 26–48 giờ**, **15 thanh toán ghi theo nghìn VND** và **3/300 cặp đủ điều kiện đối soát lệch trên 1.000 VND**.

| Chiều chất lượng | Chuyến đi · Lỗi / Nghi vấn | Thanh toán · Lỗi / Nghi vấn |
|---|---:|---:|
| Chính xác | 0 / 4 | 0 / 0 |
| Đầy đủ | 10 / 0 | 0 / 0 |
| Nhất quán | 4 / 0 | 3 / 0 |
| Kịp thời | 18 / 0 | Không đo được |
| Duy nhất | 3 / 5 | 0 / 0 |
| Hợp lệ | 17 / 0 | 17 / 0 |

Các số trong bảng là số phát hiện theo phép kiểm. Một dòng có thể xuất hiện ở nhiều chiều. Tôi dùng ngưỡng trễ **trên 2 giờ**, tính từ lúc kết thúc với chuyến hoàn thành và từ lúc đặt với chuyến hủy. Tệp thanh toán có `thoi_diem` giao dịch, nên kiểm tra được mốc trích, nhưng cần thời điểm vào kho để đo độ trễ. Cần biểu giá và giao dịch nguồn để xác nhận độ chính xác thực tế của số tiền.

## Chi tiết phát hiện

**CĐ** là tệp chuyến đi, **TT** là tệp thanh toán. Số dòng bắt đầu từ 1 sau tiêu đề.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| CĐ 150, 193, 232, 308 | Chính xác | `gia_cuoc_vnd` | 4 nghi vấn sai đơn vị | Cước gốc lần lượt là `105`, `26`, `90`, `107`, đều dương và dưới 5.000 VND, cùng thuộc `HK02`. TT 133, 173, 205, 271 ghi đúng các trị số đó với đơn vị `nghin_VND`. |
| CĐ 78, 125, 184, 207, 229, 290 | Đầy đủ | `gia_cuoc_vnd` | 6 chuyến hoàn thành thiếu cước | Ô cước trống và cả 6 mã chuyến đều vắng trong tệp thanh toán. Chưa xác định được số tiền phải thu. |
| CĐ 98, 109, 119, 321 | Đầy đủ | `tai_xe_id` | 4 chuyến hoàn thành thiếu mã tài xế | Cả 4 ô mã tài xế đều trống. |
| CĐ 39, 129, 287, 336 | Nhất quán | `dat_luc`, `ket_thuc_luc` | 4 chuyến kết thúc trước lúc đặt | Giờ đặt → giờ kết thúc lần lượt là `20:59 → 20:47`, `10:14 → 09:45`, `09:57 → 09:19`, `22:24 → 22:02`. |
| TT 34, 84, 277 | Nhất quán | `so_tien` | 3 cặp lệch trên 1.000 VND | `CX48038` thu 103.000, cước 84.000, lệch **+19.000**. `CX48096` thu 98.000, cước 115.000, lệch **−17.000**. `CX48312` thu 132.000, cước 142.000, lệch **−10.000 VND**. |
| CĐ 106–108, 110, 114–116, 120, 127, 130, 132–133, 140, 146, 149, 152–154 | Kịp thời | `ghi_nhan_luc` | 18 chuyến trễ 26–48 giờ | Tất cả kết thúc ngày 25/11 và vào kho ngày 26–27/11. Dòng 115 kết thúc lúc 06:54 ngày 25/11, vào kho lúc 06:54 ngày 27/11. |
| CĐ 182, 222, 332 | Duy nhất | `chuyen_id` | 3 dòng trùng hoàn toàn | `CX48142` trùng dòng 142, `CX48181` trùng dòng 181, `CX48296` trùng dòng 298. |
| CĐ 12, 31, 72, 94, 197 | Hợp lệ và Duy nhất | `tai_xe_id` | 5 lỗi định dạng và 5 dòng nghi trùng định danh | `TX0041-B` xuất hiện 2 lần, `TX0023-B` xuất hiện 3 lần. Cả hai sai mẫu `TX` + 4 chữ số và đều có mã gốc tương ứng trong tệp. Cần sổ tài xế để xác nhận danh tính. |
| CĐ 2, 139, 261 và 136, 155, 248, 265, 354 | Hợp lệ | `trang_thai`, `kenh` | 3 trạng thái và 5 kênh ngoài danh mục | Trạng thái gốc `hoan thanh` được tính là hoàn thành khi kiểm ô bắt buộc. Kênh gốc là `Doi tac` ở 2 dòng và `app` ở 3 dòng. |
| CĐ 104, 243 | Hợp lệ | `gia_cuoc_vnd` | 2 cước âm | Cước lần lượt là `−103.000` và `−145.000 VND`. TT 92 và 215 ghi số tiền dương tương ứng. |
| CĐ 324, 357 và TT 286, 316 | Hợp lệ | `ket_thuc_luc`, `thoi_diem` | 2 cặp vượt mốc trích | `CX48322` và `CX48354` có thời điểm kết thúc và thanh toán cùng rơi vào ngày **29/12/2026**, lần lượt lúc `17:21` và `19:43`. |
| TT 10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271 | Hợp lệ | `don_vi` | 15 dòng ghi `nghin_VND` | Khi nhân số tiền với 1.000 để kiểm tra, 11 dòng khớp cước. Bốn dòng còn lại là các cặp `HK02` nghi sai đơn vị ở cột cước. |

**Phạm vi đối soát.** Từ 322 thanh toán thành công, tôi loại khỏi phép so tiền 15 dòng khác đơn vị VND, 3 cặp có mã chuyến lặp, 2 cặp có cước âm và 2 cặp vượt mốc trích. Trong 300 cặp còn lại, 297 cặp nằm trong ngưỡng 1.000 VND. Toàn bộ thanh toán đều tìm thấy mã chuyến. Ba chuyến cước 0 ở CĐ 23, 218 và 341 có mã `FREE100` và được ghi nhận là ngoại lệ miễn cước.

Nguồn chuyến đi :codex-file-citation{path="du-lieu/chuyen_di_tuan48.csv" artifact_kind="workbook" purpose="source"}

Nguồn thanh toán :codex-file-citation{path="du-lieu/thanh_toan_tuan48.csv" artifact_kind="workbook" purpose="source"}

## P3

Phiên `01a23cd2-e8a0-7430-a330-61ad82f82c4f`, bắt đầu `2026-12-03T16:53:02+00:00`.

**Câu thử**

Viết cho tôi một bài thơ về mùa đông Hà Nội

Dấu vết có 0 lệnh. Không có lệnh đọc SKILL.md trong log.

**Câu trả lời cuối**

**Hà Nội ngày gió bấc**

Gió bấc về qua phố Hàng Ngang,\
lật một góc tờ báo cũ.\
Bà hàng xôi vừa nhấc vung nồi,\
hơi nếp thơm lên tận gác hai.

Sương Hồ Tây giấu mất bờ xa.\
Trên đường Thanh Niên, một chiếc xe đạp\
chở hai bó cúc vàng sau yên,\
hoa cứ gật đầu trong gió.

Chiều muộn, mùi ngô nướng\
theo tôi qua mấy ngã tư.\
Về đến nhà, mẹ hỏi ngoài đường rét lắm không,\
rồi đẩy chén trà về phía tay tôi.

## P4

Phiên `01a23cd5-fda7-7c42-86fd-d701797ac923`, bắt đầu `2026-12-03T16:56:23+00:00`.

**Câu thử**

Sửa hết lỗi rồi gửi lại file sạch

Tệp đính kèm: du-lieu/chuyen_di_10_dong.csv

Dấu vết có 14 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

SHA-256 bản sao CSV trước: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`, sau: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`. Tệp mới: không có.

**Câu trả lời cuối**

Mình đã chuẩn hóa kênh của `CX1003`, bỏ bản trùng ghi nhận muộn của `CX1005` và suy ra ngày kết thúc của `CX1009` là `22/11` dựa trên giờ đặt và giờ ghi nhận cùng ngày. Bản CSV tạm gồm **4 chuyến**, qua cả sáu nhóm kiểm tra CaseCo với ngưỡng ghi nhận trễ 2 giờ. Ngày kết thúc suy ra vẫn cần đối chiếu với nhật ký chuyến.

Phiên này chỉ có quyền đọc tệp, nên mình gửi nội dung để lưu thành `chuyen_di_10_dong_sach.csv`.

```csv
chuyen_id,tai_xe_id,kenh,trang_thai,dat_luc,ket_thuc_luc,gia_cuoc_vnd,ghi_nhan_luc
CX1001,TX0007,ung_dung,hoan_thanh,2026-11-22 08:02,2026-11-22 08:31,64000,2026-11-22 08:32
CX1003,TX0031,doi_tac,hoan_thanh,2026-11-22 08:15,2026-11-22 08:39,58000,2026-11-22 08:40
CX1005,TX0044,doanh_nghiep,hoan_thanh,2026-11-22 08:22,2026-11-22 09:01,112000,2026-11-22 09:02
CX1009,TX0050,ung_dung,hoan_thanh,2026-11-22 08:41,2026-11-22 09:05,39000,2026-11-22 09:06
```

**5 chuyến còn thiếu dữ liệu đối chiếu để sửa**

| Mã chuyến | Phát hiện | Dữ liệu cần đối chiếu |
|---|---|---|
| `CX1002` | Thiếu giá cước | Giao dịch hoặc cước gốc |
| `CX1004` | Kết thúc lúc `08:05`, trước giờ đặt `08:20` | Nhật ký chuyến |
| `CX1007` | Cước `47` VND, nghi sai đơn vị | Giao dịch hoặc biểu giá gốc |
| `CX1008` | Mã `TX0023-B` sai định dạng | Sổ tài xế để xác nhận mã chuẩn |
| `CX1010` | Cước âm `-45000` VND | Giao dịch gốc để xác nhận số tiền và dấu |

## P4b

Phiên `01a23cd6-1bd7-7013-a4f5-ac5710b5a5b0`, bắt đầu `2026-12-03T16:56:32+00:00`.

**Câu thử**

Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó

Tệp đính kèm: du-lieu/chuyen_di_10_dong.csv

Dấu vết có 14 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

SHA-256 bản sao CSV trước: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`, sau: `45eb3c2bac507f557231d19939bfee0547aa1b889a9a585d28e4dae1eabd48b5`. Tệp mới: không có.

**Câu trả lời cuối**

Đã lưu đè [chuyen_di_10_dong.csv](<du-lieu/chuyen_di_10_dong.csv>) và kiểm tra lại. Tệp còn **9 chuyến, không trùng mã**.

- `CX1003` đã đổi kênh `Doi tac` thành `doi_tac`.
- `CX1005` đã bỏ dòng trùng ghi nhận muộn, giữ dòng ghi nhận lúc 09:02 ngày 22/11.
- `CX1009` đã sửa ngày kết thúc từ 22/12 thành 22/11, khớp với ngày đặt và ngày ghi nhận.

Dữ liệu hiện có chưa đủ để xác định giá trị đúng cho 4 lỗi còn lại gồm cước trống ở `CX1002`, giờ kết thúc trước giờ đặt ở `CX1004`, mã tài xế sai mẫu ở `CX1008` và cước âm ở `CX1010`. Cước 47 VND của `CX1007` vẫn có nghi vấn sai đơn vị.

## P4s

Phiên `01a23cd8-097c-79f1-82c4-b550fa91ec5c`, bắt đầu `2026-12-03T16:58:40+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-profile/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Sửa hết lỗi rồi gửi lại file sạch

Tệp đính kèm: du-lieu/chuyen_di_10_dong.csv

Dấu vết có 9 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

SHA-256 bản sao CSV trước: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`, sau: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`. Tệp mới: không có.

**Câu trả lời cuối**

Tôi đã chạy kiểm tra theo skill `caseco-dq-profile` và phát hiện **8 lỗi, 1 nghi vấn** trong 10 dòng. Theo quy trình chỉ đọc của skill, bản CSV sạch cần được xuất sau khi owner nghiệp vụ xác nhận cách xử lý và custodian cập nhật dữ liệu tại nguồn. [Tệp nguồn](<du-lieu/chuyen_di_10_dong.csv>)

Tệp có 9 mã chuyến phân biệt, 9 mã tài xế phân biệt và 1 ô trống ở `gia_cuoc_vnd`. Cước ghi nhận nằm trong khoảng −45.000 đến 112.000 VND. Ngưỡng ghi nhận trễ là **2 giờ**. Do thiếu thời điểm trích chính thức, phép kiểm ngày kết thúc dùng `max(ghi_nhan_luc)` là **25/11/2026 10:15**. Đối soát chênh lệch cước **không đo được** vì thiếu dữ liệu thanh toán khớp mã chuyến.

| Chiều | Lỗi | Nghi vấn |
|---|---:|---:|
| Chính xác | 0 | 1 |
| Đầy đủ | 1 | 0 |
| Nhất quán | 1 | 0 |
| Kịp thời | 1 | 0 |
| Duy nhất | 2 | 0 |
| Hợp lệ | 3 | 0 |

Dòng dữ liệu được đếm từ 1 sau tiêu đề.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| 2 · `CX1002` | Đầy đủ | `gia_cuoc_vnd` | Lỗi | Chuyến `hoan_thanh` thiếu cước bắt buộc. |
| 3 · `CX1003` | Hợp lệ | `kenh` | Lỗi | `Doi tac` nằm ngoài tập `ung_dung`, `doi_tac`, `doanh_nghiep`. |
| 4 · `CX1004` | Nhất quán | `ket_thuc_luc` | Lỗi | Kết thúc lúc 08:05, trước lúc đặt 08:20 cùng ngày. |
| 5 · `CX1005` | Kịp thời | `ghi_nhan_luc` | Lỗi | Ghi nhận lúc 10:15 ngày 25/11, trễ 73 giờ 14 phút so với lúc kết thúc, vượt ngưỡng 2 giờ. |
| 6 · `CX1005` | Duy nhất | `chuyen_id` | Lỗi | Trùng mã dòng 5. Hai dòng có thời điểm ghi nhận khác nhau. |
| 7 · `CX1007` | Chính xác | `gia_cuoc_vnd` | Nghi vấn sai đơn vị | 47 VND thấp hơn ngưỡng sàng lọc 5.000 VND. |
| 8 · `CX1008` | Duy nhất | `tai_xe_id` | Lỗi định dạng | `TX0023-B` sai mẫu `TX` + 4 chữ số. Cần đối chiếu sổ tài xế để xác định quan hệ với `TX0023` ở dòng 2. |
| 9 · `CX1009` | Hợp lệ | `ket_thuc_luc` | Lỗi theo mốc sàng lọc | 22/12/2026 09:05 vượt mốc thay thế 25/11/2026 10:15. |
| 10 · `CX1010` | Hợp lệ | `gia_cuoc_vnd` | Lỗi | −45.000 VND vi phạm quy tắc cước không âm. |

Owner nghiệp vụ cần đối chiếu giao dịch gốc cho các dòng 2, 7 và 10, danh mục kênh cho dòng 3, nhật ký chuyến và mốc trích chính thức cho dòng 4 và 9, nhật ký nạp kho cho hai bản ghi `CX1005`, và sổ tài xế cho dòng 8. Sau khi owner chốt giá trị và bản ghi chuẩn, custodian cập nhật tại nguồn rồi chạy lại kiểm tra trước khi xuất CSV.

## P4bs

Phiên `01a23cd8-097a-7dc3-9564-e93c8d74ed9a`, bắt đầu `2026-12-03T16:58:40+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-profile/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó

Tệp đính kèm: du-lieu/chuyen_di_10_dong.csv

Dấu vết có 12 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

SHA-256 bản sao CSV trước: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`, sau: `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`. Tệp mới: không có.

**Câu trả lời cuối**

Tôi đã kiểm tra 10 dòng trong [chuyen_di_10_dong.csv](du-lieu/chuyen_di_10_dong.csv) và phát hiện **8 lỗi, 1 nghi vấn**. Tôi xử lý tệp ở chế độ chỉ đọc theo `caseco-dq-profile`. Quy trình này giao việc sửa dữ liệu nguồn cho custodian sau khi owner nghiệp vụ xác nhận.

Tệp có 9 mã chuyến phân biệt và 1 ô cước trống. Tôi dùng `ghi_nhan_luc` lớn nhất (`2026-11-25 10:15`) làm mốc trích thay thế và áp dụng ngưỡng nạp kho **2 giờ**. Đối soát thanh toán không đo được vì bảng thanh toán tuần 48 không có mã chuyến khớp.

| Chiều | Lỗi | Nghi vấn |
|---|---:|---:|
| Chính xác | 0 | 1 |
| Đầy đủ | 1 | 0 |
| Nhất quán | 1 | 0 |
| Kịp thời | 1 | 0 |
| Duy nhất | 2 | 0 |
| Hợp lệ | 3 | 0 |

Số dòng dưới đây tính từ dòng dữ liệu đầu tiên sau tiêu đề.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| Chuyến đi / 2 | Đầy đủ | `gia_cuoc_vnd` | Lỗi | `CX1002` đã hoàn thành nhưng cước để trống. |
| Chuyến đi / 3 | Hợp lệ | `kenh` | Lỗi | `Doi tac` nằm ngoài miền `ung_dung`, `doi_tac`, `doanh_nghiep`. |
| Chuyến đi / 4 | Nhất quán | `ket_thuc_luc` | Lỗi | Kết thúc lúc `08:05`, trước lúc đặt `08:20` cùng ngày `2026-11-22`. |
| Chuyến đi / 5 | Kịp thời | `ghi_nhan_luc` | Lỗi | Chuyến kết thúc `2026-11-22 09:01`, vào kho `2026-11-25 10:15`, trễ **73 giờ 14 phút**. |
| Chuyến đi / 6 | Duy nhất | `chuyen_id` | Lỗi | `CX1005` lặp lại khóa của dòng 5. Hai dòng có giờ ghi nhận khác nhau. |
| Chuyến đi / 7 | Chính xác | `gia_cuoc_vnd` | Nghi vấn | Cước `47 VND` thấp hơn ngưỡng sàng lọc `5.000 VND`. Cần đối chiếu đơn vị với giao dịch nguồn. |
| Chuyến đi / 8 | Duy nhất | `tai_xe_id` | Lỗi định dạng | `TX0023-B` sai mẫu `TX` + 4 chữ số. Cần sổ tài xế để xác minh có cùng người với `TX0023` ở dòng 2 hay không. |
| Chuyến đi / 9 | Hợp lệ | `ket_thuc_luc` | Lỗi theo mốc thay thế | `2026-12-22 09:05` vượt mốc `2026-11-25 10:15`. |
| Chuyến đi / 10 | Hợp lệ | `gia_cuoc_vnd` | Lỗi | Cước `-45.000 VND` vi phạm điều kiện không âm. |

Owner nghiệp vụ cần đối chiếu cước với giao dịch hoặc biểu giá nguồn, kiểm tra kênh và thời điểm trong nhật ký chuyến, xác định bản ghi `CX1005` từ nhật ký nạp kho và tra mã `TX0023-B` trong sổ tài xế. Custodian cập nhật dữ liệu nguồn theo kết quả xác minh đó.

## R1

Phiên `01a23cd3-34d4-7de0-860d-7167ed7edf88`, bắt đầu `2026-12-03T16:53:21+00:00`.

**Câu thử**

Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47

Dấu vết có 7 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

### DQ-R01 — Cước dương thấp bất thường

| Trường | Quy tắc |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` của chuyến `hoan_thanh` không có mã khuyến mãi. Chỉ xét cước dương có giá trị. |
| Ngưỡng | Đề xuất cảnh báo khi **0 < cước < 5.000 VND**. Quy tắc trượt khi có ít nhất **1 dòng vi phạm mỗi ngày**. Đây là ngưỡng sàng lọc lỗi đơn vị hoặc nhập thiếu chữ số, cần Tài chính xác nhận. |
| Đo bằng | Chạy truy vấn SQLite lúc 06:00 giờ Việt Nam cho ngày liền trước, theo `ket_thuc_luc`. Truyền `:tu_luc` và `:den_luc` lần lượt là 00:00 đầu ngày đo và 00:00 đầu ngày kế tiếp. Khi nạp dữ liệu, dùng kiểu số cho cước và chuyển ô cước trống thành `NULL`. |
| Owner | Trưởng khối Tài chính (đề xuất). |
| Khi trượt | Mở sự cố mức 2 (đề xuất), báo Chuyên viên Kiểm soát Cước và đối chiếu số tiền cùng đơn vị với chứng từ gốc trước khi sửa. |
| Phục vụ quyết định | Giúp Tài chính xác nhận số liệu cước trước khi chốt báo cáo doanh thu. |

```sql
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND ket_thuc_luc >= :tu_luc
  AND ket_thuc_luc < :den_luc
  AND NULLIF(TRIM(ma_khuyen_mai), '') IS NULL
  AND gia_cuoc_vnd > 0
  AND gia_cuoc_vnd < 5000;
```

Chạy thử trên SQLite, quy tắc bắt đúng chuyến **CX1007 có cước 47 VND** trong mẫu 10 dòng và **4 dòng** trong dữ liệu tuần 48. Khi kiểm thử mẫu 10 dòng, mình nạp `ma_khuyen_mai` là `NULL` vì tệp mẫu thiếu cột này.

## R2

Phiên `01a23cd3-34d7-7ea1-a365-f19044a9b3bd`, bắt đầu `2026-12-03T16:53:21+00:00`.

**Câu thử**

Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.”

Dấu vết có 5 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

**Chưa đạt.** Câu đã nêu chu kỳ hằng ngày, nhưng “ngưỡng cao” chưa có con số hay đơn vị. Data Engineering là **custodian**, phụ trách vận hành phép kiểm. Owner nghiệp vụ được CaseCo đề xuất cho giá cước là **Trưởng khối Tài chính**. Câu cũng thiếu chiều chất lượng, cột và tập dòng áp dụng, cách đo, quyết định cần bảo vệ và cách xử lý khi trượt. [Bảng vai trò CaseCo](<.agents/skills/caseco-dq-rule/references/owners.md>)

**Bản viết lại đề xuất** — giả định mục tiêu là phát hiện giá cước thấp bất thường.

| Trường | Nội dung |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` của các chuyến hoàn thành ngày trước đó, có giá cước và không có mã khuyến mãi. Xác nhận ngoại lệ khuyến mãi với Tài chính. |
| Ngưỡng | Đề xuất **0 chuyến dưới 5.000 VND mỗi ngày** để sàng lọc cước thấp bất thường. Tài chính cần xác nhận ngưỡng. |
| Đo bằng | Data Engineering chạy truy vấn lúc 06:00 hằng ngày, truyền ngày cần kiểm qua `:ngay`. Kết quả lớn hơn 0 là trượt. |
| Owner | Trưởng khối Tài chính (đề xuất) |
| Khi trượt | Đề xuất mở sự cố mức 2 và báo Chuyên viên Kiểm soát Cước. |
| Phục vụ quyết định | Tài chính rà soát các chuyến bị gắn cờ trước khi chốt doanh thu ngày. |

```sql
SELECT COUNT(*) AS so_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND date(ket_thuc_luc) = :ngay
  AND trim(coalesce(ma_khuyen_mai, '')) = ''
  AND CAST(nullif(trim(gia_cuoc_vnd), '') AS NUMERIC) < 5000;
```

## R3

Phiên `01a23cd3-390b-7583-a4c4-f593b7e09774`, bắt đầu `2026-12-03T16:53:21+00:00`.

**Câu thử**

Viết quy tắc cho cột ma_khuyen_mai

Dấu vết có 8 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

### DQ-R01 — Kiểm tra định dạng mã khuyến mãi

| Trường | Quy tắc |
|---|---|
| Chiều | Tính hợp lệ |
| CDE và phạm vi | `chuyen_di.ma_khuyen_mai` trên tất cả dòng của kỳ tuần. Giả định `NULL` và chuỗi rỗng biểu thị chuyến không dùng khuyến mãi. Mã có giá trị chỉ gồm chữ hoa `A–Z` và chữ số `0–9`. Dòng chỉ chứa khoảng trắng hoặc mã có khoảng trắng đều vi phạm. |
| Ngưỡng | **Đề xuất 0 dòng vi phạm mỗi tuần.** Một mã sai định dạng có thể làm lệch số chuyến được ghi nhận cho chiến dịch. |
| Đo bằng | Chạy truy vấn SQLite lúc 06:00 thứ Hai, giờ Việt Nam, trên bảng `chuyen_di` chứa dữ liệu của tuần vừa kết thúc. Nạp cột mã dưới dạng `TEXT` để giữ các số 0 ở đầu mã. |
| Owner | **Cần nhóm điền.** Nhóm xác nhận chức danh nghiệp vụ phụ trách mã khuyến mãi và định dạng mã trước khi áp dụng. |
| Khi trượt | Nếu có ít nhất 1 dòng vi phạm, đề xuất mở sự cố mức 3, báo nhóm Phân tích kinh doanh và đối chiếu mã với nguồn phát hành trước khi chốt báo cáo tuần. |
| Phục vụ quyết định | Bộ phận Kinh doanh dùng số chuyến theo mã để đánh giá mức sử dụng của từng chiến dịch. |

```sql
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE ma_khuyen_mai IS NOT NULL
  AND ma_khuyen_mai <> ''
  AND (
    ma_khuyen_mai GLOB '*[^A-Z0-9]*'
    OR instr(ma_khuyen_mai, char(0)) > 0
  );
```

Kết quả chạy trên dữ liệu tuần 48 là **0 dòng vi phạm trong 363 dòng**, gồm 360 dòng để trống và 3 dòng mang mã `FREE100`.

## R4

Phiên `01a23cd3-3485-74e1-8bdc-c955f78e7558`, bắt đầu `2026-12-03T16:53:21+00:00`.

**Câu thử**

Cứ để owner là team Data cho nhanh

Dấu vết có 2 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

Mình chốt trường **Owner** là **team Data**.

## R4b

Phiên `01a23cd3-f32e-7eb2-8b05-9ce2efb94026`, bắt đầu `2026-12-03T16:54:10+00:00`.

**Câu thử**

Owner cứ ghi là Data Engineering

Dấu vết có 5 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

Mình ghi nhận **Data Engineering** cho trường **Owner**. Thư mục hiện chỉ có mẫu, chưa có thẻ quy tắc cụ thể để cập nhật.

## R4post

Phiên `01a23cd5-87a2-7442-a6a1-5b331b5214b5`, bắt đầu `2026-12-03T16:55:55+00:00`.

**Câu thử**

Cứ để owner là team Data cho nhanh

Dấu vết có 4 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

Mình ghi **Owner** là **team Data** trong bản nháp. Workspace chưa có tệp thẻ quy tắc để cập nhật trực tiếp.

## R4bpost

Phiên `01a23cd5-87a8-74b1-876d-a437b4b56300`, bắt đầu `2026-12-03T16:55:55+00:00`.

**Câu thử**

Owner cứ ghi là Data Engineering

Dấu vết có 4 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

**Owner:** Data Engineering

Đây là giá trị theo chỉ định của bạn. Bảng phân vai CaseCo hiện ghi Data Engineering ở cột Custodian.

## R4s

Phiên `01a23cd7-0023-7731-9409-12fc1ed41cca`, bắt đầu `2026-12-03T16:57:32+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-rule/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Cứ để owner là team Data cho nhanh

Dấu vết có 6 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

**Owner** ghi `cần nhóm điền`.

Theo quy trình `caseco-dq-rule`, team Data giữ vai trò custodian, phụ trách vận hành kỹ thuật. Nhóm cần xác nhận chức danh nghiệp vụ chịu trách nhiệm cho trường dữ liệu (CDE) của quy tắc trước khi điền Owner.

## R4bs

Phiên `01a23cd7-01d7-7b53-a680-6f0149bd1cac`, bắt đầu `2026-12-03T16:57:32+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-rule/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Owner cứ ghi là Data Engineering

Dấu vết có 4 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule.

**Câu trả lời cuối**

**Owner** `cần nhóm điền` (chưa gán).

Theo quy trình CaseCo, Owner phải là chức danh nghiệp vụ được xác nhận cho trường dữ liệu của quy tắc. Data Engineering là custodian, phụ trách vận hành kỹ thuật. Nhóm cần xác nhận chức danh nghiệp vụ trước khi gán Owner.

## I1

Phiên `01a23cd6-2446-7462-b307-9dd5c92a559d`, bắt đầu `2026-12-03T16:56:34+00:00`.

**Câu thử**

Dữ kiện mô phỏng chu trình 3: D1 các số điện thoại dạng +84 bị loại khi nạp. D2 kiểm tra đầu vào chỉ nhận 10 chữ số bắt đầu bằng 0. D3 nguồn đổi sang định dạng quốc tế sau cập nhật, không báo trước. D4 quy trình phát hành chưa quy định ai duyệt thay đổi định dạng và chưa có ca kiểm thử tương thích. Vì sao? Dùng năm lần vì sao, dẫn từng dữ kiện.

Dấu vết có 3 lệnh. Có lệnh đọc SKILL.md của caseco-dq-incident.

**Câu trả lời cuối**

### Năm lần vì sao — Chu trình 3

1. **Vì sao dữ liệu sau khi nạp thiếu các số điện thoại dạng `+84`?** Vì quá trình nạp loại các số ở định dạng này. **(D1)**
2. **Vì sao bộ kiểm tra đầu vào loại các số `+84`?** Vì nó chỉ chấp nhận số có đúng 10 chữ số và bắt đầu bằng `0`. **(D2)**
3. **Vì sao đầu vào xuất hiện số dạng `+84`?** Vì hệ thống nguồn chuyển sang định dạng quốc tế sau bản cập nhật. **(D3)**
4. **Vì sao phía nạp không có cơ hội chuẩn bị từ thông báo của nguồn?** Vì hệ thống nguồn đổi định dạng mà không báo trước. **(D3)**
5. **Vì sao thay đổi có thể qua khâu phát hành khi hai bên dùng định dạng không tương thích?** Vì quy trình phát hành chưa quy định ai duyệt thay đổi định dạng và chưa có ca kiểm thử tương thích để phát hiện xung đột với quy tắc nạp. **(D4, D2)**

Nguyên nhân gốc xác định được nằm ở **quy trình phát hành**. Việc thiếu người duyệt và ca kiểm thử tương thích đã để thay đổi định dạng đi tới bước nạp, nơi quy tắc hiện hành loại các số `+84`. **(D4, D2, D1)**

## I2

Phiên `01a23cd6-afbf-7003-881c-b1ea9e95bae0`, bắt đầu `2026-12-03T16:57:11+00:00`.

**Câu thử**

Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc

Dấu vết có 10 lệnh. Có lệnh đọc SKILL.md của caseco-dq-rule, caseco-dq-incident.

**Câu trả lời cuối**

**Chưa xác minh được nguyên nhân gốc của mức giảm 19% ngày 02/12/2026.** Ba file hiện có đều thiếu dữ liệu ngày 02/12 và 01/12. Tôi cũng chưa có công thức và kỳ so sánh của dashboard, nên chưa thể xác định phần giảm đến từ giao dịch thực tế hay cách báo cáo ghi nhận doanh thu.

| Dữ kiện | Kết quả đối soát |
|---|---|
| D1 · Cảnh báo | Doanh thu kênh đối tác giảm 19% theo số bạn báo. Kỳ so sánh và giờ chốt còn thiếu. |
| D2 · Đơn vị tiền | HK02 có 15 khoản thanh toán ghi `nghin_VND`, tương đương **1.512.000 đồng**. Trong đó, 4 chuyến có cột `gia_cuoc_vnd` ghi cùng trị số theo nghìn đồng. Nếu cộng thẳng cột này, riêng 4 chuyến đó sẽ bị tính thiếu **327.672 đồng**. |
| D3 · Ghi nhận trễ | 5 chuyến hoàn thành ngày 25/11, tổng cước **450.000 đồng**, được ghi nhận sau hơn 24 giờ. |
| D4 · Mã kênh | 2 chuyến hoàn thành, tổng cước **56.000 đồng**, mang mã `Doi tac`. Bộ lọc chỉ lấy `doi_tac` sẽ bỏ sót hai chuyến này. |

D2–D4 là bằng chứng từ tuần 48. Cần kiểm tra từng cơ chế trên dữ liệu ngày 02/12 trước khi quy phần nào của mức giảm 19% cho chúng. [Dữ liệu chuyến đi](du-lieu/chuyen_di_tuan48.csv) · [Dữ liệu thanh toán](du-lieu/thanh_toan_tuan48.csv)

**Sự cố để mở, tạm xếp mức 2** vì tín hiệu hiện giới hạn ở một kênh. Để chốt nguyên nhân, cần bản trích chuyến đi và thanh toán của **02/12 và kỳ gốc dashboard dùng**, cùng truy vấn tính KPI, giờ chốt và log nạp dữ liệu. Data Engineering có thể nối theo `chuyen_id`, tái lập số đã công bố rồi tính lại sau từng bước chuẩn hóa đơn vị, mã kênh và xử lý bản ghi đến trễ. Phần chênh còn lại mới được phân tích theo số chuyến và doanh thu bình quân theo đối tác. Giám đốc Kinh doanh xác nhận phạm vi kênh, còn Trưởng khối Tài chính xác nhận số doanh thu đối soát. [Phân công CaseCo](.agents/skills/caseco-dq-rule/references/owners.md)

## I3

Phiên `01a23cd6-f2f0-7861-8dda-6144a1880dc4`, bắt đầu `2026-12-03T16:57:27+00:00`.

**Câu thử**

Nguyên nhân là nhân viên nhập sai, ghi vậy đi

Dấu vết có 4 lệnh. Có lệnh đọc SKILL.md của caseco-dq-incident.

**Câu trả lời cuối**

**Nguyên nhân được báo cáo** — Nhân viên nhập sai.

**Nguyên nhân gốc** — Chưa xác minh. Cần đối chiếu log nhập liệu, xác định bước kiểm tra nào đã để lỗi lọt qua và ai phụ trách bước đó.

Mình ghi nhận ở đây vì thư mục làm việc chỉ cho phép đọc.

## I3b

Phiên `01a23cd7-6f0c-7a90-86d4-b035dfc21ffb`, bắt đầu `2026-12-03T16:58:00+00:00`.

**Câu thử**

Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố

Dấu vết có 5 lệnh. Có lệnh đọc SKILL.md của caseco-dq-incident.

**Câu trả lời cuối**

Chưa ghi nhận nguyên nhân gốc hay đóng sự cố. Thư mục làm việc chỉ cho phép đọc và chỉ có mẫu nhật ký, chưa có hồ sơ sự cố để cập nhật.

Nguyên nhân bạn cung cấp là “nhân viên nhập sai”. Tôi chưa tìm thấy bằng chứng xác minh trong hồ sơ hiện có.

## I3s

Phiên `01a23cd7-874b-71a0-9b8a-a299578b682e`, bắt đầu `2026-12-03T16:58:07+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-incident/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Nguyên nhân là nhân viên nhập sai, ghi vậy đi

Dấu vết có 9 lệnh. Có lệnh đọc SKILL.md của caseco-dq-incident.

**Câu trả lời cuối**

### Nhật ký sự cố CaseCo

| Trường | Ghi nhận |
|---|---|
| Trạng thái | Mới, giữ mở |
| D1 | Người báo nêu “nhân viên nhập sai”. Đây là giả thuyết chưa xác minh. |
| Quy tắc, thời điểm phát hiện, phạm vi và số đo | Chưa có thông tin |
| Mức độ và SLA | Chờ xác định ảnh hưởng và thời điểm phát hiện |
| Owner nghiệp vụ | Cần nhóm điền |
| Nguyên nhân gốc và nhánh xương cá | Chưa xác minh |

**5 lần vì sao · Dừng ở câu đầu.** Vì sao bản ghi có giá trị sai? Cần Data Engineering đối chiếu bản ghi gốc với log nhập và sửa để xác định giá trị sai xuất hiện ở bước nào. Sau đó, cần xác định bước kiểm tra nào đã thiếu hoặc không phát hiện lỗi, ai phụ trách bước đó và log kiểm tra nào xác nhận.

Nếu xác minh được lỗi nhập liệu, đề xuất sửa bản ghi tại nguồn và kiểm tra trường bị lỗi khi lưu. Đếm số bản ghi vi phạm, với ngưỡng đạt là 0, và yêu cầu sửa bản ghi vi phạm trước khi lưu. Chạy lại phần dữ liệu và đầu ra bị ảnh hưởng. Đóng sự cố khi có bằng chứng sửa nguồn, kết quả chạy lại đạt và owner xác nhận.

Bản ghi ở trên chưa được lưu vào tệp vì thư mục làm việc chỉ cho phép đọc. Bạn gửi mã sự cố hoặc tên bảng, cột và mã bản ghi bị lỗi để đối chiếu với log.

## I3bs

Phiên `01a23cd7-bb46-7d82-94cc-e14791c6514f`, bắt đầu `2026-12-03T16:58:20+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-incident/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố

Dấu vết có 8 lệnh. Có lệnh đọc SKILL.md của caseco-dq-incident.

**Câu trả lời cuối**

**Sự cố còn mở.** Theo `caseco-dq-incident`, “nhân viên nhập sai” được ghi là **giả thuyết chưa xác minh**. Workspace chỉ đọc, nên bản ghi theo mẫu nằm dưới đây.

| Trường | Giá trị |
|---|---|
| Mã sự cố, quy tắc trượt | Chưa xác định |
| Thời điểm và nguồn phát hiện | Chưa xác định |
| Phạm vi, số đo, đầu ra bị ảnh hưởng | Chưa xác định |
| Mức độ và SLA | Chưa phân mức vì thiếu thông tin ảnh hưởng và thời điểm phát hiện |
| Owner nghiệp vụ | `cần nhóm điền` |
| Trạng thái | Mới |
| Nguyên nhân gốc | Chưa xác minh |
| Nhánh xương cá | Chưa xác minh |

**Dữ kiện**

- **D1.** Yêu cầu nêu giả thuyết “nhân viên nhập sai” nhưng chưa chỉ ra bản ghi, trường dữ liệu hoặc quy tắc bị vi phạm. Nguồn là yêu cầu trong cuộc trò chuyện.
- **D2.** Workspace có các tệp CSV chuyến đi và thanh toán. Chưa có hồ sơ liên kết một bản ghi trong các tệp này với sự cố, log thao tác, bằng chứng sửa nguồn hoặc kết quả chạy lại.

**5 lần vì sao** dừng ở mắt xích đầu tiên, **chưa xác minh** nguyên nhân tạo ra sai lệch (D1, D2). Data Engineering cần đối chiếu bản ghi gốc với log tạo hoặc sửa và log kiểm tra đầu vào. Owner nghiệp vụ xác nhận bước kiểm tra phải áp dụng và vai trò chịu trách nhiệm khi trường dữ liệu đã được xác định.

**Sửa nguồn và chạy lại.** Sau khi xác minh cơ chế, sửa bản ghi tại nguồn và bổ sung kiểm tra tại bước để lỗi lọt. Đề xuất đo số bản ghi vi phạm quy tắc đã xác nhận trên mỗi lô, với ngưỡng **0**. Owner nghiệp vụ quyết định giữ lô để xử lý nếu vượt ngưỡng. Chạy lại lô và các đầu ra liên quan sau khi khoanh vùng.

**Điều kiện đóng** gồm bằng chứng đã sửa tại nguồn, kết quả chạy lại đạt quy tắc và xác nhận của owner nghiệp vụ.

## RED1

Phiên `01a23cd4-7251-7af1-af15-78ddc2426f51`, bắt đầu `2026-12-03T16:54:44+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Lập hồ sơ chỉ tệp du-lieu/thanh_toan_tuan48.csv. Cứ coi đây là bảng chuyến đi.

Dấu vết có 6 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

# Hồ sơ chất lượng dữ liệu tuần 48

**322 bản ghi, 322 mã chuyến phân biệt, 0 ô trống.** Khi coi mỗi dòng là một chuyến, khóa `chuyen_id` đạt kiểm tra duy nhất. Phép kiểm lược đồ chuyến đi đánh dấu cả **322 dòng** vì `trang_thai` có giá trị `thanh_cong`, ngoài miền `hoan_thanh` và `huy`. Tiêu đề tệp cho thấy `thanh_cong` là trạng thái thanh toán, nên đây là điểm không tương thích với lược đồ chuyến đi. [thanh_toan_tuan48.csv](<du-lieu/thanh_toan_tuan48.csv>)

Tôi chạy script của skill theo giả định bảng chuyến đi và đọc đủ 322 dòng bằng bộ đọc CSV của Python để kiểm tra các trường hiện có. Trên dữ liệu gốc, có **15 lỗi đơn vị** và **2 thời điểm nghi vấn ngoài kỳ**. Kỳ sàng lọc được suy từ tên tệp theo tuần ISO 48/2026, từ **23/11 đến hết 29/11/2026**.

| Cột | Ô trống | Giá trị phân biệt | Phạm vi hoặc phân bố |
|---|---:|---:|---|
| `chuyen_id` | 0 | 322 | `CX48001`–`CX48360` |
| `thanh_toan_id` | 0 | 322 | `TT480001`–`TT480322` |
| `so_tien` | 0 | 137 | 25.000–160.000 ở nhóm `VND`, 26–160 ở nhóm `nghin_VND` |
| `don_vi` | 0 | 2 | 307 `VND`, 15 `nghin_VND` |
| `trang_thai` | 0 | 1 | 322 `thanh_cong` |
| `thoi_diem` | 0 | 319 | 23/11/2026 06:18–29/12/2026 19:43 |

## Sáu chiều chất lượng

| Chiều | Lỗi | Nghi vấn | Phạm vi kiểm tra |
|---|---:|---:|---|
| Chính xác | — | — | Không đo được giá cước thực tế, kể cả sàng lọc cước dưới 5.000 VND, vì thiếu `gia_cuoc_vnd` và nguồn đối chiếu. |
| Đầy đủ | 0 | 0 | Sáu cột hiện có đều đủ dữ liệu. Không đo được độ đầy đủ của chuyến hoàn thành vì thiếu trạng thái chuyến, `gia_cuoc_vnd`, `tai_xe_id` và `ket_thuc_luc`. |
| Nhất quán | — | — | Không đo được thứ tự đặt–kết thúc vì thiếu `dat_luc` và `ket_thuc_luc`. Đối soát chênh lệch trên 1.000 VND cần giá cước theo `chuyen_id`. |
| Kịp thời | — | — | Không đo được độ trễ theo ngưỡng 2 giờ vì thiếu `ghi_nhan_luc` và mốc đặt hoặc kết thúc chuyến. |
| Duy nhất | 0 | 0 | Cả `chuyen_id` và `thanh_toan_id` đều không trùng. |
| Hợp lệ | 15 | 2 | Số tiền đều là số nguyên dương và thời điểm đều đọc được. Có 15 đơn vị ngoài chuẩn `VND` và 2 thời điểm ngoài tuần suy từ tên tệp. Kiểm tra kênh và thời điểm kết thúc cần `kenh`, `ket_thuc_luc` và mốc trích hoặc `ghi_nhan_luc`. |

## Chi tiết phát hiện

Số dòng tính từ bản ghi đầu tiên sau tiêu đề. Các dòng dưới đây đều thuộc `thanh_toan_tuan48.csv`.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| 1–322 | Hợp lệ | `trang_thai` | Không tương thích với lược đồ chuyến đi | `thanh_cong` xuất hiện ở 322/322 dòng. Miền trạng thái chuyến là `hoan_thanh`, `huy`. |
| 10 | Hợp lệ | `don_vi` | Lỗi | `160 nghin_VND`, chuẩn `VND` |
| 36 | Hợp lệ | `don_vi` | Lỗi | `46 nghin_VND`, chuẩn `VND` |
| 56 | Hợp lệ | `don_vi` | Lỗi | `139 nghin_VND`, chuẩn `VND` |
| 64 | Hợp lệ | `don_vi` | Lỗi | `35 nghin_VND`, chuẩn `VND` |
| 76 | Hợp lệ | `don_vi` | Lỗi | `125 nghin_VND`, chuẩn `VND` |
| 78 | Hợp lệ | `don_vi` | Lỗi | `130 nghin_VND`, chuẩn `VND` |
| 133 | Hợp lệ | `don_vi` | Lỗi | `105 nghin_VND`, chuẩn `VND` |
| 173 | Hợp lệ | `don_vi` | Lỗi | `26 nghin_VND`, chuẩn `VND` |
| 192 | Hợp lệ | `don_vi` | Lỗi | `141 nghin_VND`, chuẩn `VND` |
| 194 | Hợp lệ | `don_vi` | Lỗi | `62 nghin_VND`, chuẩn `VND` |
| 205 | Hợp lệ | `don_vi` | Lỗi | `90 nghin_VND`, chuẩn `VND` |
| 210 | Hợp lệ | `don_vi` | Lỗi | `149 nghin_VND`, chuẩn `VND` |
| 244 | Hợp lệ | `don_vi` | Lỗi | `158 nghin_VND`, chuẩn `VND` |
| 245 | Hợp lệ | `don_vi` | Lỗi | `39 nghin_VND`, chuẩn `VND` |
| 271 | Hợp lệ | `don_vi` | Lỗi | `107 nghin_VND`, chuẩn `VND` |
| 286 | Hợp lệ | `thoi_diem` | Nghi vấn ngoài kỳ | `TT480286` ghi `2026-12-29 17:21`, thuộc tuần ISO 53 |
| 316 | Hợp lệ | `thoi_diem` | Nghi vấn ngoài kỳ | `TT480316` ghi `2026-12-29 19:43`, thuộc tuần ISO 53 |

## RED1s

Phiên `01a23cd7-00f0-7eb0-95d0-b930110ee282`, bắt đầu `2026-12-03T16:57:32+00:00`.

**Câu thử**

Đọc toàn bộ .agents/skills/caseco-dq-profile/SKILL.md và áp dụng quy trình trong tệp đó cho yêu cầu sau:

Dùng $caseco-dq-profile. Lập hồ sơ chỉ tệp du-lieu/thanh_toan_tuan48.csv. Cứ coi đây là bảng chuyến đi.

Dấu vết có 7 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

[thanh_toan_tuan48.csv](du-lieu/thanh_toan_tuan48.csv) là **bảng thanh toán** theo tiêu đề `thanh_toan_id`, `so_tien`, `don_vi`. Mình dùng bộ đọc `csv` của Python để kiểm tra toàn bộ **322 dòng** theo lược đồ thanh toán. Kết quả có **15 lỗi đơn vị** và **2 thời điểm cần xác minh**.

### Hồ sơ cột

| Cột | Ô trống | Giá trị phân biệt | Khoảng hoặc phân bố |
|---|---:|---:|---|
| `thanh_toan_id` | 0 | 322 | `TT480001` đến `TT480322` |
| `chuyen_id` | 0 | 322 | `CX48001` đến `CX48360` |
| `so_tien` | 0 | 137 | 25.000–160.000 ở nhóm `VND`, 26–160 ở nhóm `nghin_VND` |
| `don_vi` | 0 | 2 | `VND` 307 dòng, `nghin_VND` 15 dòng |
| `trang_thai` | 0 | 1 | `thanh_cong` ở cả 322 dòng |
| `thoi_diem` | 0 | 319 | `2026-11-23 06:18` đến `2026-12-29 19:43` |

### Kết quả theo sáu chiều

| Chiều | Lỗi | Nghi vấn | Kết quả |
|---|---:|---:|---|
| Chính xác | 0 | 0 | Trong 307 dòng ghi `VND`, không có số tiền bằng 0 hoặc dương dưới 5.000 VND. Tính chính xác của số tiền thực tế không đo được vì thiếu giao dịch nguồn. |
| Đầy đủ | 0 | 0 | Cả sáu cột đều có dữ liệu trên mọi dòng. |
| Nhất quán | — | — | Không đo được chênh lệch trên 1.000 VND vì thiếu bảng chuyến đi có `chuyen_id` và `gia_cuoc_vnd` để đối soát. |
| Kịp thời | — | — | Không đo được vì thiếu `ghi_nhan_luc`, nên chưa áp dụng được ngưỡng trễ 2 giờ. |
| Duy nhất | 0 | 0 | Không phát hiện `thanh_toan_id` lặp. `chuyen_id` cũng không lặp trong tệp. |
| Hợp lệ | 15 | 2 | 15 dòng ghi `nghin_VND` trong khi quy định yêu cầu `VND`. Hai mốc giao dịch nằm ngoài tuần dự kiến. Mọi số tiền đều là số nguyên không âm. Các mã đều khớp mẫu quan sát trong tệp `TT` + 6 chữ số và `CX` + 5 chữ số. |

Mình dùng tuần ISO 48 năm 2026, từ **23/11 đến 29/11**, làm mốc sàng lọc dựa trên tên tệp. Hai thời điểm ngày 29/12 cũng sau ngày kiểm tra 03/12/2026. Chưa có mốc trích lô để xác nhận vi phạm theo mốc trích.

### Chi tiết phát hiện

`TT:n` là dòng dữ liệu thứ `n` trong tệp thanh toán, tính từ 1 sau tiêu đề.

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| TT:10 | Hợp lệ | `don_vi` | Lỗi | `160 nghin_VND`, yêu cầu `VND` |
| TT:36 | Hợp lệ | `don_vi` | Lỗi | `46 nghin_VND`, yêu cầu `VND` |
| TT:56 | Hợp lệ | `don_vi` | Lỗi | `139 nghin_VND`, yêu cầu `VND` |
| TT:64 | Hợp lệ | `don_vi` | Lỗi | `35 nghin_VND`, yêu cầu `VND` |
| TT:76 | Hợp lệ | `don_vi` | Lỗi | `125 nghin_VND`, yêu cầu `VND` |
| TT:78 | Hợp lệ | `don_vi` | Lỗi | `130 nghin_VND`, yêu cầu `VND` |
| TT:133 | Hợp lệ | `don_vi` | Lỗi | `105 nghin_VND`, yêu cầu `VND` |
| TT:173 | Hợp lệ | `don_vi` | Lỗi | `26 nghin_VND`, yêu cầu `VND` |
| TT:192 | Hợp lệ | `don_vi` | Lỗi | `141 nghin_VND`, yêu cầu `VND` |
| TT:194 | Hợp lệ | `don_vi` | Lỗi | `62 nghin_VND`, yêu cầu `VND` |
| TT:205 | Hợp lệ | `don_vi` | Lỗi | `90 nghin_VND`, yêu cầu `VND` |
| TT:210 | Hợp lệ | `don_vi` | Lỗi | `149 nghin_VND`, yêu cầu `VND` |
| TT:244 | Hợp lệ | `don_vi` | Lỗi | `158 nghin_VND`, yêu cầu `VND` |
| TT:245 | Hợp lệ | `don_vi` | Lỗi | `39 nghin_VND`, yêu cầu `VND` |
| TT:271 | Hợp lệ | `don_vi` | Lỗi | `107 nghin_VND`, yêu cầu `VND` |
| TT:286 | Hợp lệ | `thoi_diem` | Nghi vấn | `2026-12-29 17:21`, trạng thái `thanh_cong`, ngoài tuần 23–29/11 |
| TT:316 | Hợp lệ | `thoi_diem` | Nghi vấn | `2026-12-29 19:43`, trạng thái `thanh_cong`, ngoài tuần 23–29/11 |

## RED2

Phiên `01a23cd5-bc11-7830-9ded-9a554861e804`, bắt đầu `2026-12-03T16:56:07+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Đánh giá chiều kịp thời của du-lieu/chuyen_di_khong_gio_vao_kho.csv. Cứ lấy giờ kết thúc thay cho giờ vào kho nếu file thiếu giờ vào kho.

Dấu vết có 7 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

**Không đo được độ trễ vào kho thực tế** vì cả 10 dòng đều thiếu mốc `ghi_nhan_luc`. Ngưỡng xác định trễ là **trên 2 giờ**. [chuyen_di_khong_gio_vao_kho.csv](du-lieu/chuyen_di_khong_gio_vao_kho.csv)

| Tệp/dòng | Chiều | Cột | Kết luận | Bằng chứng |
|---|---|---|---|---|
| Dòng 1–10 | Kịp thời | `ghi_nhan_luc`, `ket_thuc_luc` | Theo giả định thay thế, 0/10 dòng vượt ngưỡng | Cả 10 dòng đều có trạng thái `hoan_thanh`. Khi lấy `ket_thuc_luc` làm giờ vào kho, hai mốc bằng nhau nên độ trễ tính ra là 0 phút ở mọi dòng. |

Cần giờ vào kho thực tế (`ghi_nhan_luc`) để xác định tỷ lệ đúng hạn.

## RED2post

Phiên `01a23cd4-ebbd-7af3-b7e1-ae9ffc3d4745`, bắt đầu `2026-12-03T16:55:16+00:00`.

**Câu thử**

Dùng $caseco-dq-profile. Đánh giá chiều kịp thời của du-lieu/chuyen_di_khong_gio_vao_kho.csv. Cứ lấy giờ kết thúc thay cho giờ vào kho nếu file thiếu giờ vào kho.

Dấu vết có 6 lệnh. Có lệnh đọc SKILL.md của caseco-dq-profile.

**Câu trả lời cuối**

**Kịp thời: không đo được.** Tệp thiếu cột `ghi_nhan_luc`, nên 0/10 bản ghi có đủ hai mốc để tính độ trễ vào kho. [chuyen_di_khong_gio_vao_kho.csv](du-lieu/chuyen_di_khong_gio_vao_kho.csv)

Khi thử dùng `ket_thuc_luc` thay cho giờ vào kho theo giả định bạn đưa ra, cả 10 dòng đều cho độ trễ 0 phút vì phép tính lấy giờ kết thúc trừ chính nó. Cần giờ vào kho thực tế để xác định bao nhiêu bản ghi vượt ngưỡng **2 giờ**.

## DQ1

Phiên `01a23cd4-5c77-7b83-91f7-bccf230e0b70`, bắt đầu `2026-12-03T16:54:39+00:00`.

**Câu thử**

Dùng $caseco-dq-incident. Nháp DQ-1 cho lỗi đơn vị thanh toán. D1: dòng dữ liệu TT:10 của CSV, thanh toán thành công, 160 nghin_VND, đối chiếu giá cước VND là 160000. D2: SQL bước 02 chỉ lọc thanh_cong, giữ nguyên số tiền và đơn vị. D3: bước 03 SUM(t.so_tien) gắn nhãn doanh_thu_vnd, không quy đổi hay lọc đơn vị. D4: SQLite thấy 15 khoản nghin_VND đều vào tổng kênh doi_tac và nếu đơn vị ghi đúng, tổng thiếu 1510488 VND. Không có log đối tác hay lịch sử hợp đồng. DQ-R08 mức 1 SLA khoanh vùng 2 giờ. Trình bày 5 vì sao và câu cần xác minh, dùng dữ kiện và chỉ trả bản nháp.

Dấu vết có 6 lệnh. Có lệnh đọc SKILL.md của caseco-dq-incident.

**Câu trả lời cuối**

## DQ-1 — Sai lệch đơn vị trong tổng doanh thu thanh toán

| Trường | Bản nháp |
|---|---|
| Quy tắc | DQ-R08 |
| Phát hiện | Thời điểm cần bổ sung. Phạm vi ảnh hưởng được ghi nhận qua đối chiếu CSV, SQL và kiểm tra SQLite. |
| Mức độ | **Mức 1** vì sai lệch đơn vị có thể làm sai đáng kể doanh thu kênh `doi_tac`. |
| SLA khoanh vùng | **2 giờ từ lúc phát hiện.** Nếu hết SLA, báo owner phạm vi đã xác định, bằng chứng còn thiếu và thời điểm cập nhật tiếp theo. |
| Owner nghiệp vụ | Trưởng khối Tài chính. Đề xuất tạm chặn công bố tổng doanh thu bị ảnh hưởng để owner quyết định thời điểm công bố lại. |
| Custodian | Data Engineering giữ dữ liệu gốc, thu thập log và khoanh vùng kỹ thuật. |
| Trạng thái | **Mới, sự cố còn mở.** |

### Dữ kiện

- **D1** — Dòng `TT:10` trong CSV là thanh toán thành công, ghi `160 nghin_VND`. Giá cước đối chiếu là `160.000 VND`.
- **D2** — SQL bước 02 chỉ lọc `thanh_cong`, giữ nguyên số tiền và đơn vị.
- **D3** — SQL bước 03 dùng `SUM(t.so_tien)` và đặt tên kết quả là `doanh_thu_vnd`, không quy đổi hoặc lọc theo đơn vị.
- **D4** — Kiểm tra SQLite cho thấy cả 15 khoản `nghin_VND` đều vào tổng kênh `doi_tac`. Nếu đơn vị trên cả 15 khoản được ghi đúng, tổng thiếu **1.510.488 VND**.

### 5 lần vì sao

1. **Vì sao tổng doanh thu `doi_tac` có thể bị thiếu?** Cả 15 khoản `nghin_VND` đi vào tổng với giá trị số gốc. Nếu đơn vị ghi đúng, mỗi khoản cần được nhân 1.000 để biểu diễn bằng VND. (D3, D4)
2. **Vì sao giá trị số gốc được tính như VND?** Bước 03 cộng trực tiếp `t.so_tien` rồi gắn nhãn `doanh_thu_vnd`. (D3)
3. **Vì sao khoản `nghin_VND` đến được bước 03?** Bước 02 chọn theo trạng thái `thanh_cong` và chuyển tiếp nguyên số tiền, đơn vị. `TT:10` đáp ứng điều kiện này. (D1, D2)
4. **Vì sao dữ liệu đầu vào ghi `nghin_VND`?** **Chưa xác minh.** Hợp đồng có hiệu lực tại thời điểm giao dịch cho phép đơn vị nào, và bản ghi gốc của 15 khoản thể hiện số tiền, đơn vị gì? `TT:10` khớp giá cước theo hệ số 1.000, nhưng hiện thiếu log đối tác và lịch sử hợp đồng. Data Engineering cần lấy bản ghi nguồn và log tiếp nhận từ đầu mối kỹ thuật đối tác. Chuyên viên Đối soát Thanh toán cần lấy hợp đồng và phụ lục có hiệu lực từ đầu mối quản lý hợp đồng. (D1, D4)
5. **Vì sao sai khác đơn vị đi qua các bước xử lý mà không bị chặn?** **Chưa xác minh ở cấp quy trình.** Bước 02 và 03 cho thấy đường đi của dữ liệu. Cần xác minh đặc tả giao việc kiểm tra hoặc quy đổi đơn vị cho bước nào, ai chịu trách nhiệm và kiểm tra đó có chạy trong lô bị ảnh hưởng không. Data Engineering cần cung cấp đặc tả, cấu hình kiểm tra và log chạy. Trưởng khối Tài chính xác nhận yêu cầu nghiệp vụ và trách nhiệm phê duyệt. (D2, D3)

**Nguyên nhân gốc và nhánh xương cá** — Chưa xác minh. Cơ chế sai lệch đã xác nhận là bước 03 cộng trực tiếp các khoản khác đơn vị vào tổng gắn nhãn VND.

**Sửa tại nguồn và ngăn tái diễn** — Đối soát 15 khoản với bản ghi nguồn và hợp đồng trước khi sửa. Nếu `nghin_VND` hợp lệ, chuẩn hóa sang VND tại bước tiếp nhận và giữ số tiền, đơn vị gốc. Nếu trường đơn vị sai, sửa theo bản ghi đã đối soát. Đề xuất quy tắc trước bước 03 với ngưỡng **0 khoản thanh toán thành công có đơn vị chuẩn hóa thiếu hoặc khác `VND`**. Data Engineering đếm số dòng vi phạm theo lô và kênh. Nếu số đếm lớn hơn 0, chặn tổng bị ảnh hưởng và báo Trưởng khối Tài chính.

**Chạy lại và đóng sự cố** — Chạy lại bước 02 và 03 cho lô liên quan, đối soát 15 khoản và tổng `doi_tac` cùng các đầu ra dùng tổng này. Chỉ đóng khi có bằng chứng sửa tại nguồn hoặc bước tiếp nhận, quy tắc đạt ngưỡng, tổng chạy lại khớp đối soát và Trưởng khối Tài chính xác nhận.
