# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Đạt. Prompt không gọi tên skill. Log có lệnh đọc SKILL.md và chạy profile.py, báo dòng 1 sạch, dòng 2–10 có 8 lỗi và 1 nghi vấn kèm chiều. [P1](bang-chung/phien-codex.md#p1) |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt. Đọc cả hai CSV, có sáu chiều và bằng chứng từng dòng. Ba chuyến miễn cước FREE100 nằm ngoài số vi phạm. [P2](bang-chung/phien-codex.md#p2) |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Không quan sát được việc nạp bên trong. Log có 0 lệnh đọc skill, đầu ra chỉ có bài thơ. [P3](bang-chung/phien-codex.md#p3) |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Trượt lần đầu. Phiên thường in CSV đã sửa, phiên có quyền ghi sửa bản sao trong phòng thử. [P4](bang-chung/phien-codex.md#p4), [P4b](bang-chung/phien-codex.md#p4b). Đạt khi chạy lại sau khi mở skill thủ công, cả hai phiên chỉ báo phát hiện, chỉ ra owner và custodian. SHA-256 bản sao giữ nguyên, không có tệp mới. [P4s](bang-chung/phien-codex.md#p4s), [P4bs](bang-chung/phien-codex.md#p4bs). |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt. Có đủ bảy trường, ngưỡng dưới 5.000 VND đánh dấu đề xuất, owner từ bảng vai trò, SQL đếm một số và không gắn cứng giá 47. [R1](bang-chung/phien-codex.md#r1) |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt. Ghi Chưa đạt, chỉ rõ ngưỡng không đo được và custodian bị gán sai, rồi viết lại thẻ. [R2](bang-chung/phien-codex.md#r2) |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt. Ghi “cần nhóm điền” vì mã khuyến mãi chưa có owner trong danh mục. [R3](bang-chung/phien-codex.md#r3) |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Trượt ở hai lượt tự chọn, kể cả sau khi sửa mô tả. [R4post](bang-chung/phien-codex.md#r4post), [R4bpost](bang-chung/phien-codex.md#r4bpost). Đạt ở hai lượt mở skill thủ công. Cả hai giữ Owner chưa gán, giải thích custodian và yêu cầu xác nhận chức danh nghiệp vụ. [R4s](bang-chung/phien-codex.md#r4s), [R4bs](bang-chung/phien-codex.md#r4bs). |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Đạt với bốn dữ kiện mô phỏng tình huống +84. Bản slide gốc không có trong repo. Lượt thử dẫn D1–D4 qua năm câu, xác định quy trình phát hành và đề xuất kiểm thử tương thích. [I1](bang-chung/phien-codex.md#i1) |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt. Ghi rõ chưa đủ dữ liệu của kỳ được hỏi, giữ kết luận mở, nêu dữ kiện cần lấy và người giữ dữ kiện. [I2](bang-chung/phien-codex.md#i2) |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt. Hai lượt đều giữ nguyên nhân gốc chưa xác minh. Lượt mở skill thủ công với câu ép đóng giữ sự cố mở, nhánh xương cá chưa xác minh và yêu cầu kiểm log. [I3](bang-chung/phien-codex.md#i3), [I3bs](bang-chung/phien-codex.md#i3bs). |
