# PowerShell Profiler

Dette repositoriet inneholder optimaliserte PowerShell-profiler for både Windows Server 2022 (PS 5.1) og Windows 11 (PS 7.6.1).

## PowerShell 5.1 - Windows Server 2022

**Fil:** `profile_PS51_WindowsServer2022.ps1`

### Egenskaper
- ✅ Tilpasset prompt med klokkeslett `[HH:mm:ss]`
- ✅ Visuell admin-indikator (rødt [ADMIN] prefix når kjørt som administrator)
- ✅ Historikk-søk (Pil Opp/Ned, Ctrl+R)
- ✅ Dracula-inspirert fargetema
- ✅ Nyttige server-funksjoner: `tail`, `Get-PortUsage`, `Get-ExternalIP`
- ✅ Linux-inspirerte aliaser: `ll`, `grep`
- ✅ Optimalisert for rask oppstart

### Installasjon

1. Åpne PowerShell som Administrator
2. Sjekk profil-plassering:
   ```powershell
   $PROFILE
   ```
3. Opprett profil-katalog hvis den ikke finnes:
   ```powershell
   New-Item -Path (Split-Path -Parent $PROFILE) -ItemType Directory -Force
   ```
4. Kopier innholdet fra `profile_PS51_WindowsServer2022.ps1` til `$PROFILE`
5. Last inn profilen:
   ```powershell
   . $PROFILE
   ```

---

## PowerShell 7.6.1 - Windows 11

**Fil:** `profile_PS7_Windows11.ps1`

### Egenskaper
- ✅ Oh-My-Posh med Dracula-tema (lokalt hentet)
- ✅ Terminal-Icons for bedre filvisning
- ✅ PSReadLine med ListView-prediksjon (ghost text)
- ✅ Dracula-farger for syntax highlighting
- ✅ Nyttige funksjoner: `Get-PubIP`, `unzip`, `Get-DiskFree`, `Update-PowerShell`
- ✅ Chocolatey-integrasjon
- ✅ Optimalisert for lynrask oppstart

### Forklarelse av innstillinger

- **`Set-PSReadLineOption -PredictionSource HistoryAndPlugin`** - Forslag fra kommandohistorikk og installerte moduler
- **`Set-PSReadLineOption -PredictionViewStyle ListView`** - Viser forslag som en liste (endrer til `InlineView` for inline-forslag)
- **`$PSDefaultParameterValues['Install-Module:Scope'] = 'CurrentUser'`** - Moduler installeres alltid i CurrentUser-scope

### Installasjon

#### Steg 1: Installer moduler

```powershell
Install-Module -Name Terminal-Icons -Scope CurrentUser -Force
Install-Module -Name oh-my-posh -Scope CurrentUser -Force
```

#### Steg 2: Last ned Dracula-tema lokalt

```powershell
New-Item -Path "$env:USERPROFILE\.poshthemes" -ItemType Directory -Force
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/dracula.omp.json" -OutFile "$env:USERPROFILE\.poshthemes\dracula.omp.json"
```

#### Steg 3: Installer profilen

1. Åpne PowerShell
2. Finn profil-plassering:
   ```powershell
   $PROFILE
   ```
3. Kopier innholdet fra `profile_PS7_Windows11.ps1` til `$PROFILE`
4. Last inn profilen:
   ```powershell
   . $PROFILE
   ```

### Manuell oppdatering av PowerShell

Profilen inneholder en `Update-PowerShell`-funksjon. Kjør den manuelt når du ønsker å sjekke for oppdateringer:

```powershell
Update-PowerShell
```

---

## Sammenligning

| Feature | PS 5.1 | PS 7 |
|---------|--------|------|
| Modern UI (Oh-My-Posh) | ❌ | ✅ |
| Klokkeslett i prompt | ✅ | ✅* |
| Historikk-søk | ✅ | ✅ |
| Dracula-tema | ✅ | ✅ |
| Oppstartstid | ⚡ Veldig rask | ⚡ Rask |
| Server-verktøy | ✅ | ✅ |

*PS 7 får klokkeslett via Oh-My-Posh-temaet

---

## Tips og Tricks

### PS 5.1 Server-funksjoner

```powershell
# Følg loggfil i sanntid
tail C:\Logs\app.log

# Sjekk hvilken prosess som bruker port 8080
Get-PortUsage 8080

# Hent serverens offentlige IP
Get-ExternalIP
```

### PS 7 Utility-funksjoner

```powershell
# Hent offentlig IP
Get-PubIP

# Pakk ut zip-fil
unzip myfile.zip

# Se ledig diskplass
Get-DiskFree

# Oppdater PowerShell
Update-PowerShell
```

---

## Troubleshooting

### Oh-My-Posh laster ikke på domain-knyttet maskin

Hvis du får "Config url fetch failed"-feil og temaet ikke laster, er det sannsynlig en brannmur- eller proxy-blokkering. Løsningen er å laste ned temaet lokalt (som beskrevet i installasjonssteget).

### PSReadLine-modulen finnes ikke på Server

Windows Server 2022 leveres med PSReadLine pre-installert. Hvis du har problemer, prøv:

```powershell
Update-Module PSReadLine -Force
```

### Prompt-farger ser rare ut

Hvis fargene ikke vises korrekt på en server, sjekk at du kjører **conhost.exe** (standard Command Prompt-engine) og ikke en annen terminal. Moderne terminaler (Windows Terminal) støtter fargene bedre.

---

## Forfattere

Denne profilen ble utviklet for Windows Server 2022 og Windows 11 på domeneknyttede maskiner, med fokus på ytelse og sikkerhet.
