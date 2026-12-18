<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-crisis-comms-response-playbook.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-crisis-comms-response-playbook'
)

$ErrorActionPreference = 'Stop'
$SkillId = '165'
$SkillSlug = 'mkt-crisis-comms-response-playbook'
$RepoUrl = 'https://github.com/vbc-official/mkt-crisis-comms-response-playbook.git'

$RequiredInputs = @(
    @{ Field = 'Bản chất sự cố & Sự thật cốt lõi'; Detail = 'Chuyện gì đã xảy ra, lỗi thuộc về doanh nghiệp, đối tác, khách hàng hay tin đồn bịa đặt?' },
    @{ Field = 'Mức độ lan truyền & Kênh bùng phát'; Detail = 'Đang ở một bài đăng cá nhân, hội nhóm lớn, TikTok triệu view hay đã lên báo chí?' },
    @{ Field = 'Các bên liên quan bị ảnh hưởng'; Detail = 'Khách hàng trực tiếp, cộng đồng, cơ quan quản lý nhà nước hay đối tác.' },
    @{ Field = 'Biện pháp khắc phục thực tế'; Detail = 'Doanh nghiệp đã và sẽ làm gì cụ thể (thu hồi, hoàn tiền, kỷ luật, mời cơ quan kiểm định)?' }
)
$Checklist = @(
    'Bảng phân loại Cấp độ khủng hoảng (1-2-3) và Ma trận thẩm quyền phát ngôn.',
    'Mẫu Holding Statement (Tuyên bố tạm thời) và Mẫu Thông cáo chính thức (cho 2 kịch bản: Có lỗi thực tế vs. Tin đồn sai sự thật).',
    'Bộ Q&A trả lời bình luận/tin nhắn báo chí và Quy tắc xử lý comment cho đội trực Page.',
    'Checklist hành động theo mốc thời gian (0-2h, 2-12h, 24-48h, Hậu khủng hoảng).'
)

$WorkflowSteps = @(
    @{ Step = 'Đánh giá Cấp độ khủng hoảng và Kích hoạt Ban ứng phó'; Actions = @('Phân loại cấp độ: Cấp 1 (Khiếu nại nhỏ lẻ -> CSKH xử lý 1-1), Cấp 2 (Lan truyền trong nhóm/cộng đồng ngách -> Trưởng bộ phận + Pháp chế), Cấp 3 (Báo chí vào cuộc/Ảnh hưởng diện rộng -> CEO trực tiếp chỉ đạo).', 'Thiết lập nguyên tắc ''Một đầu mối phát ngôn'' (Single Spokesperson); yêu cầu toàn bộ nhân sự không tự ý tranh luận trên mạng xã hội.') },
    @{ Step = 'Phát hành Tuyên bố tạm thời (Holding Statement) trong Giờ vàng'; Actions = @('Nếu sự việc lan nhanh cần xác minh thêm, phát hành Holding Statement ngắn trong 1-3 giờ đầu: Thể hiện sự lắng nghe -> Xác nhận đang kiểm tra khẩn trương -> Cam kết mốc thời gian trả lời chính thức.', 'Tuyệt đối không im lặng quá 24 giờ khi dư luận đang sục sôi hoặc vội vàng đổ lỗi cho khách hàng.') },
    @{ Step = 'Xác minh sự thật và Soạn Thông cáo phản hồi chính thức'; Actions = @('Nếu doanh nghiệp có lỗi: Thừa nhận thẳng thắn phần trách nhiệm, xin lỗi chân thành không vòng vo, công bố hành động khắc phục/bồi thường cụ thể và thời hạn hoàn thành.', 'Nếu là tin đồn sai sự thật/bôi nhọ: Trình bày bằng chứng khách quan (hình ảnh, biên bản, kết quả kiểm định), giữ thái độ bình tĩnh tôn trọng và nêu rõ quyền nhờ pháp luật can thiệp nếu cần.') },
    @{ Step = 'Điều phối Phản hồi đa kênh và Quản trị bình luận'; Actions = @('Đăng thông cáo chính thức trên kênh phát sinh sự cố và trang chủ/Fanpage chính thức; gửi văn bản tới báo chí nếu báo chí đã đưa tin.', 'Thiết lập Q&A nội bộ cho đội trực Page/CSKH: ẩn/xóa có chọn lọc các bình luận chửi thề thô tục hoặc spam link lừa đảo, nhưng giữ lại và trả lời cầu thị các thắc mắc chính đáng.') },
    @{ Step = 'Hậu khủng hoảng: Thực hiện cam kết và Khôi phục niềm tin'; Actions = @('Cập nhật công khai kết quả đã khắc phục đúng hẹn đã hứa để khép lại sự việc dứt điểm.', 'Rà soát quy trình nội bộ gây ra lỗ hổng và lập báo cáo bài học kinh nghiệm.') }
)
$Rules = @(
    'Công thức Phản hồi Khủng hoảng 4A: Acknowledge (Ghi nhận & Thể hiện sự quan tâm) -> Apologize (Xin lỗi nếu có lỗi thực tế) -> Act (Công bố hành động khắc phục cụ thể) -> Assure (Cam kết giải pháp ngăn tái diễn).',
    'Quy tắc Giờ vàng (Golden Hour): Phản hồi ban đầu trong vòng 1-3 giờ đối với sự cố cấp 2-3 để không đánh mất quyền định hướng thông tin.',
    'Quy tắc Cấm ''Nếu có...'': Trong lời xin lỗi, tránh viết ''Chúng tôi xin lỗi nếu điều này làm bạn phật lòng''; hãy xin lỗi trực tiếp về sự cố/trải nghiệm chưa tốt.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kịch bản xử lý khủng hoảng truyền thông và phản hồi dư luận'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
