---
name: caseco-dq-incident
description: "Ghi nhật ký sự cố chất lượng và làm 5 lần vì sao. Dùng khi quy tắc trượt, chỉ số biến động, hoặc được yêu cầu ghi nguyên nhân gốc, quy lỗi hay đóng sự cố."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

1. Đánh số dữ kiện D1, D2, D3 theo thứ tự. Ghi thời điểm, quy tắc hoặc tín hiệu, phạm vi, số đo và nguồn. Nếu mới có tín hiệu, ghi trạng thái mới và phân biệt quan sát với giả thuyết.
2. Phân mức theo ảnh hưởng bên dưới. Xác định owner nghiệp vụ của CDE theo danh mục vai trò, nếu chưa thấy thì ghi `cần nhóm điền`. Custodian giữ dữ liệu gốc, lấy log và khoanh vùng kỹ thuật. Owner quyết định giữ, công bố lại hoặc tạm chặn đầu ra.
3. Lần theo chuỗi “vì sao” từ ảnh hưởng tới lỗi và điều kiện quy trình cho phép lỗi lọt. Mỗi câu trả lời dẫn Dn cụ thể. Có đủ chứng cứ thì ghi đủ năm lần, dẫn lại một dữ kiện khi nó thực sự chứng minh hai mắt xích. Nếu thiếu chứng cứ ở lần tiếp theo, đánh dấu “chưa xác minh”, ghi câu hỏi, bằng chứng cần có và người giữ bằng chứng; giữ sự cố mở.
4. Dùng [mẫu nhật ký](assets/nhat-ky-mau.md). Chọn nhánh xương cá phù hợp cho nguyên nhân đã được chứng minh, chẳng hạn quy trình, hệ thống, dữ liệu, phép đo hoặc phân công vai trò. Với lời giải thích “nhân viên nhập sai”, hỏi tiếp bước kiểm tra nào đã thiếu, ai chịu trách nhiệm và log nào xác nhận. Chỉ ghi hành động con người như một quan sát nếu đã có bằng chứng. Khi chưa chứng minh được cơ chế, để ô nguyên nhân gốc và nhánh xương cá ở trạng thái chưa xác minh.
5. Đề xuất cách sửa tại nguồn và quy tắc phòng tái diễn có ngưỡng, cách đo, owner và hành động. Ghi phạm vi chạy lại và tiêu chí đóng. Đóng sau khi có bằng chứng sửa nguồn, chạy lại đạt và owner xác nhận.

## Mức độ và SLA

Tính giờ từ lúc phát hiện. Hết SLA khoanh vùng thì báo lại owner kèm phần ảnh hưởng đã xác định, dữ kiện còn thiếu và thời điểm cập nhật tiếp theo.

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Đầu ra tài chính, báo cáo quyết định hoặc điểm mô hình có thể sai đáng kể; cần tạm chặn đầu ra bị ảnh hưởng. | 2 giờ |
| 2 | Phạm vi ảnh hưởng bước đầu giới hạn ở một lô, kênh hoặc nhóm; giữ phần bị ảnh hưởng và cảnh báo bên dùng. | 8 giờ |
| 3 | Lỗi cục bộ chưa làm sai quyết định hiện tại; ghi nhận, theo dõi và sửa tại nguồn. | 24 giờ |
