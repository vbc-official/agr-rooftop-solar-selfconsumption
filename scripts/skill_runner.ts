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
