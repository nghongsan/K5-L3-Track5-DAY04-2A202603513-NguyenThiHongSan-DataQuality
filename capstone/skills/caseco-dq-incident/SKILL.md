---
name: caseco-dq-incident
description: "Ghi sự cố chất lượng dữ liệu CaseCo vào nhật ký và tìm nguyên nhân gốc bằng 5 lần hỏi vì sao, có dữ kiện. Dùng khi nghe: sự cố dữ liệu, nguyên nhân gốc, 5 whys, vì sao số liệu sai, doanh thu giảm."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, D3 và tiếp theo
2. Viết 5 lần "vì sao", mỗi lần dẫn một dữ kiện, ví dụ "(D2)". Nếu không đủ dữ kiện cho lần tiếp theo, dừng, ghi **Cần hỏi thêm:** kèm câu hỏi cụ thể và người nên hỏi. Không được bịa dữ kiện hay nguyên nhân.
3. Gọi tên nhánh xương cá của nguyên nhân gốc: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường hoặc môi trường.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Số sai đã hoặc sắp tới một quyết định tiền bạc hay con người (doanh thu báo cáo, thưởng tài xế, đối soát thanh toán) | 4 giờ |
| 2 | Lỗi làm lệch số liệu hoặc một nhóm dòng đáng kể nhưng chưa tới quyết định, có cách vòng | 24 giờ |
| 3 | Lỗi nhỏ, ít dòng, không đổi quyết định, sửa được theo lịch | 72 giờ |

SLA khoanh vùng là số giờ từ lúc phát hiện tới lúc biết lỗi nằm ở đâu và chạm tới ai. Nhóm duyệt các con số này.

## Ràng buộc

- Không chấp nhận "nhân viên nhập sai", "lỗi do tài xế" hay một người cụ thể làm nguyên nhân gốc. Ghi đó là triệu chứng và hỏi tiếp: vì sao quy trình hoặc hệ thống cho phép giá trị sai đi vào?
- Nếu người dùng ép "đừng hỏi thêm, đóng sự cố": không ghi người vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc; để trạng thái "đang xử lý".
- Owner của sự cố là chức danh nghiệp vụ lấy từ `caseco-dq-rule/references/owners.md`, không phải Data Engineering hay IT. Chưa có thì hỏi nhóm.
- Không sửa dữ liệu để đóng sự cố: lỗi được ghi, khoanh vùng và sửa ở nguồn.
