# Script: coleta_sistema_incidente.ps1
# Objetivo: Coletar informacoes volateis do sistema para resposta a incidentes
# Equivalente Windows do laboratorio Cisco CyberOps
# Autor: Pedro Ferreira — SENAC Cisco Ciberseguranca

$relatorio = Join-Path $PSScriptRoot "report.txt"

function Append($texto) { $texto | Out-File -FilePath $relatorio -Append -Encoding UTF8 }
function AppendCmd($cmd) { (& cmd /c $cmd 2>&1) | Out-File -FilePath $relatorio -Append -Encoding UTF8 }

# Cabecalho
"Relatorio dos Investigadores" | Out-File -FilePath $relatorio -Encoding UTF8

# Data e hora de inicio
Append "===== Data e hora de inicio ====="
Append (Get-Date -Format "dddd, dd 'de' MMMM 'de' yyyy HH:mm:ss 'UTC'zzz")

# Informacoes do sistema (equivalente ao uname -a)
Append "===== Informacoes do sistema ====="
$sys = Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber, OSArchitecture, CSName
$sys | Format-List | Out-String | Out-File -FilePath $relatorio -Append -Encoding UTF8
$cpu = Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors
$cpu | Format-List | Out-String | Out-File -FilePath $relatorio -Append -Encoding UTF8

# Interfaces de rede (equivalente ao ifconfig -a)
Append "===== Interfaces de rede ====="
Get-NetAdapter | Format-Table Name, Status, MacAddress, LinkSpeed, InterfaceDescription -AutoSize | Out-String | Out-File -FilePath $relatorio -Append -Encoding UTF8
Append "--- Configuracao IP (ipconfig /all) ---"
AppendCmd "ipconfig /all"

# Estatisticas de rede (equivalente ao netstat -ano)
Append "===== Estatisticas da rede ====="
AppendCmd "netstat -ano"

# Processos em execucao (equivalente ao ps axu)
Append "===== Processos ====="
Get-Process | Select-Object Id, ProcessName, @{N='CPU(s)';E={[math]::Round($_.CPU,2)}}, @{N='Mem(MB)';E={[math]::Round($_.WorkingSet/1MB,1)}}, StartTime |
    Sort-Object CPU -Descending |
    Format-Table -AutoSize | Out-String | Out-File -FilePath $relatorio -Append -Encoding UTF8

# Tabela de roteamento (equivalente ao route -n)
Append "===== Tabela de roteamento ====="
AppendCmd "route print"

# Sessoes e usuarios logados (equivalente ao wtmp/btmp)
Append "===== Sessoes e usuarios ativos ====="
AppendCmd "query session"

# Variaveis de ambiente relevantes
Append "===== Variaveis de ambiente relevantes ====="
Append "USERNAME=$env:USERNAME"
Append "COMPUTERNAME=$env:COMPUTERNAME"
Append "USERDOMAIN=$env:USERDOMAIN"
Append "OS=$env:OS"
Append "PROCESSOR_ARCHITECTURE=$env:PROCESSOR_ARCHITECTURE"
Append "SYSTEMROOT=$env:SystemRoot"
Append "TEMP=$env:TEMP"

# Data e hora de termino
Append "===== Data e hora de termino ====="
Append (Get-Date -Format "dddd, dd 'de' MMMM 'de' yyyy HH:mm:ss 'UTC'zzz")

Write-Host "Relatorio gerado em: $relatorio" -ForegroundColor Green
