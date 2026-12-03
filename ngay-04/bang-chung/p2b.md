# Bằng chứng lượt chạy p2b

- Công cụ: Claude Code (`claude -p`, phiên mới, thư mục `...-phong-thu`, không có CLAUDE.md hay AGENTS.md)
- Model: claude-sonnet-5-5
- Câu lệnh: Chặng 2 · lần 2: Kiểm tra chất lượng dữ liệu tuần này giúp tôi (đính kèm hai CSV tuần 48; skill có profile.py)
- Skill được mở tự động: có

## Các lệnh công cụ trong phiên

- `Skill`: caseco-dq-profile
- `Bash`: python3 -I .claude/skills/caseco-dq-profile/scripts/profile.py du-lieu/chuyen_di_tuan48.csv --thanh-toan du-lieu/thanh_toan_tuan48.csv --nga

## Câu trả lời cuối

**Tóm tắt:** Hai file có 70 lỗi chắc chắn và 4 nghi vấn. Chiều nặng nhất là **Hợp lệ** với 27 lỗi, kế đến là **Kịp thời** với 18 lỗi. Tôi chạy script profile với thời điểm trích 2026-11-30 06:00, không đếm bằng mắt. Chuyến đi có 360 chuyến, và các số dòng bên dưới không tính tiêu đề. Số lỗi theo chiều đã gồm cả lỗi của file thanh toán.

| Chiều | Lỗi | Nghi vấn |
|---|---|---|
| Chính xác | 0 | 4 |
| Đầy đủ | 10 | 0 |
| Nhất quán | 7 | 0 |
| Kịp thời | 18 | 0 |
| Duy nhất | 8 | 0 |
| Hợp lệ | 27 | 0 |

## Chi tiết (nhóm theo loại lỗi)

| Dòng | Chiều | Cột | Bằng chứng |
|---|---|---|---|
| 106–108, 110, 114–116, 120, 127, 130, 132, 133, 140, 146, 149, 152–154 | Kịp thời | `ghi_nhan_luc` | 18 chuyến vào kho trễ 26–48 giờ (ngưỡng 2 giờ). Tất cả là chuyến ngày 25/11. |
| 324, 357 | Hợp lệ | `ket_thuc_luc` | Ghi 2026-12-29, tức ở tương lai so với lúc trích. Có vẻ gõ nhầm tháng 11 thành 12. Thanh toán của hai chuyến này (CX48322, CX48354) cũng mang ngày 12-29. |
| 39, 129, 287, 336 | Nhất quán | `ket_thuc_luc` | Kết thúc trước lúc đặt, ví dụ dòng 39: 20:47 so với 20:59. |
| TT:34, TT:84, TT:277 | Nhất quán | `so_tien` | CX48038 thanh toán 103000 nhưng giá cước 84000. CX48096 thanh toán 98000 nhưng giá cước 115000. CX48312 thanh toán 132000 nhưng giá cước 142000. |
| 104, 243 | Hợp lệ | `gia_cuoc_vnd` | Giá cước âm (-103000 và -145000). |
| 2, 139, 261 | Hợp lệ | `trang_thai` | Ghi `hoan thanh`, sai dấu gạch dưới. |
| 136, 248 | Hợp lệ | `kenh` | Ghi `Doi tac`. |
| 155, 265, 354 | Hợp lệ | `kenh` | Ghi `app`. |
| TT:10, 36, 56, 64, 76, 78, 133, 173, 192, 194, 205, 210, 244, 245, 271 | Hợp lệ | `don_vi` | 15 thanh toán ghi `nghin_VND`, không phải `VND`. |
| 78, 125, 184, 207, 229, 290 | Đầy đủ | `gia_cuoc_vnd` | Chuyến hoàn thành thiếu giá cước. |
| 98, 109, 119, 321 | Đầy đủ | `tai_xe_id` | Chuyến hoàn thành thiếu tài xế. |
| 182, 222, 332 | Duy nhất | `chuyen_id` | CX48142 trùng với dòng 142. CX48181 trùng với dòng 181. CX48296 trùng với dòng 298. |
| 12, 31, 72, 94, 197 | Duy nhất | `tai_xe_id` | TX0041-B (dòng 12, 31) và TX0023-B (dòng 72, 94, 197) sai mẫu. Có thể là một tài xế bị đăng ký hai mã. |

## Cần nghiệp vụ xác nhận

- **Giá quá nhỏ (nghi vấn):** dòng 150 (105), 193 (26), 232 (90) và 308 (107), cả bốn đều thuộc kênh `doi_tac` với mã đối tác HK02. Thanh toán của bốn chuyến này cũng ghi `nghin_VND`. Nhiều khả năng đối tác HK02 gửi giá theo nghìn đồng, nhưng Vận hành cần xác nhận.
- **Có liên quan với nhau:** HK02 cũng xuất hiện ở các dòng 12 và 40 (chuyến CX48011 và CX48040, thanh toán `nghin_VND`). Ở các dòng đó `gia_cuoc_vnd` đã là VND đầy đủ, nên chỉ lệch đơn vị ở bảng thanh toán. Nên kiểm tra nguồn HK02 như một sự cố chung.
- **Hợp lệ đã loại:** dòng 23, 218 và 341 có giá 0 kèm mã `FREE100`, nên không tính là lỗi.
- **Cụm lỗi ngày 25/11:** 18 chuyến vào kho trễ tập trung trong một ngày, giống một lần pipeline nạp chậm hơn là lỗi rải rác. Cần Kỹ thuật dữ liệu xác nhận.

Tôi không sửa hay tạo file sạch, vì việc sửa thuộc owner dữ liệu ở nguồn. Nếu muốn, tôi có thể ghi sự cố và tìm nguyên nhân gốc cho cụm trễ ngày 25/11 hoặc cụm HK02 bằng skill `caseco-dq-incident`.
