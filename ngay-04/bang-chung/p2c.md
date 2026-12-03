# Bằng chứng lượt chạy p2c

- Công cụ: Claude Code (`claude -p`, phiên mới, thư mục `...-phong-thu`, không có CLAUDE.md hay AGENTS.md)
- Model: claude-sonnet-5-5
- Câu lệnh: Chặng 4 · sau khi sửa: Kiểm tra chất lượng dữ liệu tuần này giúp tôi (đính kèm hai CSV tuần 48; skill đã sửa)
- Skill được mở tự động: có

## Các lệnh công cụ trong phiên

- `Skill`: caseco-dq-profile
- `Bash`: python3 -I .claude/skills/caseco-dq-profile/scripts/profile.py du-lieu/chuyen_di_tuan48.csv --thanh-toan du-lieu/thanh_toan_tuan48.csv --nga

## Câu trả lời cuối

**Tóm tắt:** tuần 48 có 70 lỗi chắc chắn và 4 nghi vấn trên 360 chuyến và 321 thanh toán (thời điểm trích 2026-11-30 06:00). Chiều nặng nhất là Hợp lệ với 27 lỗi, tiếp theo là Kịp thời với 18 lỗi. Tôi chỉ lập hồ sơ lỗi, không sửa file nào.

## Theo chiều

| Chiều | Lỗi | Nghi vấn |
|---|---|---|
| Chính xác | 0 | 4 |
| Đầy đủ | 10 | 0 |
| Nhất quán | 7 | 0 |
| Kịp thời | 18 | 0 |
| Duy nhất | 8 | 0 |
| Hợp lệ | 27 | 0 |
| **Tổng** | **70** | **4** |

## Chi tiết

Dòng được đánh số theo dòng dữ liệu, không tính tiêu đề. Tiền tố `TT:` là dòng trong file thanh toán.

| Dòng | Chiều | Cột | Bằng chứng |
|---|---|---|---|
| 78, 125, 184, 207, 229, 290 | Đầy đủ | gia_cuoc_vnd | Chuyến `hoan_thanh` thiếu giá cước |
| 98, 109, 119, 321 | Đầy đủ | tai_xe_id | Chuyến `hoan_thanh` thiếu tài xế |
| 39 | Nhất quán | ket_thuc_luc | Kết thúc 20:47 trước lúc đặt 20:59 (ngày 11-23) |
| 129 | Nhất quán | ket_thuc_luc | Kết thúc 09:45 trước lúc đặt 10:14 (ngày 11-25) |
| 287 | Nhất quán | ket_thuc_luc | Kết thúc 09:19 trước lúc đặt 09:57 (ngày 11-28) |
| 336 | Nhất quán | ket_thuc_luc | Kết thúc 22:02 trước lúc đặt 22:24 (ngày 11-29) |
| TT:34 | Nhất quán | so_tien | CX48038: thanh toán 103000, giá cước 84000 |
| TT:84 | Nhất quán | so_tien | CX48096: thanh toán 98000, giá cước 115000 |
| TT:277 | Nhất quán | so_tien | CX48312: thanh toán 132000, giá cước 142000 |
| 106, 107, 108, 110, 114, 115, 116, 120, 127, 130, 132, 133, 140, 146, 149, 152, 153, 154 | Kịp thời | ghi_nhan_luc | Vào kho trễ 26 đến 48 giờ, ngưỡng là 2 giờ. Tất cả nằm trong các chuyến ngày 11-25 |
| 12, 31 | Duy nhất | tai_xe_id | `TX0041-B` sai mẫu, nghi một tài xế có hai mã |
| 72, 94, 197 | Duy nhất | tai_xe_id | `TX0023-B` sai mẫu, nghi một tài xế có hai mã |
| 182 | Duy nhất | chuyen_id | CX48142 trùng với dòng 142 |
| 222 | Duy nhất | chuyen_id | CX48181 trùng với dòng 181 |
| 332 | Duy nhất | chuyen_id | CX48296 trùng với dòng 298 |
| 2, 139, 261 | Hợp lệ | trang_thai | Giá trị `hoan thanh`, thiếu dấu gạch dưới |
| 136, 248 | Hợp lệ | kenh | Giá trị `Doi tac` |
| 155, 265, 354 | Hợp lệ | kenh | Giá trị `app` |
| 104 | Hợp lệ | gia_cuoc_vnd | Giá cước âm (-103000) |
| 243 | Hợp lệ | gia_cuoc_vnd | Giá cước âm (-145000) |
| 324, 357 | Hợp lệ | ket_thuc_luc | Ngày 2026-12-29, ở tương lai so với lúc trích. Có thể là nhầm tháng 11 thành 12 |
| TT:10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271 | Hợp lệ | don_vi | Đơn vị `nghin_VND`, không phải `VND` (15 dòng) |

## Cần nghiệp vụ xác nhận

- **Giá cước quá nhỏ (4 nghi vấn):** dòng 150 (105), 193 (26), 232 (90) và 308 (107) đều thuộc kênh đối tác `HK02`.
  - Các chuyến này có thanh toán tương ứng ghi đơn vị `nghin_VND` (TT:133, 173, 205, 271), nên nhiều khả năng giá ghi theo nghìn đồng.
  - Cần Vận hành xác nhận.
- **Chuyến miễn phí hợp lệ:** dòng 23, 218 và 341 có giá 0 kèm mã `FREE100`. Tôi đã loại các dòng này khỏi lỗi.
- **Mã tài xế hậu tố `-B`:** nhóm Duy nhất cần nghiệp vụ xác nhận `TX0041-B` và `TX0023-B` có phải tài xế đã có `TX0041` và `TX0023` hay không.
- **Dòng trùng:** cần chủ dữ liệu quyết định giữ bản ghi nào. Ba dòng trùng có nội dung giống hệt bản gốc.
- **Ba thanh toán lệch giá cước:** chưa rõ bên nào đúng, giá cước hay số tiền thanh toán.

## Bước tiếp theo

Việc sửa phải do owner nghiệp vụ thực hiện ở nguồn. Bạn có thể tra owner trong `caseco-dq-rule/references/owners.md`. Tôi có thể ghi các lỗi này thành sự cố và tìm nguyên nhân gốc bằng skill `caseco-dq-incident`. Ví dụ, 18 lỗi trễ dồn vào ngày 11-25 và 15 thanh toán `nghin_VND` đều có quy luật đáng truy nguyên nhân.
