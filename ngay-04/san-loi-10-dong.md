# Phiếu săn lỗi · 10 dòng · Chu trình 1 · @nghongsan (làm cá nhân)

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Đủ cột, giá 64000 hợp lý, kết thúc sau lúc đặt, ghi nhận 1 phút sau kết thúc | — |
| 2 | CX1002 | Lỗi | Đầy đủ | gia_cuoc_vnd trống ở chuyến hoan_thanh | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | kenh = 'Doi tac' (viết hoa, có dấu cách), đúng là doi_tac | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | ket_thuc_luc 08:05 trước dat_luc 08:20 | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | ghi_nhan_luc 2026-11-25 10:15, trễ 3 ngày sau ket_thuc_luc 2026-11-22 09:01 | Marketing |
| 6 | CX1005 | Lỗi | Duy nhất | CX1005 xuất hiện hai lần (dòng 5 và 6), cùng nội dung chuyến | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | gia_cuoc_vnd = 47, nhỏ bất thường, có thể ghi theo nghìn đồng; cần Vận hành xác nhận | Tài chính |
| 8 | CX1008 | Lỗi | Duy nhất | tai_xe_id = 'TX0023-B' không đúng mẫu TX + 4 số, TX0023 đã có ở CX1002 | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | ket_thuc_luc 2026-12-22 cách dat_luc đúng một tháng và ở sau ghi_nhan_luc 2026-11-22 | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | gia_cuoc_vnd = -45000, giá cước âm | Tài chính |

**Cặp chấm chéo là:** Không có, làm cá nhân; chưa có người chấm chéo.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Không áp dụng (một người làm). Dòng 7 (giá 47) là dòng khó nhất: tôi chốt Nghi vấn vì không đủ bằng chứng để khẳng định lỗi đơn vị.
