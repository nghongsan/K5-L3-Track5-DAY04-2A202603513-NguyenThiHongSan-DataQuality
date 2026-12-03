-- Quy tắc chất lượng chạy được · CaseCo · Nhóm …
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
-- Chuyến hoàn thành (kể cả viết sai 'hoan thanh') mà thiếu giá cước.
SELECT COUNT(*) FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
-- Giá cước không bao giờ âm. Giá 0 không tính: chuyến miễn phí có mã khuyến mãi là hợp lệ.
SELECT COUNT(*) FROM chuyen_di WHERE gia_cuoc_vnd < 0;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
-- Trạng thái chỉ được là hoan_thanh hoặc huy. Giá trị khác làm chuyến biến mất khỏi bước 1 của pipeline.
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
-- Chuyến hoàn thành phải có thời điểm kết thúc; chuyến hủy không được có thanh toán thành công.
SELECT
  (SELECT COUNT(*) FROM chuyen_di
    WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh' AND ket_thuc_luc IS NULL)
  + (SELECT COUNT(*) FROM thanh_toan AS t JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
      WHERE c.trang_thai = 'huy' AND t.trang_thai = 'thanh_cong');

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
-- Chuyến hoàn thành phải có tài xế.
SELECT COUNT(*) FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Duy nhất | chuyen_di.tai_xe_id
-- Mã tài xế phải đúng mẫu TX + 4 số; hậu tố như -B nghĩa là một tài xế có hai mã.
SELECT COUNT(*) FROM chuyen_di
WHERE tai_xe_id IS NOT NULL AND NOT (tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]');

-- DQ-R07 | Duy nhất | chuyen_di.chuyen_id
-- Số dòng thừa: mỗi mã xuất hiện n lần thì có n-1 dòng thừa.
SELECT COALESCE(SUM(n - 1), 0) FROM (
  SELECT COUNT(*) AS n FROM chuyen_di GROUP BY chuyen_id HAVING COUNT(*) > 1);

-- DQ-R08 | Kịp thời | chuyen_di.ghi_nhan_luc
-- Chuyến vào kho trễ hơn 2 giờ sau khi kết thúc.
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL AND ghi_nhan_luc IS NOT NULL
  AND julianday(ghi_nhan_luc) - julianday(ket_thuc_luc) > 2.0 / 24;

-- DQ-R09 | Kịp thời | chuyen_di.ket_thuc_luc
-- Thời điểm kết thúc không được ở tương lai so với lúc trích dữ liệu.
SELECT COUNT(*) FROM chuyen_di WHERE ket_thuc_luc > :ngay_trich;

-- DQ-R10 | Nhất quán | chuyen_di.ket_thuc_luc
-- Chuyến không thể kết thúc trước khi được đặt.
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL AND dat_luc IS NOT NULL AND ket_thuc_luc < dat_luc;

-- DQ-R11 | Hợp lệ | chuyen_di.kenh
-- Kênh chỉ được là ung_dung, doi_tac hoặc doanh_nghiep; giá trị khác làm tách kênh trên dashboard.
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R12 | Hợp lệ | thanh_toan.don_vi
-- Đơn vị tiền chỉ được là VND; 'nghin_VND' làm doanh thu thấp đi 1.000 lần.
SELECT COUNT(*) FROM thanh_toan WHERE don_vi IS NULL OR don_vi <> 'VND';

-- DQ-R13 | Nhất quán | thanh_toan.so_tien
-- Đối chiếu hai bảng: số tiền thanh toán thành công (VND) phải bằng giá cước chuyến hoàn thành.
SELECT COUNT(*) FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong' AND t.don_vi = 'VND'
  AND REPLACE(LOWER(TRIM(c.trang_thai)), ' ', '_') = 'hoan_thanh'
  AND c.gia_cuoc_vnd IS NOT NULL AND c.gia_cuoc_vnd > 0
  AND t.so_tien <> c.gia_cuoc_vnd;

-- DQ-R14 | Chính xác | chuyen_di.gia_cuoc_vnd
-- Giá dương nhưng dưới 1.000 đồng: nghi ghi theo nghìn đồng. Giá 0 không tính (xem DQ-R02).
SELECT COUNT(*) FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  AND gia_cuoc_vnd > 0 AND gia_cuoc_vnd < 1000;

-- DQ-R15 | Nhất quán | thanh_toan.chuyen_id
-- Đối chiếu hai bảng: thanh toán trỏ tới chuyến không tồn tại.
SELECT COUNT(*) FROM thanh_toan AS t
WHERE NOT EXISTS (SELECT 1 FROM chuyen_di AS c WHERE c.chuyen_id = t.chuyen_id);
