<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-rooftop-solar-selfconsumption.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-rooftop-solar-selfconsumption'
)

$ErrorActionPreference = 'Stop'
$SkillId = '394'
$SkillSlug = 'agr-rooftop-solar-selfconsumption'
$RepoUrl = 'https://github.com/vbc-official/agr-rooftop-solar-selfconsumption.git'

$RequiredInputs = @(
    @{ Field = 'Biểu đồ phụ tải & hóa đơn điện'; Detail = 'Sản lượng điện tiêu thụ hàng tháng (kWh) tách theo giờ cao điểm, bình thường, thấp điểm; giá điện sản xuất bình quân hiện tại.' },
    @{ Field = 'Hiện trạng mái nhà xưởng'; Detail = 'Diện tích mái khả dụng (m2), loại mái (tôn, bê tông), tuổi thọ kết cấu khung kèo thép và hướng/độ dốc mái.' },
    @{ Field = 'Công suất dự kiến & đấu nối'; Detail = 'Công suất kWp dự kiến lắp đặt, có đấu nối với lưới điện quốc gia hay độc lập (Off-grid), có lắp pin lưu trữ (BESS) hay không.' },
    @{ Field = 'Báo giá đầu tư (CAPEX)'; Detail = 'Đơn giá trọn gói (VNĐ/Wp) từ nhà thầu EPC, chi phí gia cố mái (nếu có) và chi phí bảo trì O&M hàng năm.' }
)
$Checklist = @(
    'Bảng tính phân tích tài chính 20 năm (CAPEX, Sản lượng, Tiền tiết kiệm, Payback, IRR, LCOE)',
    'Bảng tóm tắt thủ tục thông báo / đăng ký và điều kiện bán điện dư theo Nghị định 135/2024/NĐ-CP',
    'Checklist kiểm tra an toàn kết cấu mái, PCCC và thiết bị Zero Export',
    'Hướng dẫn hạch toán giảm phát thải Scope 2 từ điện mặt trời tự dùng'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Đánh giá tài chính và pháp lý lắp đặt Điện mặt trời mái nhà tự dùng'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
