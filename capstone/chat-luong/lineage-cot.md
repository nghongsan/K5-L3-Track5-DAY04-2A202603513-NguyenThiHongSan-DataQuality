# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · @nghongsan (làm cá nhân)

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.chuyen_id | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

**Thay đổi:** Hệ thống thanh toán ghi `thanh_toan.so_tien` theo nghìn đồng và đổi `don_vi` thành `nghin_VND` (đã xảy ra ở 15 dòng tuần 48, xem sự cố DQ-1 trong `ngay-04/nhat-ky-su-co.md`).
**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` → `doanh_thu_theo_kenh.doanh_thu_vnd` (AGGREGATION, qua SUM), là cột Giám đốc Kinh doanh đọc trên dashboard; `stg_thanh_toan.don_vi` không có cạnh nào tới bảng cuối vì bước 3 không dùng nó, nên đổi đơn vị lọt xuống mà không dấu vết.
**Báo cho:** Chủ tịch hội đồng dữ liệu (owner `thanh_toan.so_tien`), Giám đốc Kinh doanh (người đọc dashboard) và Kế toán (đối soát).
**Chặn, cảnh báo hay cách ly:** Chặn. Quy tắc DQ-R12 dừng bước 2 trước khi dữ liệu vào bước 3.
**Vì sao:** Doanh thu là số dùng để quyết định tiền bạc và chia ngân sách theo kênh. Lỗi đơn vị làm doanh thu thấp đi 1.000 lần mà kiểm kiểu dữ liệu vẫn xanh (số nguyên), nên chỉ chặn bằng quy tắc miền giá trị trên `don_vi`. Dashboard trễ một ngày rẻ hơn một con số sai được ra quyết định.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** `gia_tb_vnd` bị kéo xuống bởi giá quá nhỏ (ghi theo nghìn đồng) và lệch bởi giá âm; `so_chuyen_dat` bị đếm thừa khi mã chuyến trùng và bị tách khi tài xế có hai mã như `TX0023-B`; `ty_le_huy` có mẫu số sai vì cùng hai nguyên nhân đó. Cả ba làm điểm tài xế sai nên thưởng tuần và xếp chuyến ưu tiên sai.
**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 đọc thẳng bảng `chuyen_di` gốc, không đi qua bước 1. Nếu nhóm sửa hoặc lọc lỗi (chuẩn hóa `trang_thai`, loại chuyến trùng) ở bước 1 thì doanh thu dùng dữ liệu đã sửa, còn đặc trưng tài xế dùng dữ liệu chưa sửa. Mô hình học từ đặc trưng tính một cách và chấm điểm bằng đặc trưng tính cách khác: đó là train-serve skew. Ví dụ `trang_thai = 'hoan thanh'` bị bước 1 loại, nhưng ở bước 4 chuyến đó vẫn được đếm vào `so_chuyen_dat` mà không vào `gia_tb_vnd`.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R03 (trạng thái), DQ-R06 và DQ-R05 (mã tài xế), DQ-R07 (chuyến trùng), DQ-R02 và DQ-R14 (giá âm và giá quá nhỏ), vì bước 4 đọc trực tiếp các cột này.
