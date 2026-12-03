# Charter quản trị dữ liệu CaseCo · v0 · vox

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

Các chức danh cấp CDE, ngưỡng, mức sự cố và thời hạn dưới đây là đề xuất cho CaseCo trong lab.

- **Owner chương trình chất lượng dữ liệu:** Trưởng khối Tài chính. Trưởng khối Vận hành phụ trách trạng thái, khóa và thời gian chuyến đi. Trưởng bộ phận Vận hành Tài xế phụ trách mã tài xế và Giám đốc Kinh doanh phụ trách kênh. Đối chiếu chức danh ở [danh mục owner](../skills/caseco-dq-rule/references/owners.md).
- **CDE trọng yếu và số quy tắc của mỗi CDE:** Giá cước có 4 quy tắc (R01, R02, R14, R17), trạng thái chuyến có 2 (R03, R04), mã tài xế có 2 (R05, R06), kênh có 1 (R07), số tiền thanh toán có 2 (R09, R15) và đơn vị thanh toán có 1 (R08). R10–R13 và R16 bổ sung kiểm tra khóa và thời gian. Mã đầy đủ và phạm vi đo nằm ở [thẻ quy tắc](../chat-luong/quy-tac-cde.md).
- **Mức độ và SLA khoanh vùng:** Mức 1 tối đa 2 giờ khi có thể sai quyết định doanh thu, phân bổ chuyến hoặc thưởng. Mức 2 tối đa 8 giờ khi khoanh được dòng ảnh hưởng. Mức 3 tối đa 24 giờ với tín hiệu cần kiểm chứng, tác động hạn chế. Tính từ khi cảnh báo được nhận, ghi phạm vi và người xử lý vào nhật ký. [Bảng SLA](../chat-luong/sla.csv)
- **Hành động:** Chặn công bố đầu ra bị ảnh hưởng khi R03, R08, R09, R10, R15 trượt vì có thể làm mất hoặc nhân dòng, hoặc làm sai tổng tiền. Cảnh báo R12 và R14 vì cần xác minh thời gian đến muộn và giá thấp. Cách ly dòng vi phạm ở các quy tắc còn lại, định danh nhóm ngày/kênh hoặc tài xế bị ảnh hưởng và giữ số chưa đạt để rà soát. Lưu batch gốc và bằng chứng.
- **Lineage cột:** Số tiền khác đơn vị đi qua staging rồi vào phép cộng doanh thu, làm sai tổng ngày/kênh trong dashboard. Báo Trưởng khối Tài chính và Giám đốc Kinh doanh. Nếu lỗi đi vào đặc trưng tài xế, báo thêm Vận hành Tài xế và Khoa học dữ liệu. [Lineage và phân tích tác động](../chat-luong/lineage-cot.md)
- **Hợp đồng với bên cung cấp:** Báo trước 14 ngày khi đổi kiểu hoặc đơn vị, nêu ngày chuyển đổi và chạy đối soát cả hai phiên bản. [Hợp đồng sáu cột](../chat-luong/hop-dong-chat-luong.md)
- **Chi phí một lỗi theo 1-10-100:** Nếu hệ thống thanh toán đổi sang nghìn đồng, thêm kiểm đơn vị ở nguồn tốn khoảng 200.000 đồng cho 1 giờ. Sửa sau khi vào kho tốn khoảng 2 triệu đồng cho 10 giờ đối soát và chạy lại. Để lọt vào dashboard có thể khiến 20 triệu đồng ngân sách bị chuyển nhầm nếu 20% của 100 triệu đồng được phân bổ theo số sai. Đơn giá giả định 200.000 đồng/giờ.
- **Duyệt bản nháp của trợ lý AI:** Steward đối chiếu phạm vi, đơn vị, nguồn bằng chứng và trường hợp hợp lệ với thẻ. Owner nghiệp vụ duyệt ngưỡng và hành động. Data Engineering chạy kiểm thử SQL trên ca lỗi và ca sạch. Với sự cố, người xử lý xác minh từng mắt xích nguyên nhân trước khi chốt hoặc ghi yêu cầu bổ sung bằng chứng.
- **Nhịp rà quy tắc:** Rà hằng tháng và khi bên cung cấp đổi hợp đồng, pipeline đổi SQL hoặc một sự cố lặp lại. So số cảnh báo đúng/sai, kiểm một kỳ khác và ghi lý do vào phiên bản mới trước khi đổi ngưỡng.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
