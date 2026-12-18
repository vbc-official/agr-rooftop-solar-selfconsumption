#!/usr/bin/env python3
"""Python runner and input validator for agr-rooftop-solar-selfconsumption."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "394",
  "slug": "agr-rooftop-solar-selfconsumption",
  "title": "Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng",
  "description": "Hướng dẫn đánh giá hiệu quả tài chính (CAPEX, LCOE, thời gian hoàn vốn, IRR) và rà soát đầy đủ thủ tục pháp lý lắp đặt hệ thống Điện mặt trời mái nhà tự sản xuất, tự tiêu thụ (tự dùng) cho nhà xưởng, trang trại, kho lạnh theo Nghị định 135/2024/NĐ-CP.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Biểu đồ phụ tải & hóa đơn điện",
      "detail": "Sản lượng điện tiêu thụ hàng tháng (kWh) tách theo giờ cao điểm, bình thường, thấp điểm; giá điện sản xuất bình quân hiện tại."
    },
    {
      "field": "Hiện trạng mái nhà xưởng",
      "detail": "Diện tích mái khả dụng (m2), loại mái (tôn, bê tông), tuổi thọ kết cấu khung kèo thép và hướng/độ dốc mái."
    },
    {
      "field": "Công suất dự kiến & đấu nối",
      "detail": "Công suất kWp dự kiến lắp đặt, có đấu nối với lưới điện quốc gia hay độc lập (Off-grid), có lắp pin lưu trữ (BESS) hay không."
    },
    {
      "field": "Báo giá đầu tư (CAPEX)",
      "detail": "Đơn giá trọn gói (VNĐ/Wp) từ nhà thầu EPC, chi phí gia cố mái (nếu có) và chi phí bảo trì O&M hàng năm."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân tích phụ tải ban ngày và xác định công suất tối ưu",
      "actions": [
        "Đối chiếu nhu cầu sử dụng điện vào khung giờ có nắng (7h00 - 17h00) của kho lạnh, máy nén, dây chuyền sản xuất để chọn công suất kWp sao cho tỷ lệ tự dùng đạt cao nhất (lý tưởng >= 85-95%).",
        "Tránh lắp quá công suất phụ tải ban ngày nếu không có pin lưu trữ (BESS) hoặc không có nhu cầu bán sản lượng dư."
      ]
    },
    {
      "stepTitle": "Kiểm tra điều kiện pháp lý theo Nghị định 135/2024/NĐ-CP",
      "actions": [
        "Xác định quy mô thủ tục: Nếu không đấu nối lưới điện quốc gia thì được miễn giấy phép hoạt động điện lực và chỉ cần thông báo theo quy định; nếu có đấu nối lưới điện quốc gia phải thực hiện thông báo (với công suất < 1.000 kW) hoặc đăng ký cấp Giấy chứng nhận đăng ký phát triển (với công suất >= 1.000 kW hoặc có bán điện dư).",
        "Lưu ý quy định về tỷ lệ bán điện dư tối đa (không quá 20% công suất lắp đặt thực tế nếu thuộc đối tượng được bán lên lưới theo NĐ 135/2024)."
      ]
    },
    {
      "stepTitle": "Thẩm định an toàn kết cấu mái và Phòng cháy chữa cháy (PCCC)",
      "actions": [
        "Thuê đơn vị kiểm định kết cấu đánh giá khả năng chịu tải bổ sung của mái tôn/khung kèo (thường tăng thêm khoảng 12-15 kg/m2).",
        "Thực hiện thiết kế và thẩm duyệt/nghiệm thu bổ sung PCCC theo quy định nếu nhà xưởng thuộc diện quản lý PCCC (lắp đặt công tắc ngắt khẩn cấp Rapid Shutdown, lối đi bảo trì, tiếp địa chống sét)."
      ]
    },
    {
      "stepTitle": "Mô hình hóa tài chính (CAPEX, Tiết kiệm điện, Payback, IRR)",
      "actions": [
        "Tính sản lượng điện tạo ra năm đầu (kWp x số giờ nắng đỉnh hiệu dụng x hiệu suất hệ thống ~0.8) và suy giảm hiệu suất tấm pin hàng năm (~0.5%/năm).",
        "Tính dòng tiền ròng sau khi trừ chi phí O&M (rửa pin, bảo trì inverter, bảo hiểm) để xác định Thời gian hoàn vốn (Payback Period) và Giá thành điện quy dẫn (LCOE)."
      ]
    },
    {
      "stepTitle": "Lắp đặt thiết bị chống phát ngược (Zero Export) và nghiệm thu",
      "actions": [
        "Nếu chọn phương án tự dùng không bán điện dư, bắt buộc lắp bộ điều khiển Zero Export và phối hợp với Điện lực địa phương kiểm tra kỹ thuật trước khi đóng điện.",
        "Ghi nhận sản lượng điện mặt trời tự dùng hàng tháng làm bằng chứng giảm phát thải Scope 2 trong Báo cáo kiểm kê KNK."
      ]
    }
  ],
  "rules": [
    "Ước tính sản lượng điện hàng năm: `E_năm (kWh) = Công suất (kWp) x Giờ nắng đỉnh/ngày x 365 x PR` (tại Việt Nam, giờ nắng đỉnh trung bình 3.8 - 4.8 giờ/ngày tùy vùng; hệ số hiệu suất PR thường đạt 0.78 - 0.82).",
    "Thời gian hoàn vốn đơn giản (Payback): `Số năm hoàn vốn = Tổng vốn đầu tư (CAPEX) / (Tiền điện tiết kiệm hàng năm - Chi phí O&M hàng năm)`. Với nhà xưởng sản xuất tự dùng 100%, thời gian hoàn vốn thường từ 3.5 - 5 năm.",
    "Quy định bán điện dư theo NĐ 135/2024/NĐ-CP: Hệ thống có đấu nối lưới nếu bán điện dư cho EVN thì sản lượng dư được thanh toán không quá 20% công suất lắp đặt thực tế theo giá điện năng thị trường bình quân năm trước."
  ],
  "pitfalls": [
    "Lắp đặt hệ thống khi chưa kiểm định chịu lực mái và chưa xin ý kiến/thẩm duyệt PCCC khiến nhà xưởng bị đình chỉ hoạt động hoặc từ chối bảo hiểm cháy nổ.",
    "Tính hiệu quả tài chính dựa trên 100% sản lượng pin tạo ra mà quên trừ phần điện bị cắt giảm vào ngày Chủ nhật/ngày lễ khi nhà máy nghỉ sản xuất.",
    "Tự ý đấu nối hòa lưới khi chưa thông báo với Điện lực và chưa lắp đặt thiết bị chống phát ngược (Zero Export) gây nhảy công tơ hai chiều hoặc phạt vi phạm hợp đồng mua bán điện."
  ],
  "checklist": [
    "Bảng tính phân tích tài chính 20 năm (CAPEX, Sản lượng, Tiền tiết kiệm, Payback, IRR, LCOE)",
    "Bảng tóm tắt thủ tục thông báo / đăng ký và điều kiện bán điện dư theo Nghị định 135/2024/NĐ-CP",
    "Checklist kiểm tra an toàn kết cấu mái, PCCC và thiết bị Zero Export",
    "Hướng dẫn hạch toán giảm phát thải Scope 2 từ điện mặt trời tự dùng"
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
