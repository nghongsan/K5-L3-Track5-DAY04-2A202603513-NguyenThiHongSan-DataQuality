# Nhật ký sự cố chất lượng dữ liệu · @nghongsan (làm cá nhân)

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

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

**Dữ kiện:** D1: 15 trong 322 dòng `thanh_toan` tuần 48 có `don_vi = 'nghin_VND'`; 307 dòng còn lại là `VND`. D2: 15 dòng này có `so_tien` từ hai đến ba chữ số (ví dụ 160, 46, 139), trong khi `gia_cuoc_vnd` của cùng chuyến là 160000, 46000, 139000. D3: Tổng `so_tien` của 15 dòng là 1.512; tổng `gia_cuoc_vnd` của các chuyến đó là 1.184.328 đồng. Doanh thu thiếu khoảng 1,18 triệu đồng. D4: Bước 2 (`02_stg_thanh_toan.sql`) chỉ lọc `trang_thai = 'thanh_cong'`, giữ nguyên `so_tien` và `don_vi`; bước 3 `SUM(so_tien)` cộng thẳng, không xét `don_vi`. D5: `so_tien` là số nguyên ở cả hai trường hợp nên kiểm kiểu dữ liệu không báo lỗi. D6: 15 dòng nằm rải từ 2026-11-23 15:38 đến 2026-11-28 22:54, không dồn vào một ngày.

**5 lần vì sao**
1. Vì sao doanh thu tuần 48 của vài kênh thấp hơn tổng giá cước? Vì 15 thanh toán được cộng với giá trị nhỏ hơn 1.000 lần (D2, D3).
2. Vì sao các thanh toán đó có giá trị nhỏ? Vì chúng được ghi theo đơn vị nghìn đồng, `don_vi = 'nghin_VND'` (D1, D2).
3. Vì sao đơn vị nghìn đồng lọt tới bảng doanh thu mà không ai thấy? Vì bước 2 và bước 3 không kiểm hay quy đổi `don_vi`, còn kiểm kiểu dữ liệu vẫn xanh vì cả hai đều là số nguyên (D4, D5).
4. Vì sao không có chốt kiểm đơn vị trước khi dữ liệu vào bước 3? Vì pipeline chưa có quy tắc chất lượng trên `don_vi`, và chưa có hợp đồng bắt buộc bên thanh toán chỉ ghi VND (D4); trước DQ-R12 không quy tắc nào kiểm cột này.
5. Vì sao chưa có hợp đồng hay quy tắc đó? Chưa đủ dữ kiện để kết luận: dữ kiện hiện có không cho biết hệ thống thanh toán đổi cách ghi khi nào, vì sao, và ai biết trước (D6 chỉ cho thấy lỗi kéo dài nhiều ngày).

**Nguyên nhân gốc:** Chưa xác định chắc. Giả thuyết có dữ kiện hỗ trợ một phần: không có chốt kiểm đơn vị giữa hệ thống thanh toán và pipeline, và không có cam kết bằng văn bản về đơn vị với bên cung cấp (D4, D5) · **Nhánh xương cá:** quy trình

**Sửa ở nguồn:** Bên hệ thống thanh toán ghi `so_tien` theo VND cho mọi dòng, và báo trước khi đổi đơn vị; không sửa tay CSV · **Quy tắc mới:** DQ-R12 chặn pipeline khi `don_vi` khác VND, DQ-R13 đối chiếu `so_tien` với `gia_cuoc_vnd` · **Cần hỏi thêm:** Hỏi Chủ tịch hội đồng dữ liệu và bên vận hành hệ thống thanh toán: đơn vị `nghin_VND` xuất hiện từ khi nào, do thay đổi cấu hình hay một kênh thanh toán cụ thể, và có thông báo nào trước đó không.
