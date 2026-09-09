<#
.SYNOPSIS
    PowerShell 5.1 Profile for Windows Server 2022
    Optimized for performance, security, and useful server utilities
#>

# ====================================================================
# 1. Tilpasset Prompt med klokkeslett
# ====================================================================
function prompt {
    $identity  = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = [Security.Principal.WindowsPrincipal] $identity
    $isElevated = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

    # Hent nåværende tid
    $currentTime = Get-Date -Format 'HH:mm:ss'

    # Sett farger basert på rettigheter
    $serverColor = if ($isElevated) { 'Red' } else { 'Green' }
    $adminPrefix = if ($isElevated) { '[ADMIN] ' } else { '' }

    Write-Host ""
    # Skriver ut klokkeslettet først i grått
    Write-Host "[$currentTime] " -NoNewline -ForegroundColor DarkGray

    Write-Host "$adminPrefix$env:COMPUTERNAME" -NoNewline -ForegroundColor $serverColor
    Write-Host " : " -NoNewline -ForegroundColor DarkGray
    Write-Host $(Get-Location) -ForegroundColor Cyan
    return "PS> "
}

# ====================================================================
# 2. PSReadLine Historikk-funksjoner
# ====================================================================
Import-Module PSReadLine

# Smart søk i historikk med pil opp/ned
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# Trykk Ctrl+R for å søke i historikken
Set-PSReadLineKeyHandler -Key '^r' -Function ReverseSearchHistory

# ====================================================================
# 3. PSReadLine Fargetema (Dracula-inspirert)
# ====================================================================
$draculaColors = @{
    'Command'          = [ConsoleColor]::Green
    'Parameter'        = [ConsoleColor]::Gray
    'Operator'         = [ConsoleColor]::Magenta
    'Variable'         = [ConsoleColor]::White
    'String'           = [ConsoleColor]::Yellow
    'Number'           = [ConsoleColor]::Blue
    'Type'             = [ConsoleColor]::Cyan
    'Comment'          = [ConsoleColor]::DarkCyan
    'InlinePrediction' = [ConsoleColor]::DarkGray
}

Set-PSReadLineOption -Color $draculaColors

# ====================================================================
# 4. Ytelse og Innstillinger
# ====================================================================
$ProgressPreference = 'SilentlyContinue'

# ====================================================================
# 5. Praktiske Aliaser (Linux-inspirert)
# ====================================================================
Set-Alias -Name ll -Value Get-ChildItem -Force
Set-Alias -Name grep -Value Select-String -Force

# ====================================================================
# 6. Nyttige Server-funksjoner
# ====================================================================

# Funksjon: tail
# Følger med på en loggfil i sanntid (som 'tail -f' i Linux)
function tail ([string]$Path) {
    Get-Content $Path -Wait -Tail 15
}

# Funksjon: Get-PortUsage
# Finner raskt ut hvilken prosess som lytter på en bestemt port
function Get-PortUsage ([int]$Port) {
    Get-NetTCPConnection -LocalPort $Port -ErrorAction SilentlyContinue |
        Select-Object LocalAddress, LocalPort, State, OwningProcess |
        ForEach-Object {
            $proc = Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue
            $_ | Add-Member -MemberType NoteProperty -Name ProcessName -Value $proc.ProcessName -PassThru
        }
}

# Funksjon: Get-ExternalIP
# Henter serverens offentlige IP-adresse ut mot internett
function Get-ExternalIP {
    Invoke-RestMethod -Uri "https://api.ipify.org"
}

# ====================================================================
# 7. Oppstartsmelding
# ====================================================================
Clear-Host
Write-Host "Serverprofil lastet. Velkommen til " -NoNewline
Write-Host "$env:COMPUTERNAME" -ForegroundColor Cyan
Write-Host "PowerShell version: " -NoNewline
Write-Host "$($PSVersionTable.PSVersion)" -ForegroundColor Cyan
