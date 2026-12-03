# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · @nghongsan (làm cá nhân)

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng đặt xe (bảng `chuyen_di`) và hệ thống thanh toán (bảng `thanh_toan`)
**Bên sử dụng:** Data Engineering (pipeline bước 1 đến 3), Giám đốc Kinh doanh (dashboard doanh thu theo kênh), Kế toán (đối soát), nhóm Khoa học dữ liệu (mô hình chấm điểm tài xế)
**Owner hợp đồng (chức danh):** Chủ tịch hội đồng dữ liệu

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | số nguyên | VND (đồng, không phải nghìn đồng) | ≥ 0; chuyến hoàn thành phải có giá; giá 0 chỉ khi có mã khuyến mãi | DQ-R01, DQ-R02, DQ-R14 | completeness, conformity, accuracy |
| chuyen_di.trang_thai | văn bản | chữ thường, gạch dưới | `hoan_thanh` hoặc `huy` | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | văn bản | TX và 4 chữ số | khớp mẫu TX0000; trống chỉ khi chuyến hủy trước khi có tài xế | DQ-R05, DQ-R06 | completeness, uniqueness |
| chuyen_di.kenh | văn bản | chữ thường, gạch dưới | `ung_dung`, `doi_tac` hoặc `doanh_nghiep` | DQ-R11 | conformity |
| thanh_toan.so_tien | số nguyên | VND | bằng `gia_cuoc_vnd` của chuyến hoàn thành tương ứng; thuộc một chuyến có thật | DQ-R13, DQ-R15 | consistency, accuracy |
| thanh_toan.don_vi | văn bản | mã đơn vị tiền | chỉ `VND` | DQ-R12 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Chủ tịch hội đồng dữ liệu
**dbt contract có bắt được đổi đơn vị không:** Không. Model contract của dbt chỉ kiểm tên cột và kiểu dữ liệu lúc build. `so_tien` đổi từ 74000 (VND) sang 74 (nghìn đồng) vẫn là số nguyên nên contract xanh. Chỉ phần miền giá trị và quy tắc của hợp đồng này bắt được: DQ-R12 kiểm cột `don_vi`, DQ-R13 đối chiếu `so_tien` với `gia_cuoc_vnd`. Số ngày báo trước cho phép Kế toán và Data Engineering chuẩn bị trước khi đổi.
