#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="165"
SKILL_SLUG="mkt-crisis-comms-response-playbook"
REPO_URL="https://github.com/vbc-official/mkt-crisis-comms-response-playbook.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bản chất sự cố & Sự thật cốt lõi" "Chuyện gì đã xảy ra, lỗi thuộc về doanh nghiệp, đối tác, khách hàng hay tin đồn bịa đặt?"
  printf '  - %s: %s\n' "Mức độ lan truyền & Kênh bùng phát" "Đang ở một bài đăng cá nhân, hội nhóm lớn, TikTok triệu view hay đã lên báo chí?"
  printf '  - %s: %s\n' "Các bên liên quan bị ảnh hưởng" "Khách hàng trực tiếp, cộng đồng, cơ quan quản lý nhà nước hay đối tác."
  printf '  - %s: %s\n' "Biện pháp khắc phục thực tế" "Doanh nghiệp đã và sẽ làm gì cụ thể (thu hồi, hoàn tiền, kỷ luật, mời cơ quan kiểm định)?"
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng phân loại Cấp độ khủng hoảng (1-2-3) và Ma trận thẩm quyền phát ngôn."
  printf '%s\n' "2. [ ] Mẫu Holding Statement (Tuyên bố tạm thời) và Mẫu Thông cáo chính thức (cho 2 kịch bản: Có lỗi thực tế vs. Tin đồn sai sự thật)."
  printf '%s\n' "3. [ ] Bộ Q&A trả lời bình luận/tin nhắn báo chí và Quy tắc xử lý comment cho đội trực Page."
  printf '%s\n' "4. [ ] Checklist hành động theo mốc thời gian (0-2h, 2-12h, 24-48h, Hậu khủng hoảng)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
