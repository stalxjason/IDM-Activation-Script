# 下载并运行本仓库的简体中文汉化版 IAS.cmd
$ErrorActionPreference = "Stop"

# 为旧版客户端启用 TLS 1.2
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$DownloadURLs = @(
    'https://raw.githubusercontent.com/stalxjason/IDM-Activation-Script/main/IAS.cmd',
    'https://github.com/stalxjason/IDM-Activation-Script/raw/refs/heads/main/IAS.cmd'
)

$random = Get-Random -Maximum 99999999
$isAdmin = [bool]([Security.Principal.WindowsIdentity]::GetCurrent().Groups -match 'S-1-5-32-544')
$tempDirectory = if ($isAdmin) { "$env:SystemRoot\Temp" } else { $env:TEMP }
$filePath = Join-Path $tempDirectory "IAS_$random.cmd"

try {
    foreach ($downloadURL in $DownloadURLs) {
        try {
            # OutFile 直接保存原始字节，避免 GBK 主脚本被重新编码
            Invoke-WebRequest -Uri $downloadURL -OutFile $filePath -UseBasicParsing
            if ((Get-Item -LiteralPath $filePath).Length -eq 0) {
                throw "下载的 IAS.cmd 是空文件。"
            }
            break
        }
        catch {
            if ($downloadURL -eq $DownloadURLs[-1]) {
                throw "无法下载 IAS.cmd，请检查网络连接后重试。原始错误：$($_.Exception.Message)"
            }
        }
    }

    if ($args.Count -gt 0) {
        Start-Process -FilePath $filePath -ArgumentList $args -Wait
    } else {
        Start-Process -FilePath $filePath -Wait
    }
}
finally {
    # 仅删除本次创建的临时文件，避免影响其他正在运行的实例
    if (Test-Path -LiteralPath $filePath) {
        Remove-Item -LiteralPath $filePath -Force
    }
}
