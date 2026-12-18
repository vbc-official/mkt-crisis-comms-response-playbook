# Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-crisis-comms-response-playbook` | **Giấy phép:** MIT

Xây dựng quy trình ứng phó khủng hoảng truyền thông theo giờ vàng, phân loại cấp độ sự cố, soạn thảo thông cáo phản hồi dư luận (Holding Statement & Official Response) và kịch bản điều phối đa kênh nhằm bảo vệ uy tín thương hiệu.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Thương hiệu gặp sự cố chất lượng sản phẩm, phốt dịch vụ CSKH, bài bóc phốt lan truyền trên mạng xã hội hoặc tin đồn thất thiệt.
- Xuất hiện thông tin báo chí bất lợi, sự cố an toàn lao động, rò rỉ dữ liệu hoặc phát ngôn gây tranh cãi của nhân sự/KOL.
- Doanh nghiệp muốn diễn tập và xây dựng sẵn Bộ kịch bản ứng phó khủng hoảng (Crisis Playbook) trước khi sự cố xảy ra.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-crisis-comms-response-playbook` để thực hiện: Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật An ninh mạng 2018 và Nghị định 15/2020/NĐ-CP (sửa đổi bởi NĐ 14/2022/NĐ-CP) về xử lý thông tin sai sự thật, vu khống trên mạng xã hội.
- Luật Bảo vệ quyền lợi người tiêu dùng 2023 về trách nhiệm thu hồi, bồi thường và công khai thông tin khi sản phẩm có khuyết tật.
- Nguyên tắc xử lý khủng hoảng truyền thông chuẩn quốc tế (3C: Concern - Clarity - Control; 5 bước: Acknowledge - Investigate - Action - Communicate - Review).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bản chất sự cố & Sự thật cốt lõi** | Chuyện gì đã xảy ra, lỗi thuộc về doanh nghiệp, đối tác, khách hàng hay tin đồn bịa đặt? |
| **Mức độ lan truyền & Kênh bùng phát** | Đang ở một bài đăng cá nhân, hội nhóm lớn, TikTok triệu view hay đã lên báo chí? |
| **Các bên liên quan bị ảnh hưởng** | Khách hàng trực tiếp, cộng đồng, cơ quan quản lý nhà nước hay đối tác. |
| **Biện pháp khắc phục thực tế** | Doanh nghiệp đã và sẽ làm gì cụ thể (thu hồi, hoàn tiền, kỷ luật, mời cơ quan kiểm định)? |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bản chất sự cố & Sự thật cốt lõi": "<Chuyện gì đã xảy ra, lỗi thuộc về doanh nghiệp, >",
  "Mức độ lan truyền & Kênh bùng phát": "<Đang ở một bài đăng cá nhân, hội nhóm lớn, TikTo>",
  "Các bên liên quan bị ảnh hưởng": "<Khách hàng trực tiếp, cộng đồng, cơ quan quản lý>",
  "Biện pháp khắc phục thực tế": "<Doanh nghiệp đã và sẽ làm gì cụ thể (thu hồi, ho>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Đánh giá Cấp độ khủng hoảng và Kích hoạt Ban ứng phó
  - Phân loại cấp độ: Cấp 1 (Khiếu nại nhỏ lẻ -> CSKH xử lý 1-1), Cấp 2 (Lan truyền trong nhóm/cộng đồng ngách -> Trưởng bộ phận + Pháp chế), Cấp 3 (Báo chí vào cuộc/Ảnh hưởng diện rộng -> CEO trực tiếp chỉ đạo).
  - Thiết lập nguyên tắc 'Một đầu mối phát ngôn' (Single Spokesperson); yêu cầu toàn bộ nhân sự không tự ý tranh luận trên mạng xã hội.

### Bước 2: Phát hành Tuyên bố tạm thời (Holding Statement) trong Giờ vàng
  - Nếu sự việc lan nhanh cần xác minh thêm, phát hành Holding Statement ngắn trong 1-3 giờ đầu: Thể hiện sự lắng nghe -> Xác nhận đang kiểm tra khẩn trương -> Cam kết mốc thời gian trả lời chính thức.
  - Tuyệt đối không im lặng quá 24 giờ khi dư luận đang sục sôi hoặc vội vàng đổ lỗi cho khách hàng.

### Bước 3: Xác minh sự thật và Soạn Thông cáo phản hồi chính thức
  - Nếu doanh nghiệp có lỗi: Thừa nhận thẳng thắn phần trách nhiệm, xin lỗi chân thành không vòng vo, công bố hành động khắc phục/bồi thường cụ thể và thời hạn hoàn thành.
  - Nếu là tin đồn sai sự thật/bôi nhọ: Trình bày bằng chứng khách quan (hình ảnh, biên bản, kết quả kiểm định), giữ thái độ bình tĩnh tôn trọng và nêu rõ quyền nhờ pháp luật can thiệp nếu cần.

### Bước 4: Điều phối Phản hồi đa kênh và Quản trị bình luận
  - Đăng thông cáo chính thức trên kênh phát sinh sự cố và trang chủ/Fanpage chính thức; gửi văn bản tới báo chí nếu báo chí đã đưa tin.
  - Thiết lập Q&A nội bộ cho đội trực Page/CSKH: ẩn/xóa có chọn lọc các bình luận chửi thề thô tục hoặc spam link lừa đảo, nhưng giữ lại và trả lời cầu thị các thắc mắc chính đáng.

### Bước 5: Hậu khủng hoảng: Thực hiện cam kết và Khôi phục niềm tin
  - Cập nhật công khai kết quả đã khắc phục đúng hẹn đã hứa để khép lại sự việc dứt điểm.
  - Rà soát quy trình nội bộ gây ra lỗ hổng và lập báo cáo bài học kinh nghiệm.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Công thức Phản hồi Khủng hoảng 4A: Acknowledge (Ghi nhận & Thể hiện sự quan tâm) -> Apologize (Xin lỗi nếu có lỗi thực tế) -> Act (Công bố hành động khắc phục cụ thể) -> Assure (Cam kết giải pháp ngăn tái diễn).
- Quy tắc Giờ vàng (Golden Hour): Phản hồi ban đầu trong vòng 1-3 giờ đối với sự cố cấp 2-3 để không đánh mất quyền định hướng thông tin.
- Quy tắc Cấm 'Nếu có...': Trong lời xin lỗi, tránh viết 'Chúng tôi xin lỗi nếu điều này làm bạn phật lòng'; hãy xin lỗi trực tiếp về sự cố/trải nghiệm chưa tốt.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Xóa bài, chặn bình luận hàng loạt khiến cộng đồng tức giận và chụp màn hình lan truyền mạnh hơn (Hiệu ứng Streisand).
- [!] Viết thông cáo dài dòng đổ lỗi cho 'nhân viên thời vụ', 'lỗi đánh máy' hoặc thách thức khách hàng.
- [!] Phản hồi quá sớm khi chưa nắm chắc dữ kiện, dẫn đến lời nói trước đá lời nói sau.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân loại Cấp độ khủng hoảng (1-2-3) và Ma trận thẩm quyền phát ngôn.
- [ ] Mẫu Holding Statement (Tuyên bố tạm thời) và Mẫu Thông cáo chính thức (cho 2 kịch bản: Có lỗi thực tế vs. Tin đồn sai sự thật).
- [ ] Bộ Q&A trả lời bình luận/tin nhắn báo chí và Quy tắc xử lý comment cho đội trực Page.
- [ ] Checklist hành động theo mốc thời gian (0-2h, 2-12h, 24-48h, Hậu khủng hoảng).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-crisis-comms-response-playbook.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-crisis-comms-response-playbook` (Windows) hoặc `~/.gemini/config/plugins/mkt-crisis-comms-response-playbook` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-crisis-comms-response-playbook/` vào `.agents/skills/mkt-crisis-comms-response-playbook` hoặc `.claude/skills/mkt-crisis-comms-response-playbook`.

### Cấu trúc tệp trong Repository
```text
mkt-crisis-comms-response-playbook/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-crisis-comms-response-playbook/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
