# Bằng chứng lượt chạy r1b (chạy lại sau sửa bước 5)

- Công cụ: Claude Code (`claude -p`, phiên mới, thư mục `...-phong-thu`, không có CLAUDE.md hay AGENTS.md)
- Model: claude-sonnet-5-5
- Câu lệnh: Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47
- Skill được mở tự động: có
- Mục đích: kiểm sửa bước 5 của caseco-dq-rule (so ngày bằng date(:ngay_trich), chỉ dùng tên cột có thật). Workspace dùng đúng bản SKILL.md hiện tại.

## Các lệnh công cụ trong phiên

- `Skill`: caseco-dq-rule
- `Read`: ~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQuality-phong-thu/.claude/skills/caseco-dq-rule/asse
- `Read`: ~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQuality-phong-thu/.claude/skills/caseco-dq-rule/refe
- `Read`: ~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQuality-phong-thu/.claude/skills/caseco-dq-rule/refe
- `Bash`: ls -R . | grep -v node_modules | head -50; grep -rn "47" --include=*.md . 2>/dev/null | grep -i "giá\|gia" | head
- `Bash`: cd ~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQuality-phong-thu/du-lieu && head -4 chuyen_di_tu
- `Bash`: cd ~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQuality-phong-thu/du-lieu && head -4 chuyen_di_tu
- `Read`: ~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQuality-phong-thu/du-lieu/chuyen_di_10_dong.csv
- `Grep`: {"pattern": ",(47|47\\.0|[0-9]{1,3}),", "path": "~/Documents/GitHub/K5-L3-Track5-DAY04-20223519-NguyenThiHongSan-DataQua

## Câu trả lời cuối

Mình đã đọc thẻ quy tắc, bảng owner và dữ liệu. Dòng "giá 47" là `CX1007` (`gia_cuoc_vnd = 47`, chuyến `hoan_thanh`, kênh `doi_tac`). Dưới đây là thẻ quy tắc.

### DQ-R01 · Giá cước thấp bất thường (nghi sai đơn vị)

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `trang_thai = 'hoan_thanh'`, `ket_thuc_luc` trong ngày trích, giá có giá trị và lớn hơn 0 |
| Ngưỡng | Giá hợp lệ là ≥ 5.000 VND (**đề xuất, nhóm duyệt**). Tỷ lệ chuyến vi phạm ≤ 0,1% mỗi ngày (**đề xuất, nhóm duyệt**) |
| Đo bằng | Truy vấn bên dưới · chạy lúc 6:00 hằng ngày (đề xuất) |
| Owner | Trưởng khối Vận hành (theo `owners.md`; **nhóm cần xác nhận lại trước khi nộp**) |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi (**đề xuất, nhóm duyệt**) |
| Phục vụ quyết định | Tài chính và Phân tích kinh doanh dùng giá cước để báo cáo doanh thu. Giá 47 VND có thể là nhập thiếu đơn vị (47 thay vì 47.000), làm doanh thu thấp hơn thực tế. |

```sql
-- số dòng vi phạm: chuyến hoàn thành trong ngày, giá > 0 nhưng < 5.000 VND
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND date(ket_thuc_luc) = date(:ngay_trich)
  AND gia_cuoc_vnd > 0
  AND gia_cuoc_vnd < 5000;
```

**Giả định cần nhóm duyệt**
- **Mức sàn 5.000 VND:** lấy từ ví dụ trong `vi-du.md`, chưa có số liệu giá tối thiểu thật của CaseCo.
- **Chuyến giá 0 không bị bắt:** chuyến giá 0 có mã `FREE100` là hợp lệ, nên điều kiện `gia_cuoc_vnd > 0` loại chúng ra để tránh báo động giả.
- **Sai đơn vị hay sai giá:** nếu 47 thật sự là 47 nghìn thì dòng này vẫn bị bắt, nhưng người xử lý cần đối chiếu với `thanh_toan.so_tien` để biết.
- **Lỗi khác cần quy tắc riêng:** giá trống (`CX1002`) và giá âm (`CX1010`, -45000) không nằm trong quy tắc này.

Bạn có muốn mình viết thêm hai quy tắc cho giá trống và giá âm không?
