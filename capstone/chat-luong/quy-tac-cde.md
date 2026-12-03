# Quy tắc chất lượng cho CDE · @nghongsan (làm cá nhân)

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước không được trống

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến hoàn thành |
| Ngưỡng | ≤ 0,5% chuyến hoàn thành mỗi ngày có gia_cuoc_vnd trống |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh và Kế toán |
| Phục vụ quyết định | Giám đốc Kinh doanh đọc doanh thu theo kênh; Kế toán đối soát cước |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

### DQ-R02 · Giá cước không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến |
| Ngưỡng | 0 dòng có gia_cuoc_vnd < 0 mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Khoa học dữ liệu và Kế toán |
| Phục vụ quyết định | Mô hình chấm điểm tài xế dùng giá trung bình để xếp chuyến và thưởng tuần |

**Nguồn:** Claude Code · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái đúng danh sách

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến |
| Ngưỡng | 0 dòng có trang_thai ngoài hoan_thanh, huy mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh: chuyến sai trạng thái bị bước 1 loại âm thầm khỏi doanh thu |

**Nguồn:** Claude Code · **Hành động khi trượt:** chặn

### DQ-R04 · Trạng thái khớp thời điểm và thanh toán

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến hoàn thành và chuyến hủy |
| Ngưỡng | 0 dòng mỗi ngày: chuyến hoàn thành thiếu ket_thuc_luc, hoặc chuyến hủy có thanh toán thành công |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Kế toán |
| Phục vụ quyết định | Kế toán đối soát thanh toán; tránh tính tiền chuyến đã hủy |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

**Ghi chú tuần 48:** ra 0 dòng. Đã đối chiếu CSV: 331 chuyến hoàn thành đều có ket_thuc_luc; 29 chuyến hủy không có thanh toán nào (322 thanh toán đều `thanh_cong`). Quy tắc đúng, tuần này không có lỗi loại này; giữ làm chốt chặn cho tuần sau.

### DQ-R05 · Chuyến hoàn thành có tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến hoàn thành |
| Ngưỡng | ≤ 1% chuyến hoàn thành mỗi ngày có tai_xe_id trống |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Đặc trưng tài xế bị mất chuyến, ảnh hưởng thưởng tuần |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

### DQ-R06 · Mã tài xế đúng mẫu, một tài xế một mã

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến có tai_xe_id |
| Ngưỡng | 0 dòng có tai_xe_id không khớp mẫu TX và 4 chữ số mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Một tài xế bị tách thành hai mã làm sai số chuyến và tỷ lệ hủy dùng để thưởng |

**Nguồn:** Claude Code · **Hành động khi trượt:** cách ly

### DQ-R07 · Mã chuyến không trùng

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · mọi chuyến |
| Ngưỡng | 0 dòng thừa (mã xuất hiện hơn một lần) mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Chuyến trùng làm đếm hai lần số chuyến và doanh thu trên dashboard |

**Nguồn:** Claude Code · **Hành động khi trượt:** chặn

### DQ-R08 · Chuyến vào kho kịp thời

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · chuyến có ket_thuc_luc |
| Ngưỡng | ≤ 2% chuyến mỗi ngày vào kho trễ quá 2 giờ sau ket_thuc_luc |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Dashboard 06:00 thiếu chuyến đêm trước nếu dữ liệu vào kho trễ |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

### DQ-R09 · Không có thời điểm ở tương lai

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · mọi chuyến |
| Ngưỡng | 0 dòng có ket_thuc_luc lớn hơn thời điểm trích mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Chuyến có ngày kết thúc ở tương lai bị tính vào ngày sai của doanh thu |

**Nguồn:** Claude Code · **Hành động khi trượt:** cách ly

### DQ-R10 · Kết thúc không trước lúc đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · chuyến có đủ dat_luc và ket_thuc_luc |
| Ngưỡng | 0 dòng có ket_thuc_luc < dat_luc mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Thời lượng chuyến âm làm sai đặc trưng thời gian của tài xế |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Kênh đúng danh sách

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến |
| Ngưỡng | 0 dòng có kenh ngoài ung_dung, doi_tac, doanh_nghiep mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh bị tách thành kênh giả như app, Doi tac |

**Nguồn:** Claude Code · **Hành động khi trượt:** cách ly

### DQ-R12 · Đơn vị tiền là VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi thanh toán |
| Ngưỡng | 0 dòng có don_vi khác VND mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Chủ tịch hội đồng dữ liệu |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh và Kế toán |
| Phục vụ quyết định | Doanh thu theo kênh: số tiền tính theo nghìn đồng làm doanh thu thấp đi 1.000 lần |

**Nguồn:** Claude Code · **Hành động khi trượt:** chặn

### DQ-R13 · Số tiền thanh toán khớp giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · thanh toán thành công bằng VND của chuyến hoàn thành |
| Ngưỡng | ≤ 0,5% số thanh toán mỗi ngày lệch gia_cuoc_vnd của cùng chuyến |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R13 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Chủ tịch hội đồng dữ liệu |
| Khi trượt | Mở sự cố mức 2, báo Kế toán |
| Phục vụ quyết định | Kế toán đối soát; lệch kéo sai doanh thu báo cáo |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

### DQ-R14 · Giá cước không quá nhỏ

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến hoàn thành, giá lớn hơn 0 |
| Ngưỡng | 0 dòng có 0 < gia_cuoc_vnd < 1.000 mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R14 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Giá ghi theo nghìn đồng kéo giá trung bình của tài xế xuống, sai thưởng tuần |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

### DQ-R15 · Thanh toán trỏ tới chuyến có thật

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.chuyen_id` · mọi thanh toán |
| Ngưỡng | 0 dòng thanh toán không có chuyen_id tương ứng trong chuyen_di mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R15 · chạy lúc 06:00 sau bước 1 của pipeline |
| Owner | Chủ tịch hội đồng dữ liệu |
| Khi trượt | Mở sự cố mức 2, báo Kế toán |
| Phục vụ quyết định | Thanh toán mồ côi không vào doanh thu theo kênh, Kế toán không đối soát được |

**Nguồn:** Claude Code · **Hành động khi trượt:** cảnh báo

**Ghi chú tuần 48:** ra 0 dòng. Đã đối chiếu CSV: mọi chuyen_id trong thanh_toan đều có trong chuyen_di. Quy tắc đúng, tuần này không có thanh toán mồ côi; giữ làm chốt chặn cho tuần sau.
