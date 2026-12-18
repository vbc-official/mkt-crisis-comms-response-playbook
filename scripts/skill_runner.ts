import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "165",
  "slug": "mkt-crisis-comms-response-playbook",
  "title": "Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận",
  "description": "Xây dựng quy trình ứng phó khủng hoảng truyền thông theo giờ vàng, phân loại cấp độ sự cố, soạn thảo thông cáo phản hồi dư luận (Holding Statement & Official Response) và kịch bản điều phối đa kênh nhằm bảo vệ uy tín thương hiệu.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Bản chất sự cố & Sự thật cốt lõi",
      "detail": "Chuyện gì đã xảy ra, lỗi thuộc về doanh nghiệp, đối tác, khách hàng hay tin đồn bịa đặt?"
    },
    {
      "field": "Mức độ lan truyền & Kênh bùng phát",
      "detail": "Đang ở một bài đăng cá nhân, hội nhóm lớn, TikTok triệu view hay đã lên báo chí?"
    },
    {
      "field": "Các bên liên quan bị ảnh hưởng",
      "detail": "Khách hàng trực tiếp, cộng đồng, cơ quan quản lý nhà nước hay đối tác."
    },
    {
      "field": "Biện pháp khắc phục thực tế",
      "detail": "Doanh nghiệp đã và sẽ làm gì cụ thể (thu hồi, hoàn tiền, kỷ luật, mời cơ quan kiểm định)?"
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Đánh giá Cấp độ khủng hoảng và Kích hoạt Ban ứng phó",
      "actions": [
        "Phân loại cấp độ: Cấp 1 (Khiếu nại nhỏ lẻ -> CSKH xử lý 1-1), Cấp 2 (Lan truyền trong nhóm/cộng đồng ngách -> Trưởng bộ phận + Pháp chế), Cấp 3 (Báo chí vào cuộc/Ảnh hưởng diện rộng -> CEO trực tiếp chỉ đạo).",
        "Thiết lập nguyên tắc 'Một đầu mối phát ngôn' (Single Spokesperson); yêu cầu toàn bộ nhân sự không tự ý tranh luận trên mạng xã hội."
      ]
    },
    {
      "stepTitle": "Phát hành Tuyên bố tạm thời (Holding Statement) trong Giờ vàng",
      "actions": [
        "Nếu sự việc lan nhanh cần xác minh thêm, phát hành Holding Statement ngắn trong 1-3 giờ đầu: Thể hiện sự lắng nghe -> Xác nhận đang kiểm tra khẩn trương -> Cam kết mốc thời gian trả lời chính thức.",
        "Tuyệt đối không im lặng quá 24 giờ khi dư luận đang sục sôi hoặc vội vàng đổ lỗi cho khách hàng."
      ]
    },
    {
      "stepTitle": "Xác minh sự thật và Soạn Thông cáo phản hồi chính thức",
      "actions": [
        "Nếu doanh nghiệp có lỗi: Thừa nhận thẳng thắn phần trách nhiệm, xin lỗi chân thành không vòng vo, công bố hành động khắc phục/bồi thường cụ thể và thời hạn hoàn thành.",
        "Nếu là tin đồn sai sự thật/bôi nhọ: Trình bày bằng chứng khách quan (hình ảnh, biên bản, kết quả kiểm định), giữ thái độ bình tĩnh tôn trọng và nêu rõ quyền nhờ pháp luật can thiệp nếu cần."
      ]
    },
    {
      "stepTitle": "Điều phối Phản hồi đa kênh và Quản trị bình luận",
      "actions": [
        "Đăng thông cáo chính thức trên kênh phát sinh sự cố và trang chủ/Fanpage chính thức; gửi văn bản tới báo chí nếu báo chí đã đưa tin.",
        "Thiết lập Q&A nội bộ cho đội trực Page/CSKH: ẩn/xóa có chọn lọc các bình luận chửi thề thô tục hoặc spam link lừa đảo, nhưng giữ lại và trả lời cầu thị các thắc mắc chính đáng."
      ]
    },
    {
      "stepTitle": "Hậu khủng hoảng: Thực hiện cam kết và Khôi phục niềm tin",
      "actions": [
        "Cập nhật công khai kết quả đã khắc phục đúng hẹn đã hứa để khép lại sự việc dứt điểm.",
        "Rà soát quy trình nội bộ gây ra lỗ hổng và lập báo cáo bài học kinh nghiệm."
      ]
    }
  ],
  "rules": [
    "Công thức Phản hồi Khủng hoảng 4A: Acknowledge (Ghi nhận & Thể hiện sự quan tâm) -> Apologize (Xin lỗi nếu có lỗi thực tế) -> Act (Công bố hành động khắc phục cụ thể) -> Assure (Cam kết giải pháp ngăn tái diễn).",
    "Quy tắc Giờ vàng (Golden Hour): Phản hồi ban đầu trong vòng 1-3 giờ đối với sự cố cấp 2-3 để không đánh mất quyền định hướng thông tin.",
    "Quy tắc Cấm 'Nếu có...': Trong lời xin lỗi, tránh viết 'Chúng tôi xin lỗi nếu điều này làm bạn phật lòng'; hãy xin lỗi trực tiếp về sự cố/trải nghiệm chưa tốt."
  ],
  "pitfalls": [
    "Xóa bài, chặn bình luận hàng loạt khiến cộng đồng tức giận và chụp màn hình lan truyền mạnh hơn (Hiệu ứng Streisand).",
    "Viết thông cáo dài dòng đổ lỗi cho 'nhân viên thời vụ', 'lỗi đánh máy' hoặc thách thức khách hàng.",
    "Phản hồi quá sớm khi chưa nắm chắc dữ kiện, dẫn đến lời nói trước đá lời nói sau."
  ],
  "checklist": [
    "Bảng phân loại Cấp độ khủng hoảng (1-2-3) và Ma trận thẩm quyền phát ngôn.",
    "Mẫu Holding Statement (Tuyên bố tạm thời) và Mẫu Thông cáo chính thức (cho 2 kịch bản: Có lỗi thực tế vs. Tin đồn sai sự thật).",
    "Bộ Q&A trả lời bình luận/tin nhắn báo chí và Quy tắc xử lý comment cho đội trực Page.",
    "Checklist hành động theo mốc thời gian (0-2h, 2-12h, 24-48h, Hậu khủng hoảng)."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
