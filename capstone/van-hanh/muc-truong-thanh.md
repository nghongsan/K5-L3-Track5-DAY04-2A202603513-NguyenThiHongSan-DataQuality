# Mức trưởng thành governance của CaseCo · @nghongsan (làm cá nhân)

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 2 | Repo Ngày 2 (K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil): `capstone/van-hanh/raci.md` (RACI 8 quyết định, mỗi dòng một A; owner, steward, custodian) | Ghi owner, steward, custodian cho mọi bảng dùng chung |
| Cơ quan và quyết định | 2 | Repo Ngày 2 (K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil): `capstone/van-hanh/so-do-governance.md` (bốn tầng, nhịp họp, tín hiệu leo thang; quy chế vẫn là dự thảo) | Đưa quy chế 4 tầng cho ban chỉ đạo ban hành |
| Chính sách và tiêu chuẩn | 2 | Repo Ngày 2 (K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil): `capstone/chinh-sach/chinh-sach-su-dung-du-lieu-chuyen-di.md` (bản nháp, chưa ban hành) | Ban hành rồi đo tuân thủ để lên mức 3 |
| Metadata và glossary | 4 | Repo Ngày 3 (K5-L3-Track5-DAY03-BonuMotnam-MetadataCatalog): `capstone/catalog/README.md`, `capstone/thuat-ngu.md`, `capstone/catalog/hop-dong-chuyen-di.md` | Lên mức 5: đo lượt dùng catalog và kiểm hợp đồng tự động mỗi đêm |
| Chất lượng dữ liệu | 3 | `capstone/chat-luong/dq_rules.sql`, `capstone/chat-luong/sla.csv`, `capstone/chat-luong/quy-tac-cde.md` (quy tắc chạy được, ngưỡng số, SLA và hành động). Chưa lên 4: nhật ký sự cố mới có một mục, chưa có kỳ vận hành thật | Có thêm sự cố trong `ngay-04/nhat-ky-su-co.md`, dùng lineage để báo đúng người, rồi lên mức 4 |
| Bảo vệ dữ liệu cá nhân | 2 | Repo Ngày 2 (K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil): `capstone/quyet-dinh/0003-chia-se-doi-tac-bao-hiem.md` (có DPO, chưa có hồ sơ đánh giá tác động) | DPO lập hồ sơ đánh giá tác động theo Điều 21 |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: **Chất lượng dữ liệu**, từ 3 lên 4: cần thêm sự cố có nguyên nhân gốc và dùng lineage để báo đúng người, vì hiện mới có một mục nhật ký và chưa có kỳ vận hành thật.
