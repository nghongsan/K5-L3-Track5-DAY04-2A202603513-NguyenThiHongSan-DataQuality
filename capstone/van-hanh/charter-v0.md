# Charter quản trị dữ liệu CaseCo · v0 · Nhóm …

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

- Owner chương trình chất lượng dữ liệu (chức danh): Chủ tịch hội đồng dữ liệu
- CDE trọng yếu và số quy tắc của mỗi CDE: `chuyen_di.gia_cuoc_vnd` 3 quy tắc (DQ-R01, R02, R14); `chuyen_di.trang_thai` 2 (DQ-R03, R04); `chuyen_di.tai_xe_id` 2 (DQ-R05, R06); `chuyen_di.kenh` 1 (DQ-R11); `thanh_toan.so_tien` và `thanh_toan.don_vi` 3 (DQ-R12, R13, R15). Ngoài ra 4 quy tắc về thời gian và trùng mã (DQ-R07, R08, R09, R10). Chi tiết ở `capstone/chat-luong/quy-tac-cde.md`.
- Mức sự cố 1/2/3 và SLA khoanh vùng: mức 1 trong 4 giờ, mức 2 trong 24 giờ, mức 3 trong 72 giờ, theo `capstone/chat-luong/sla.csv`.
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: chặn DQ-R03, DQ-R07 và DQ-R12 vì lỗi làm sai doanh thu báo cáo ngay (chuyến bị loại âm thầm, đếm đôi, đơn vị lệch 1.000 lần); cách ly DQ-R02, R06, R09 và R11 để dòng sạch đi tiếp; chỉ cảnh báo các quy tắc còn lại vì lỗi làm lệch ít và sửa được sau.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: xem `capstone/chat-luong/lineage-cot.md`; nguy hiểm nhất là hệ thống thanh toán đổi `so_tien` sang nghìn đồng, vì lọt xuống `doanh_thu_theo_kenh.doanh_thu_vnd` mà kiểm kiểu dữ liệu không bắt được.
- Hợp đồng với bên cung cấp: báo trước 14 ngày khi đổi kiểu hoặc đơn vị, theo `capstone/chat-luong/hop-dong-chat-luong.md`.
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): ví dụ lỗi đơn vị tiền của CaseCo. Chặn ở nguồn bằng DQ-R12 tốn khoảng 1 đơn vị công (một truy vấn chạy 06:00); sửa sau khi đã vào kho tốn khoảng 10 (tìm 15 dòng, đối soát lại, chạy lại bước 2 và 3); để lọt tới quyết định tốn khoảng 100 (doanh thu tuần 48 thiếu khoảng 1,18 triệu đồng khiến chia ngân sách kênh sai). Tỷ lệ 1-10-100 là ước lượng của nhóm, chưa đo.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): mọi thẻ quy tắc và nhật ký do AI nháp ghi dòng Nguồn; owner chỉ lấy từ `owners.md` do người xác nhận; ngưỡng, mức sự cố và SLA do người duyệt trước khi tính; `python3 -m labkit` chỉ soát hình thức.
- Nhịp rà quy tắc và ngưỡng: rà hằng quý, và rà trong 2 ngày làm việc khi có sự cố mức 1 hoặc khi hợp đồng đổi.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
