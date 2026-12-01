<#
.SYNOPSIS
    PowerShell 7.6.1 Profile for Windows 11 (Domain-joined)
    Optimized for speed, modern UI, and development utilities
#>

# ====================================================================
# 1. Moduler og UI (Oh-My-Posh, Terminal-Icons, PSReadLine)
# ====================================================================

# Prøver å importere Terminal-Icons
Import-Module -Name Terminal-Icons -ErrorAction SilentlyContinue

# Starter Oh-My-Posh med Dracula-tema (lokalt hentet fra ~/.poshthemes)
oh-my-posh init pwsh --config "$env:USERPROFILE\.poshthemes\dracula.omp.json" | Invoke-Expression

# PSReadLine Innstillinger
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle ListView

# ====================================================================
# 2. PSReadLine Fargetema (Dracula)
# ====================================================================
Set-PSReadLineOption -Color @{
    'Command'          = [ConsoleColor]::Green
    'Parameter'        = [ConsoleColor]::Gray
    'Operator'         = [ConsoleColor]::Magenta
    'Variable'         = [ConsoleColor]::White
    'String'           = [ConsoleColor]::Yellow
    'Number'           = [ConsoleColor]::Blue
    'Type'             = [ConsoleColor]::Cyan
    'Comment'          = [ConsoleColor]::DarkCyan
    'InlinePrediction' = '#9FC5E8'
}

# ====================================================================
# 2b. Eksterne skript
# ====================================================================

$exNewOrgnrScript = "$env:USERPROFILE\utvikling\Powershell\exNewOrgnr\exNewOrgnr.ps1"
if (Test-Path $exNewOrgnrScript) {
    . $exNewOrgnrScript
}

# ====================================================================
# 3. Funksjoner og Aliaser
# ====================================================================

function Get-PubIP {
    (Invoke-RestMethod -Uri 'https://ifconfig.me/ip')
}

function unzip ([string]$file) {
    Write-Output "Extracting $file to $PWD"
    if (Test-Path $file) {
        Expand-Archive -Path $file -DestinationPath $PWD -Force
    } else {
        Write-Warning "Cannot find file: $file"
    }
}

function Get-DiskFree {
    Get-CimInstance -ClassName Win32_LogicalDisk |
        Select-Object -Property DeviceID, @{'Name' = 'FreeSpace (GB)'; Expression = { [int]($_.FreeSpace / 1GB) } }
}

function Update-PowerShell {
    try {
        Write-Host 'Checking for PowerShell updates...' -ForegroundColor Cyan
        $currentVersion = $PSVersionTable.PSVersion.ToString()
        $gitHubApiUrl = 'https://api.github.com/repos/PowerShell/PowerShell/releases/latest'

        # Bruker Invoke-RestMethod for å hente siste versjon
        $latestReleaseInfo = Invoke-RestMethod -Uri $gitHubApiUrl -ErrorAction Stop
        $latestVersion = $latestReleaseInfo.tag_name.Trim('v')

        if ([version]$currentVersion -lt [version]$latestVersion) {
            Write-Host "Updating PowerShell from $currentVersion to $latestVersion..." -ForegroundColor Yellow
            winget upgrade 'Microsoft.PowerShell' --accept-source-agreements --accept-package-agreements
            Write-Host 'PowerShell has been updated. Please restart your shell to reflect changes' -ForegroundColor Magenta
        } else {
            Write-Host "Your PowerShell ($currentVersion) is up to date." -ForegroundColor Green
        }
    } catch {
        Write-Error "Failed to update PowerShell. Error: $_"
    }
}

# ====================================================================
# 4. Innstillinger og Standard-verdier
# ====================================================================

$PSDefaultParameterValues['Install-Module:Scope'] = 'CurrentUser'

# ====================================================================
# 5. Chocolatey Profil-integrasjon
# ====================================================================

$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path $ChocolateyProfile) {
    Import-Module $ChocolateyProfile -ErrorAction SilentlyContinue
}
