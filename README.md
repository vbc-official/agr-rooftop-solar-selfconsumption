# Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-rooftop-solar-selfconsumption` | **Giấy phép:** MIT

Hướng dẫn đánh giá hiệu quả tài chính (CAPEX, LCOE, thời gian hoàn vốn, IRR) và rà soát đầy đủ thủ tục pháp lý lắp đặt hệ thống Điện mặt trời mái nhà tự sản xuất, tự tiêu thụ (tự dùng) cho nhà xưởng, trang trại, kho lạnh theo Nghị định 135/2024/NĐ-CP.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhà máy chế biến, kho lạnh bảo quản nông sản hoặc trang trại chăn nuôi có hóa đơn tiền điện ban ngày cao muốn lắp đặt điện mặt trời mái nhà tự dùng để giảm chi phí và giảm phát thải Scope 2.
- Cần phân tích bài toán tài chính (có hoặc không có hệ thống pin lưu trữ BESS) và thời gian hoàn vốn thực tế.
- Cần cập nhật thủ tục thông báo/đăng ký phát triển điện mặt trời mái nhà tự sản xuất, tự tiêu thụ theo Nghị định 135/2024/NĐ-CP (hiệu lực từ 22/10/2024).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-rooftop-solar-selfconsumption` để thực hiện: Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị định 135/2024/NĐ-CP của Chính phủ quy định cơ chế, chính sách khuyến khích phát triển điện mặt trời mái nhà tự sản xuất, tự tiêu thụ.
- Quy định về an toàn Phòng cháy chữa cháy (PCCC) đối với hệ thống điện mặt trời lắp đặt trên mái công trình và quy chuẩn kết cấu xây dựng chịu lực mái.
- Quy định về đấu nối lưới điện hạ áp/trung áp và thiết bị chống phát ngược (Zero Export) của Tập đoàn Điện lực Việt Nam (EVN).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Biểu đồ phụ tải & hóa đơn điện** | Sản lượng điện tiêu thụ hàng tháng (kWh) tách theo giờ cao điểm, bình thường, thấp điểm; giá điện sản xuất bình quân hiện tại. |
| **Hiện trạng mái nhà xưởng** | Diện tích mái khả dụng (m2), loại mái (tôn, bê tông), tuổi thọ kết cấu khung kèo thép và hướng/độ dốc mái. |
| **Công suất dự kiến & đấu nối** | Công suất kWp dự kiến lắp đặt, có đấu nối với lưới điện quốc gia hay độc lập (Off-grid), có lắp pin lưu trữ (BESS) hay không. |
| **Báo giá đầu tư (CAPEX)** | Đơn giá trọn gói (VNĐ/Wp) từ nhà thầu EPC, chi phí gia cố mái (nếu có) và chi phí bảo trì O&M hàng năm. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Biểu đồ phụ tải & hóa đơn điện": "<Sản lượng điện tiêu thụ hàng tháng (kWh) tách th>",
  "Hiện trạng mái nhà xưởng": "<Diện tích mái khả dụng (m2), loại mái (tôn, bê t>",
  "Công suất dự kiến & đấu nối": "<Công suất kWp dự kiến lắp đặt, có đấu nối với lư>",
  "Báo giá đầu tư (CAPEX)": "<Đơn giá trọn gói (VNĐ/Wp) từ nhà thầu EPC, chi p>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân tích phụ tải ban ngày và xác định công suất tối ưu
  - Đối chiếu nhu cầu sử dụng điện vào khung giờ có nắng (7h00 - 17h00) của kho lạnh, máy nén, dây chuyền sản xuất để chọn công suất kWp sao cho tỷ lệ tự dùng đạt cao nhất (lý tưởng >= 85-95%).
  - Tránh lắp quá công suất phụ tải ban ngày nếu không có pin lưu trữ (BESS) hoặc không có nhu cầu bán sản lượng dư.

### Bước 2: Kiểm tra điều kiện pháp lý theo Nghị định 135/2024/NĐ-CP
  - Xác định quy mô thủ tục: Nếu không đấu nối lưới điện quốc gia thì được miễn giấy phép hoạt động điện lực và chỉ cần thông báo theo quy định; nếu có đấu nối lưới điện quốc gia phải thực hiện thông báo (với công suất < 1.000 kW) hoặc đăng ký cấp Giấy chứng nhận đăng ký phát triển (với công suất >= 1.000 kW hoặc có bán điện dư).
  - Lưu ý quy định về tỷ lệ bán điện dư tối đa (không quá 20% công suất lắp đặt thực tế nếu thuộc đối tượng được bán lên lưới theo NĐ 135/2024).

### Bước 3: Thẩm định an toàn kết cấu mái và Phòng cháy chữa cháy (PCCC)
  - Thuê đơn vị kiểm định kết cấu đánh giá khả năng chịu tải bổ sung của mái tôn/khung kèo (thường tăng thêm khoảng 12-15 kg/m2).
  - Thực hiện thiết kế và thẩm duyệt/nghiệm thu bổ sung PCCC theo quy định nếu nhà xưởng thuộc diện quản lý PCCC (lắp đặt công tắc ngắt khẩn cấp Rapid Shutdown, lối đi bảo trì, tiếp địa chống sét).

### Bước 4: Mô hình hóa tài chính (CAPEX, Tiết kiệm điện, Payback, IRR)
  - Tính sản lượng điện tạo ra năm đầu (kWp x số giờ nắng đỉnh hiệu dụng x hiệu suất hệ thống ~0.8) và suy giảm hiệu suất tấm pin hàng năm (~0.5%/năm).
  - Tính dòng tiền ròng sau khi trừ chi phí O&M (rửa pin, bảo trì inverter, bảo hiểm) để xác định Thời gian hoàn vốn (Payback Period) và Giá thành điện quy dẫn (LCOE).

### Bước 5: Lắp đặt thiết bị chống phát ngược (Zero Export) và nghiệm thu
  - Nếu chọn phương án tự dùng không bán điện dư, bắt buộc lắp bộ điều khiển Zero Export và phối hợp với Điện lực địa phương kiểm tra kỹ thuật trước khi đóng điện.
  - Ghi nhận sản lượng điện mặt trời tự dùng hàng tháng làm bằng chứng giảm phát thải Scope 2 trong Báo cáo kiểm kê KNK.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Ước tính sản lượng điện hàng năm: `E_năm (kWh) = Công suất (kWp) x Giờ nắng đỉnh/ngày x 365 x PR` (tại Việt Nam, giờ nắng đỉnh trung bình 3.8 - 4.8 giờ/ngày tùy vùng; hệ số hiệu suất PR thường đạt 0.78 - 0.82).
- Thời gian hoàn vốn đơn giản (Payback): `Số năm hoàn vốn = Tổng vốn đầu tư (CAPEX) / (Tiền điện tiết kiệm hàng năm - Chi phí O&M hàng năm)`. Với nhà xưởng sản xuất tự dùng 100%, thời gian hoàn vốn thường từ 3.5 - 5 năm.
- Quy định bán điện dư theo NĐ 135/2024/NĐ-CP: Hệ thống có đấu nối lưới nếu bán điện dư cho EVN thì sản lượng dư được thanh toán không quá 20% công suất lắp đặt thực tế theo giá điện năng thị trường bình quân năm trước.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Lắp đặt hệ thống khi chưa kiểm định chịu lực mái và chưa xin ý kiến/thẩm duyệt PCCC khiến nhà xưởng bị đình chỉ hoạt động hoặc từ chối bảo hiểm cháy nổ.
- [!] Tính hiệu quả tài chính dựa trên 100% sản lượng pin tạo ra mà quên trừ phần điện bị cắt giảm vào ngày Chủ nhật/ngày lễ khi nhà máy nghỉ sản xuất.
- [!] Tự ý đấu nối hòa lưới khi chưa thông báo với Điện lực và chưa lắp đặt thiết bị chống phát ngược (Zero Export) gây nhảy công tơ hai chiều hoặc phạt vi phạm hợp đồng mua bán điện.

### Checklist đầu ra bắt buộc
- [ ] Bảng tính phân tích tài chính 20 năm (CAPEX, Sản lượng, Tiền tiết kiệm, Payback, IRR, LCOE)
- [ ] Bảng tóm tắt thủ tục thông báo / đăng ký và điều kiện bán điện dư theo Nghị định 135/2024/NĐ-CP
- [ ] Checklist kiểm tra an toàn kết cấu mái, PCCC và thiết bị Zero Export
- [ ] Hướng dẫn hạch toán giảm phát thải Scope 2 từ điện mặt trời tự dùng

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-rooftop-solar-selfconsumption.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-rooftop-solar-selfconsumption` (Windows) hoặc `~/.gemini/config/plugins/agr-rooftop-solar-selfconsumption` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-rooftop-solar-selfconsumption/` vào `.agents/skills/agr-rooftop-solar-selfconsumption` hoặc `.claude/skills/agr-rooftop-solar-selfconsumption`.

### Cấu trúc tệp trong Repository
```text
agr-rooftop-solar-selfconsumption/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-rooftop-solar-selfconsumption/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
