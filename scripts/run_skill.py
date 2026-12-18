#!/usr/bin/env python3
"""Python runner and input validator for mkt-crisis-comms-response-playbook."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
