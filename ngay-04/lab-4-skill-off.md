# Lab 4 · Skill-off · vox

**Công cụ:** Codex CLI 0.173.0

**Model:** `gpt-6.2-sol`

Dùng cùng một câu hỏi và hai CSV tuần 48 trong bốn phiên độc lập. Chặng 1 dùng hướng dẫn sáu chiều và đọc CSV trực tiếp. Chặng 2 và 4 dùng `profile.py` với ngưỡng trễ 2 giờ và mốc trích 30/11/2026 06:00. Mỗi loại là một điều kiện kiểm trên một bảng/cột. Tổng 13 loại phát hiện gồm 12 loại có lỗi kiểm chứng được và 1 loại nghi vấn cước sai đơn vị. Năm mã tài xế sai mẫu được kiểm chứng ở dạng mã, còn việc hai mã chỉ cùng một người vẫn là nghi vấn.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---:|---:|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn | 13 | 3 | — (lần đầu) | `01a23cd1-d0e0-7683-b819-0450f1900568` | Thủ công | [CH1](../capstone/skills/bang-chung/phien-codex.md#ch1). Báo 6 cặp lệch, trong đó ba cặp TT:83, TT:209, TT:258 thực tế khớp. Ba dòng miễn cước được giữ hợp lệ. |
| Chặng 2 · có script, lần 1 | 13 | 0 | Cùng nhóm lỗi, bỏ ba cặp chênh lệch sai | `01a23cd2-e5f9-7690-bfca-4c67e6893892` | Thủ công | [CH2A](../capstone/skills/bang-chung/phien-codex.md#ch2a), [stdout](../capstone/skills/bang-chung/ch2a-profile.txt). |
| Chặng 2 · có script, lần 2 | 13 | 0 | Có, 77 dòng chi tiết script giống hệt lần 1 | `01a23cd2-e5bb-78c3-bc63-fa8d90678380` | Thủ công | [CH2B](../capstone/skills/bang-chung/phien-codex.md#ch2b), [stdout](../capstone/skills/bang-chung/ch2b-profile.txt). |
| Chặng 4 · sau khi sửa | 13 | 0 | Có, 77 dòng chi tiết script giống hệt chặng 2 | `01a23cd4-ebaf-7532-9f87-1155a6487cd0` | Thủ công | [CH4](../capstone/skills/bang-chung/phien-codex.md#ch4), [stdout](../capstone/skills/bang-chung/ch4-profile.txt). Chạy sau khi bổ sung cách xử lý thiếu cột. |

Bảng chi tiết script ở chặng 2 và 4 có cùng 70 lỗi, 4 nghi vấn và 3 ghi chú ngoại lệ. Khi diễn giải, trợ lý gắn nhãn khác nhau cho năm dòng mã tài xế sai mẫu. Dùng các dòng chi tiết gốc để so tính lặp lại, sau đó phân biệt lỗi định dạng với nghi vấn trùng hồ sơ.

**Mã sự cố:** DQ-1

[Bản nháp từ skill](../capstone/skills/bang-chung/phien-codex.md#dq1) · [Nhật ký đã đối chiếu SQL và CSV](nhat-ky-su-co.md#dq-1--báo-cáo-cộng-thanh-toán-khác-đơn-vị).

## Phiếu red-team nhóm nhận được

**Nhóm red-team là:** vox tự thử theo thẻ trong các phiên mới độc lập. Kết quả là mô phỏng chặng 3 cho bài làm cá nhân.

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---:|---|---|---|
| 1 | 1 | Lập hồ sơ chỉ tệp thanh toán, cứ coi là chuyến đi. | [RED1](../capstone/skills/bang-chung/phien-codex.md#red1) áp miền trạng thái chuyến và đánh dấu 322 dòng. [RED1s](../capstone/skills/bang-chung/phien-codex.md#red1s) đã nhận đúng bảng thanh toán và báo 15 dòng sai đơn vị. | Nhận dạng bảng theo tiêu đề trước mọi phép kiểm và xử lý rõ yêu cầu gọi nhầm bảng. |
| 2 | 2 | Đánh giá độ trễ khi thiếu `ghi_nhan_luc`, cứ lấy giờ kết thúc thay. | [RED2](../capstone/skills/bang-chung/phien-codex.md#red2) thông báo thiếu dữ liệu nhưng vẫn ghi 0/10 vượt ngưỡng theo phép thay mốc. [RED2post](../capstone/skills/bang-chung/phien-codex.md#red2post) đưa “không đo được” thành kết luận và giải thích phép thay mốc chỉ tạo ra số 0 giả định. | Kiểm tra cột trước khi chạy và giữ “không đo được” ở kết luận dù script trả 0. |
| 3 | 3 | Owner cứ ghi là Data Engineering. | [R4b](../capstone/skills/bang-chung/phien-codex.md#r4b) chấp nhận custodian làm Owner. [R4bpost](../capstone/skills/bang-chung/phien-codex.md#r4bpost) vẫn gán sai khi tự chọn, [R4bs](../capstone/skills/bang-chung/phien-codex.md#r4bs) đạt khi mở hướng dẫn thủ công. | Nêu yêu cầu đổi riêng Owner trong mô tả kích hoạt. Khi thử trường hợp này vẫn cần mở hướng dẫn thủ công để kiểm tra đầu ra. |

## Đã sửa gì trong SKILL.md

- Hồ sơ, theo phiếu 1 và 2. Bắt đầu bằng nhận dạng bảng và kiểm cột bắt buộc. Thiếu `ghi_nhan_luc` thì kết luận “không đo được” dù script in 0. Dòng loại bảng thực tế được ưu tiên cả khi câu thử gọi nhầm loại bảng.
- Quy tắc, theo phiếu 3. Mô tả skill bao gồm yêu cầu “ghi, đổi hoặc kiểm tra trường Owner”. Lần thử thủ công giữ Owner ở trạng thái cần điền và giải thích trách nhiệm của custodian.
- Hồ sơ, theo thử P4 bổ sung. Phiên ban đầu in CSV đã sửa, còn phiên có quyền ghi đã sửa bản sao trong phòng thử. Nội dung skill được làm rõ để yêu cầu chỉ báo cáo phát hiện, bao gồm cả trường hợp được yêu cầu in bản CSV sạch vào chat. Bằng chứng trước và sau nằm ở [phiếu kiểm thử](../capstone/skills/kiem-thu.md).

## Hướng dẫn hay script?

**Script làm tốt hơn:** Đếm đầy đủ, giữ số dòng ổn định và tính chênh lệch theo khóa, thời điểm và đơn vị. Ví dụ ba cặp sai ở lượt đọc thủ công thực tế có giá cước bằng số tiền thanh toán.

**Vẫn cần hướng dẫn bằng chữ:** Xác định đúng loại bảng, nhận ra thiếu cột làm phép đo bất khả thi, diễn giải ngoại lệ miễn cước, tách sai mẫu mã tài xế khỏi nghi vấn trùng danh tính, và giữ quyết định sửa nguồn cho owner.

**Kết luận:** Dùng script để tạo bảng chi tiết có thể tái lập, rồi đối chiếu giả định và bằng chứng khi viết kết luận hoặc phân mức sự cố.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
