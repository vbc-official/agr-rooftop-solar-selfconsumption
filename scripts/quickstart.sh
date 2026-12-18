#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="394"
SKILL_SLUG="agr-rooftop-solar-selfconsumption"
REPO_URL="https://github.com/vbc-official/agr-rooftop-solar-selfconsumption.git"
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
  printf '  - %s: %s\n' "Biểu đồ phụ tải & hóa đơn điện" "Sản lượng điện tiêu thụ hàng tháng (kWh) tách theo giờ cao điểm, bình thường, thấp điểm; giá điện sản xuất bình quân hiện tại."
  printf '  - %s: %s\n' "Hiện trạng mái nhà xưởng" "Diện tích mái khả dụng (m2), loại mái (tôn, bê tông), tuổi thọ kết cấu khung kèo thép và hướng/độ dốc mái."
  printf '  - %s: %s\n' "Công suất dự kiến & đấu nối" "Công suất kWp dự kiến lắp đặt, có đấu nối với lưới điện quốc gia hay độc lập (Off-grid), có lắp pin lưu trữ (BESS) hay không."
  printf '  - %s: %s\n' "Báo giá đầu tư (CAPEX)" "Đơn giá trọn gói (VNĐ/Wp) từ nhà thầu EPC, chi phí gia cố mái (nếu có) và chi phí bảo trì O&M hàng năm."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính phân tích tài chính 20 năm (CAPEX, Sản lượng, Tiền tiết kiệm, Payback, IRR, LCOE)"
  printf '%s\n' "2. [ ] Bảng tóm tắt thủ tục thông báo / đăng ký và điều kiện bán điện dư theo Nghị định 135/2024/NĐ-CP"
  printf '%s\n' "3. [ ] Checklist kiểm tra an toàn kết cấu mái, PCCC và thiết bị Zero Export"
  printf '%s\n' "4. [ ] Hướng dẫn hạch toán giảm phát thải Scope 2 từ điện mặt trời tự dùng"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Phân tích phụ tải ban ngày và xác định công suất tối ưu"
  printf '   - %s\n' "Đối chiếu nhu cầu sử dụng điện vào khung giờ có nắng (7h00 - 17h00) của kho lạnh, máy nén, dây chuyền sản xuất để chọn công suất kWp sao cho tỷ lệ tự dùng đạt cao nhất (lý tưởng >= 85-95%)."
  printf '   - %s\n' "Tránh lắp quá công suất phụ tải ban ngày nếu không có pin lưu trữ (BESS) hoặc không có nhu cầu bán sản lượng dư."
  printf '%s\n' "2. Kiểm tra điều kiện pháp lý theo Nghị định 135/2024/NĐ-CP"
  printf '   - %s\n' "Xác định quy mô thủ tục: Nếu không đấu nối lưới điện quốc gia thì được miễn giấy phép hoạt động điện lực và chỉ cần thông báo theo quy định; nếu có đấu nối lưới điện quốc gia phải thực hiện thông báo (với công suất < 1.000 kW) hoặc đăng ký cấp Giấy chứng nhận đăng ký phát triển (với công suất >= 1.000 kW hoặc có bán điện dư)."
  printf '   - %s\n' "Lưu ý quy định về tỷ lệ bán điện dư tối đa (không quá 20% công suất lắp đặt thực tế nếu thuộc đối tượng được bán lên lưới theo NĐ 135/2024)."
  printf '%s\n' "3. Thẩm định an toàn kết cấu mái và Phòng cháy chữa cháy (PCCC)"
  printf '   - %s\n' "Thuê đơn vị kiểm định kết cấu đánh giá khả năng chịu tải bổ sung của mái tôn/khung kèo (thường tăng thêm khoảng 12-15 kg/m2)."
  printf '   - %s\n' "Thực hiện thiết kế và thẩm duyệt/nghiệm thu bổ sung PCCC theo quy định nếu nhà xưởng thuộc diện quản lý PCCC (lắp đặt công tắc ngắt khẩn cấp Rapid Shutdown, lối đi bảo trì, tiếp địa chống sét)."
  printf '%s\n' "4. Mô hình hóa tài chính (CAPEX, Tiết kiệm điện, Payback, IRR)"
  printf '   - %s\n' "Tính sản lượng điện tạo ra năm đầu (kWp x số giờ nắng đỉnh hiệu dụng x hiệu suất hệ thống ~0.8) và suy giảm hiệu suất tấm pin hàng năm (~0.5%/năm)."
  printf '   - %s\n' "Tính dòng tiền ròng sau khi trừ chi phí O&M (rửa pin, bảo trì inverter, bảo hiểm) để xác định Thời gian hoàn vốn (Payback Period) và Giá thành điện quy dẫn (LCOE)."
  printf '%s\n' "5. Lắp đặt thiết bị chống phát ngược (Zero Export) và nghiệm thu"
  printf '   - %s\n' "Nếu chọn phương án tự dùng không bán điện dư, bắt buộc lắp bộ điều khiển Zero Export và phối hợp với Điện lực địa phương kiểm tra kỹ thuật trước khi đóng điện."
  printf '   - %s\n' "Ghi nhận sản lượng điện mặt trời tự dùng hàng tháng làm bằng chứng giảm phát thải Scope 2 trong Báo cáo kiểm kê KNK."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Ước tính sản lượng điện hàng năm: `E_năm (kWh) = Công suất (kWp) x Giờ nắng đỉnh/ngày x 365 x PR` (tại Việt Nam, giờ nắng đỉnh trung bình 3.8 - 4.8 giờ/ngày tùy vùng; hệ số hiệu suất PR thường đạt 0.78 - 0.82)."
  printf '  * %s\n' "Thời gian hoàn vốn đơn giản (Payback): `Số năm hoàn vốn = Tổng vốn đầu tư (CAPEX) / (Tiền điện tiết kiệm hàng năm - Chi phí O&M hàng năm)`. Với nhà xưởng sản xuất tự dùng 100%, thời gian hoàn vốn thường từ 3.5 - 5 năm."
  printf '  * %s\n' "Quy định bán điện dư theo NĐ 135/2024/NĐ-CP: Hệ thống có đấu nối lưới nếu bán điện dư cho EVN thì sản lượng dư được thanh toán không quá 20% công suất lắp đặt thực tế theo giá điện năng thị trường bình quân năm trước."
    ;;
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
