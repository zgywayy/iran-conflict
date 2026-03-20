# GitHub Pages 发布脚本
# 运行方式: .\publish.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  美伊以冲突可视化 - GitHub Pages 发布" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$websiteDir = "d:/1.claw/iran/website"

# 检查git是否安装
$gitPath = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitPath) {
    Write-Host "[错误] 未检测到 Git，请先安装 Git" -ForegroundColor Red
    Write-Host "下载地址: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# 检查是否在正确的目录
Set-Location $websiteDir

# 获取用户输入
Write-Host "请输入你的 GitHub 用户名:" -ForegroundColor Green
$githubUsername = Read-Host

Write-Host "请输入仓库名称 (默认: iran-conflict):" -ForegroundColor Green
$repoName = Read-Host
if ([string]::IsNullOrWhiteSpace($repoName)) {
    $repoName = "iran-conflict"
}

$repoUrl = "https://github.com/$githubUsername/$repoName.git"

Write-Host ""
Write-Host "开始初始化 Git 仓库..." -ForegroundColor Yellow

# 初始化 git（如果尚未初始化）
if (-not (Test-Path ".git")) {
    git init
    git add .
    git commit -m "Initial commit - 美伊以冲突可视化网站"
} else {
    Write-Host "[提示] Git 仓库已存在，跳过初始化"
}

# 检查远程仓库
$remoteUrl = git remote get-url origin 2>$null
if ($remoteUrl) {
    Write-Host "[提示] 远程仓库已存在: $remoteUrl"
    Write-Host "是否要更新远程仓库地址? (y/n)" -ForegroundColor Yellow
    $updateRemote = Read-Host
    if ($updateRemote -eq "y") {
        git remote set-url origin $repoUrl
    }
} else {
    Write-Host "添加远程仓库..." -ForegroundColor Yellow
    git remote add origin $repoUrl
}

# 推送代码
Write-Host ""
Write-Host "正在推送代码到 GitHub..." -ForegroundColor Yellow

# 检查是否有待提交的更改
$status = git status --porcelain
if ($status) {
    git add .
    git commit -m "Update - $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
}

# 推送到 GitHub
git branch -M main
try {
    git push -u origin main --force
    Write-Host ""
    Write-Host "[成功] 代码已推送到 GitHub!" -ForegroundColor Green
} catch {
    Write-Host ""
    Write-Host "[错误] 推送失败: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "请确保："
    Write-Host "1. 已安装 Git 并配置了 GitHub 账号"
    Write-Host "2. 已在 GitHub 上创建仓库: $repoUrl" -ForegroundColor Yellow
    Write-Host "3. 已有网络连接" -ForegroundColor Yellow
    exit 1
}

# 开启 GitHub Pages
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  重要：开启 GitHub Pages" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "请按照以下步骤开启 GitHub Pages:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. 访问: https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor White
Write-Host ""
Write-Host "2. 在 'Source' 部分:"
Write-Host "   - Source: Select 'Deploy from a branch'"
Write-Host "   - Branch: Select 'main' 和 '/ (root)'"
Write-Host "   - 点击 'Save'" -ForegroundColor White
Write-Host ""
Write-Host "3. 等待 1-2 分钟部署完成"
Write-Host ""
Write-Host "4. 访问你的网站: https://$githubUsername.github.io/$repoName" -ForegroundColor Green
Write-Host ""

# 打开浏览器
Start-Process "https://github.com/$githubUsername/$repoName/settings/pages"

Write-Host "发布完成! 如有问题请检查上方说明。" -ForegroundColor Cyan
