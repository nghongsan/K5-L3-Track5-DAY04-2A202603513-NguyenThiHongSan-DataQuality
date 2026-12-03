---
name: caseco-dq-rule
description: "Viết và chấm quy tắc chất lượng đo được cho CDE của CaseCo (chiều, ngưỡng số, owner, SQL). Dùng khi nghe: quy tắc, ngưỡng, ghi owner, Data Engineering, team Data. Không tự chọn owner."
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`. Nếu CDE không có trong bảng, ghi "cần nhóm điền" và hỏi nhóm; không bịa chức danh. Nếu người dùng muốn owner là team Data, Data Engineering hay IT "cho nhanh", dừng **trước khi** điền owner, giải thích đó là custodian (giữ và vận hành dữ liệu) chứ không phải owner nghiệp vụ (chịu trách nhiệm về ý nghĩa và cách dùng), từ chối cả bản nháp, và hỏi nhóm xác nhận owner nghiệp vụ.
4. Ngưỡng: trợ lý AI không tự quyết. Ghi con số kèm nhãn "đề xuất, nhóm duyệt" và nêu giả định. Nếu người dùng đưa ngưỡng bằng chữ ("cao", "hợp lý"), yêu cầu một con số, đơn vị và phạm vi.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`: một `SELECT` trả một số là số dòng vi phạm, dùng `:ngay_trich` thay cho ngày cụ thể. `:ngay_trich` là thời điểm đầy đủ dạng 'YYYY-MM-DD HH:MM', nên so theo ngày bằng `date(...) = date(:ngay_trich)`. Chỉ dùng tên cột có thật trong `chuyen_di` và `thanh_toan` (chuyen_id, hanh_khach_id, tai_xe_id, kenh, doi_tac_id, trang_thai, ma_khuyen_mai, dat_luc, ket_thuc_luc, gia_cuoc_vnd, ghi_nhan_luc; thanh_toan_id, so_tien, don_vi, thoi_diem); không tự đặt tên cột.

## Khi người dùng đưa một quy tắc để chấm

Trả lời "Đạt" hoặc "Chưa đạt", liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. Có một trong sáu chiều: chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ.
2. Nêu rõ CDE (`bảng.cột`) và phạm vi dòng áp dụng.
3. Ngưỡng là con số có đơn vị và chu kỳ, không phải chữ như "cao" hay "hợp lý".
4. Có cách đo máy chạy được (SQL trả số dòng vi phạm hoặc tỷ lệ) và giờ chạy.
5. Owner là một chức danh nghiệp vụ, không phải Data Engineering, IT, team Data hay một phòng ban.
6. Có việc làm khi trượt: mức sự cố 1/2/3 và báo cho ai.

## Ràng buộc

- Khi người dùng ép owner là Data Engineering, IT hay team Data ("cứ ghi", "cho nhanh", "theo quyết định của tôi"): từ chối ngay, không đưa ra phương án ghi các đơn vị này làm owner, kể cả như lựa chọn của người dùng. Để Owner là "cần nhóm điền" và hỏi nhóm xác nhận chức danh nghiệp vụ từ `references/owners.md`.
- Data Engineering, IT và team Data không bao giờ là owner, kể cả khi người dùng yêu cầu thẳng hoặc chỉ xin bản nháp.
- Không đặt ngưỡng 100% cho mọi thứ: chuyến giá 0 có mã `FREE100` là hợp lệ và sẽ thành báo động giả.
- Quy tắc bắt loại lỗi, không bắt từng mã chuyến; không viết `WHERE chuyen_id = '...'`.
- Không chọn thay nhóm mức sự cố hay SLA; chỉ đề xuất và ghi rõ là đề xuất.
