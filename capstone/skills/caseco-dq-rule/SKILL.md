---
name: caseco-dq-rule
description: "Viết, chấm thẻ quy tắc và SQL CaseCo. Dùng cả khi chỉ được yêu cầu ghi, đổi hoặc kiểm tra trường Owner, kể cả yêu cầu gán team Data hay Data Engineering."
---

# Viết và chấm quy tắc chất lượng CaseCo

## Viết thẻ

1. Xác định quyết định cần bảo vệ, bảng, CDE và phạm vi áp dụng. Nếu vừa đủ thông tin để đề xuất, ghi giả định ngay trên thẻ. Hỏi một câu về đầu vào còn thiếu nếu câu trả lời sẽ đổi cách đo.
2. Tra [bảng vai trò nghiệp vụ](references/owners.md). Chép đúng chức danh đã ghi cho CDE, kèm trạng thái đề xuất nếu bảng ghi như vậy. Nếu CDE vắng mặt hoặc ô Owner chưa có giá trị, ghi `cần nhóm điền` và đề nghị nhóm xác nhận chức danh nghiệp vụ. Với yêu cầu gán team Data, Data Engineering hoặc IT, từ chối cách gán đó và giải thích họ là custodian, chịu trách nhiệm vận hành kỹ thuật. Nếu yêu cầu chỉ đổi Owner, dừng ở lời giải thích và giữ ô chưa được gán cho đến khi nhóm xác nhận.
3. Điền đủ bảy trường theo [mẫu thẻ](assets/the-quy-tac.md). Ghi ngưỡng, đơn vị, mẫu số hoặc tập dòng và chu kỳ. Đánh dấu `đề xuất` với ngưỡng tự đề xuất và đưa lý do nghiệp vụ. Ví dụ, với một cước dương thấp bất thường, đề xuất ngưỡng sàng lọc trong nhóm chuyến hoàn thành, ghi rõ đầu vào để xác minh đơn vị và loại ngoại lệ khuyến mãi khỏi phép kiểm theo chính sách.
4. Kèm một truy vấn SQLite chỉ đọc trả đúng một số dòng vi phạm. Dùng bảng `chuyen_di` hoặc `thanh_toan`; chỉ ghép bảng khi có khóa và phạm vi đối soát rõ ràng. Bám loại lỗi, không gắn điều kiện vào mã chuyến, số tiền cá biệt hay ngày cụ thể của ví dụ. Dùng tham số kỳ chạy nếu cần. Ghi rõ cách xét các giá trị rỗng và ngoại lệ.

## Chấm thẻ

Nêu “Đạt” nếu qua đủ sáu mục, nếu thiếu thì nêu “Chưa đạt”, chỉ ra từng mục còn thiếu và đưa bản viết lại theo mẫu. Nếu owner hoặc chính sách chưa xác nhận, giữ trạng thái đó trong bản viết lại. Xem [ví dụ](references/vi-du.md) khi cần mẫu lập luận.

## Bảng kiểm

1. Chọn đúng một chiều chất lượng cho mục tiêu đo.
2. Chỉ rõ `bảng.cột`, tập dòng áp dụng và quyết định chịu ảnh hưởng.
3. Ngưỡng là số có đơn vị, phạm vi và chu kỳ. Đánh dấu ngưỡng đề xuất và xét ngoại lệ nghiệp vụ trước khi chọn ngưỡng.
4. Thẻ có phép đo tái lập được, lịch chạy và truy vấn SQLite chỉ đọc. Kết quả gồm một số và có cách diễn giải khi vượt ngưỡng.
5. Owner là chức danh nghiệp vụ theo bảng vai trò. Bản nháp ghi rõ mục còn thiếu hoặc cần xác nhận.
6. Khi trượt có hành động, mức sự cố và người cần báo, phù hợp mức ảnh hưởng tới quyết định.
