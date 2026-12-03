# Nhật ký sự cố chất lượng dữ liệu · @nghongsan (làm cá nhân)


### DQ-1 · Thanh toán ghi theo nghìn đồng làm doanh thu giảm

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R12 · Đơn vị tiền là VND (trượt 15 dòng); DQ-R13 cũng bắt được các dòng lệch số tiền |
| Phát hiện lúc, bởi | Chạy `python3 -m labkit --chay-luat` và `profile.py` trên dữ liệu tuần 48 (trích 2026-11-30 06:00) · @nghongsan, bản nháp skill caseco-dq-incident |
| Mức độ | 1 · số sai nằm thẳng trong bảng doanh thu mà Giám đốc Kinh doanh đọc mỗi sáng |
| Owner | Chủ tịch hội đồng dữ liệu |
| SLA | 4 giờ (khoanh vùng) |
| Ảnh hưởng | Dashboard `doanh_thu_theo_kenh` của Giám đốc Kinh doanh; Kế toán đối soát; cả bên dùng `stg_thanh_toan` |
| Trạng thái | mới |

**Dữ kiện:** D1: 15 trong 322 dòng `thanh_toan` tuần 48 có `don_vi = 'nghin_VND'`; 307 dòng còn lại là `VND`. D2: 15 dòng này có `so_tien` từ hai đến ba chữ số (ví dụ 160, 46, 139), trong khi `gia_cuoc_vnd` của cùng chuyến là 160000, 46000, 139000. D3: Tổng `so_tien` của 15 dòng là 1.512; tổng `gia_cuoc_vnd` của các chuyến đó là 1.184.328 đồng. Doanh thu thiếu khoảng 1,18 triệu đồng. D4: Bước 2 (`02_stg_thanh_toan.sql`) chỉ lọc `trang_thai = 'thanh_cong'`, giữ nguyên `so_tien` và `don_vi`; bước 3 `SUM(so_tien)` cộng thẳng, không xét `don_vi`. D5: `so_tien` là số nguyên ở cả hai trường hợp nên kiểm kiểu dữ liệu không báo lỗi. D6: 15 dòng nằm rải từ 2026-11-23 15:38 đến 2026-11-28 22:54, không dồn vào một ngày. D7: cả 15 dòng thuộc chuyến kênh `doi_tac` với `doi_tac_id = HK02` (nối `thanh_toan.chuyen_id` với `chuyen_di`); không có dòng `nghin_VND` nào ở kênh `ung_dung` hay `doanh_nghiep` hay đối tác khác. D8: HK02 có đúng 15 thanh toán trong tuần, nên 100% thanh toán của HK02 mang `nghin_VND`, còn TT03 và KS01 (36 và 35 chuyến) không có dòng nào.

**5 lần vì sao**
1. Vì sao doanh thu tuần 48 của vài kênh thấp hơn tổng giá cước? Vì 15 thanh toán được cộng với giá trị nhỏ hơn 1.000 lần (D2, D3).
2. Vì sao các thanh toán đó có giá trị nhỏ? Vì chúng được ghi theo đơn vị nghìn đồng, `don_vi = 'nghin_VND'` (D1, D2).
3. Vì sao đơn vị nghìn đồng lọt tới bảng doanh thu mà không ai thấy? Vì bước 2 và bước 3 không kiểm hay quy đổi `don_vi`, còn kiểm kiểu dữ liệu vẫn xanh vì cả hai đều là số nguyên (D4, D5).
4. Vì sao lỗi chỉ xuất hiện ở một nguồn mà vẫn lọt? Vì lỗi mang tính hệ thống theo nguồn: mọi thanh toán của đối tác HK02 ghi theo nghìn đồng suốt cả tuần (D6, D7, D8), còn pipeline coi mọi nguồn như nhau và không có chốt kiểm đơn vị theo nguồn (D4); trước DQ-R12 không quy tắc nào kiểm `don_vi`.
5. Vì sao pipeline nhận nguồn HK02 mà không xác nhận đơn vị trước? Chưa đủ dữ kiện để kết luận: dữ kiện không cho biết nguồn HK02 được tiếp nhận thế nào, có đặc tả đơn vị bằng văn bản hay không, và HK02 luôn ghi theo nghìn đồng hay mới đổi trước 23/11 (D7, D8 chỉ cho thấy lỗi có ngay từ đầu tuần).

**Nguyên nhân gốc:** Giả thuyết, chưa xác nhận: quy trình tiếp nhận nguồn đối tác không có bước xác nhận đơn vị và không có cam kết bằng văn bản với HK02, nên đơn vị nghìn đồng của riêng nguồn này đi thẳng vào doanh thu. Dữ kiện hỗ trợ: lỗi chỉ ở HK02 và ở 100% dòng của HK02 (D7, D8), pipeline không kiểm `don_vi` (D4), kiểm kiểu dữ liệu không bắt được (D5). Chưa có dữ kiện cho phần "không có đặc tả" và thời điểm bắt đầu · **Nhánh xương cá:** quy trình

**Sửa ở nguồn:** Bên hệ thống thanh toán ghi `so_tien` theo VND cho mọi dòng, và báo trước khi đổi đơn vị; không sửa tay CSV · **Quy tắc mới:** DQ-R12 chặn pipeline khi `don_vi` khác VND, DQ-R13 đối chiếu `so_tien` với `gia_cuoc_vnd` · **Cần hỏi thêm:** Hỏi Trưởng khối Vận hành (phụ trách đối tác) và bên vận hành hệ thống thanh toán: HK02 gửi dữ liệu theo nghìn đồng từ khi nào, có đặc tả hay hợp đồng nào ghi đơn vị không, và ai duyệt khi nguồn HK02 được nối vào pipeline.
