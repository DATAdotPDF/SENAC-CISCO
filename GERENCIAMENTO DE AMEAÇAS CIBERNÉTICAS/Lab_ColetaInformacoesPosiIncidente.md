# Laboratório — Coletar Informações do Sistema Após um Incidente

**Aluno:** Pedro Ferreira  
**Curso:** SENAC — Cisco Cibersegurança  
**Data:** Dezembro de 2026  
**Referência:** Cisco CyberOps Associate — Módulo Resposta a Incidentes  

---

## Objetivos

- Coletar informações voláteis do sistema após um incidente.
- Visualizar logs em busca de possíveis invasões.

---

## Cenário

Quando ocorre um incidente em uma empresa, a equipe responsável deve saber como responder. Uma **CSIRT** (*Computer Security Incident Response Team*) é formada para gerenciar a resposta. Neste laboratório, coletamos informações do sistema e revisamos os logs logo após a ocorrência de um incidente.

A realização dessas tarefas **imediatamente** após o incidente é crítica: todos os dados que residem na **RAM** desaparecerão quando o sistema for desligado. Portanto, a coleta de informações voláteis deve ser feita antes de qualquer ação que reinicie ou desligue a máquina.

> **Adaptação:** O laboratório original é realizado no CSE-LABVM (Linux Ubuntu). Esta versão foi adaptada para **Windows 11 Pro** (PowerShell), mantendo a equivalência funcional de cada comando.

---

## Parte 1 — Coletar Informações Voláteis do Sistema

### Comparativo de Comandos: Linux vs. Windows

| Objetivo                   | Linux (original)   | Windows (adaptado)              |
|----------------------------|--------------------|---------------------------------|
| Informações do sistema     | `uname -a`         | `Get-CimInstance Win32_OperatingSystem` |
| Interfaces de rede         | `ifconfig -a`      | `ipconfig /all` + `Get-NetAdapter` |
| Estatísticas de rede       | `netstat -ano`     | `netstat -ano` (mesmo comando) |
| Processos em execução      | `ps axu`           | `Get-Process`                   |
| Tabela de roteamento       | `route -n`         | `route print`                   |
| Sessões de usuário         | (wtmp/btmp)        | `query session`                 |
| Logs de autenticação       | `/var/log/auth.log` | Event Log — Security (ID 4624/4625) |

---

### Etapa 1 — Criação do relatório (report.txt)

O script PowerShell [`coleta_sistema_incidente.ps1`](coleta_sistema_incidente.ps1) automatiza a coleta de informações voláteis e gera o arquivo `report.txt`. Ele segue a mesma sequência lógica do laboratório original Linux.

```powershell
# Cabecalho
"Relatorio dos Investigadores" | Out-File report.txt -Encoding UTF8

# Data e hora de inicio
"===== Data e hora de inicio =====" | Add-Content report.txt
Get-Date -Format "dddd, dd 'de' MMMM 'de' yyyy HH:mm:ss" | Add-Content report.txt
```

---

### Etapa 2a — Informações do Sistema (`uname -a` → `Get-CimInstance`)

**Comando Linux:**
```bash
uname -a
# Linux labvm 5.4.0-67-generic #75-Ubuntu SMP x86_64 GNU/Linux
```

**Comando Windows:**
```powershell
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber, OSArchitecture, CSName
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors
```

**Saída coletada neste sistema:**
```
Caption        : Microsoft Windows 11 Pro
Version        : 10.0.26300
BuildNumber    : 26300
OSArchitecture : 64 bits
CSName         : DOTPDF

Name                      : AMD Ryzen 7 5800X3D 8-Core Processor
NumberOfCores             : 8
NumberOfLogicalProcessors : 16
```

---

### Etapa 2b — Interfaces de Rede (`ifconfig -a` → `ipconfig /all`)

**Comando Linux:**
```bash
ifconfig -a
```

**Comando Windows:**
```powershell
Get-NetAdapter | Format-Table Name, Status, MacAddress, LinkSpeed, InterfaceDescription
ipconfig /all
```

**Saída coletada neste sistema:**
```
Name                        Status       MacAddress        LinkSpeed  InterfaceDescription
----                        ------       ----------        ---------  --------------------
Conexão de Rede Bluetooth 5 Disconnected 00-1A-7D-DA-71-15 3 Mbps    Bluetooth Device (Personal Area Network) #5
Ethernet                    Up           D8-5E-D3-F6-19-76 1 Gbps    Realtek Gaming GbE Family Controller
Ethernet 2                  Up           0A-00-27-00-00-07 1 Gbps    VirtualBox Host-Only Ethernet Adapter

Configuração de IP do Windows
  Nome do host: dotpdf

Adaptador Ethernet (Ethernet):
  Endereço IPv4:   192.168.1.112
  Máscara de Sub-rede: 255.255.255.0
  Gateway Padrão:  192.168.1.1
  Servidor DHCP:   192.168.1.1
  Servidores DNS:  192.168.22.11, 192.168.22.12

Ethernet 2 (VirtualBox Host-Only):
  Endereço IPv4:   192.168.56.1
  Máscara de Sub-rede: 255.255.255.0
  (sem gateway — rede isolada)
```

---

### Etapa 2c — Estatísticas de Rede (`netstat -ano`)

**Comando (igual em Linux e Windows):**
```bash
netstat -ano
```

**Trecho da saída coletada:**
```
Proto  Endereço local         Endereço externo       Estado        PID
TCP    0.0.0.0:135            0.0.0.0:0              LISTENING     1880
TCP    0.0.0.0:445            0.0.0.0:0              LISTENING     4
TCP    0.0.0.0:5432           0.0.0.0:0              LISTENING     6904  (PostgreSQL)
TCP    0.0.0.0:8000           0.0.0.0:0              LISTENING     6220  (servidor local)
TCP    127.0.0.1:11434        0.0.0.0:0              LISTENING     8416  (Ollama)
TCP    192.168.1.112:443      172.64.150.28:443      ESTABLISHED   ...
```

> **Análise:** A porta 5432 (PostgreSQL) e porta 8000 estão abertas para qualquer interface (0.0.0.0), o que indica serviços expostos localmente. Em um sistema comprometido, conexões ESTABLISHED para IPs externos desconhecidos seriam indicativo de **exfiltração de dados** ou **canal C2 (Command & Control)**.

---

### Etapa 2d — Processos em Execução (`ps axu` → `Get-Process`)

**Comando Linux:**
```bash
ps axu
```

**Comando Windows:**
```powershell
Get-Process | Select-Object Id, ProcessName, CPU, WorkingSet, StartTime | Sort-Object CPU -Descending
```

**Trecho da saída (processos com maior uso de CPU):**
```
Id     ProcessName       CPU(s)  Mem(MB)  StartTime
----   -----------       ------  -------  ---------
35632  claude            142.5   1024.3   16/12/2026 09:28
21888  chrome             89.2    512.1   16/12/2026 09:30
4944   node               12.3    180.4   16/12/2026 09:28
8416   ollama              8.1    256.0   16/12/2026 09:28
```

> **Análise forense:** Em uma investigação de incidente, processos suspeitos seriam aqueles com nomes genéricos (`svchost` em excesso), executando a partir de diretórios incomuns (`%TEMP%`, `%APPDATA%`) ou estabelecendo conexões externas não reconhecidas.

---

### Etapa 2e — Tabela de Roteamento (`route -n` → `route print`)

**Comando Linux:**
```bash
route -n
```

**Comando Windows:**
```powershell
route print
```

**Trecho da saída:**
```
Tabela de Rotas IPv4
===================================================================================
Destino de rede    Máscara de rede  Gateway       Interface       Métrica
0.0.0.0            0.0.0.0          192.168.1.1   192.168.1.112   25
192.168.1.0        255.255.255.0    Em link        192.168.1.112   281
192.168.56.0       255.255.255.0    Em link        192.168.56.1    281
127.0.0.0          255.0.0.0        Em link        127.0.0.1       331
```

> **Análise:** A rota padrão (`0.0.0.0`) aponta para `192.168.1.1` (gateway doméstico). Uma rota suspeita seria uma rota estática adicionada por malware direcionando tráfego para um gateway não autorizado.

---

### Etapa 2f — Sessões de Usuário

**Comando Linux:**
```bash
last -f /var/log/wtmp   # sessões ativas
last -f /var/log/btmp   # tentativas falhas
```

**Comando Windows:**
```powershell
query session
# Para logs completos (requer elevação):
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4624} -MaxEvents 10  # logins OK
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625} -MaxEvents 10  # logins falhos
```

**Saída — `query session`:**
```
 SESSIONNAME       USUÁRIO              ID  ESTADO   TIPO     DISPOSITIVO
 console           pedut                 1  Ativo
```

**Observação:** O log de Segurança do Windows (Event IDs 4624 e 4625) requer **privilégios de Administrador** para leitura — equivalente ao arquivo `/var/log/auth.log` no Linux, que também requer `sudo` ou acesso root. Em uma resposta a incidente real, o investigador executaria esses comandos como administrador.

---

### Etapa 2g — Visualização do Relatório

```powershell
Get-Content report.txt | more
# ou
notepad report.txt
```

O arquivo `report.txt` gerado contém todos os dados coletados e está disponível para transferência (USB, e-mail, servidor em nuvem) antes de qualquer desligamento do sistema.

---

## Parte 2 — Análise dos Logs do Sistema

### Logs do Sistema (System Log — equivalente ao syslog/auth.log)

```powershell
Get-WinEvent -LogName System -MaxEvents 15 | Format-Table TimeCreated, Id, LevelDisplayName, ProviderName
```

**Saída coletada:**
```
TimeCreated          Id  LevelDisplayName  ProviderName
-----------          --  ----------------  ------------
16/12/2026 09:34:15  19  Informações       Microsoft-Windows-WindowsUpdateClient
16/12/2026 09:34:10  43  Informações       Microsoft-Windows-WindowsUpdateClient
16/12/2026 09:28:57   1  Informações       Microsoft-Windows-Power-Troubleshooter
16/12/2026 09:28:56 566  Informações       Microsoft-Windows-Kernel-Power
16/12/2026 09:28:56  34  Aviso             BTHUSB
16/12/2026 09:28:55   1  Informações       googledrivefs32452
16/12/2026 09:28:54 130  Informações       Microsoft-Windows-Kernel-Power
16/12/2026 09:28:54 131  Informações       Microsoft-Windows-Kernel-Power
16/12/2026 09:28:54   1  Informações       Microsoft-Windows-Kernel-General
```

### Logs de Aplicação (Application Log)

```powershell
Get-WinEvent -LogName Application -MaxEvents 10 | Format-Table TimeCreated, Id, LevelDisplayName, ProviderName
```

**Saída coletada:**
```
TimeCreated            Id    LevelDisplayName  ProviderName
-----------            --    ----------------  ------------
16/12/2026 11:34:30  16384  Informações        Microsoft-Windows-Security-SPP
16/12/2026 11:34:00  16394  Informações        Microsoft-Windows-Security-SPP
16/12/2026 11:31:00      4  Informações        Microsoft-Windows-AppModel-State
```

### Mapeamento de Event IDs — Equivalentes ao Linux

| Arquivo Linux    | Equivalente Windows (Event Log Security) | Event ID |
|-----------------|------------------------------------------|----------|
| `auth.log`       | Security Log — eventos gerais de autenticação | Vários |
| `btmp` (falhas)  | Security Log — Falha de logon             | **4625** |
| `wtmp` (sucesso) | Security Log — Logon bem-sucedido         | **4624** |
| `/var/log/syslog`| System Log                                | Vários  |
| `/var/log/kern.log`| System Log (Kernel-Power, etc.)         | 130, 131 |

---

## Conclusões

1. **Coleta de informações voláteis** é a primeira prioridade em resposta a incidentes — antes de desligar qualquer sistema.

2. **Windows e Linux oferecem equivalentes** para todos os comandos do laboratório; `netstat -ano` funciona de forma idêntica em ambos os sistemas.

3. **Logs de autenticação do Windows** (Event IDs 4624/4625) requerem privilégios de administrador, tal como o `/var/log/auth.log` no Linux requer acesso root.

4. **Análise do netstat:** Conexões em estado `ESTABLISHED` para IPs externos são pontos de partida para identificar exfiltração de dados ou canais C2 em um incidente real.

5. **Tabela de roteamento:** Rotas estáticas inseridas por malware são uma técnica comum de persistência e redirecionamento de tráfego — devem ser verificadas em qualquer investigação.

6. O relatório gerado (`report.txt`) preserva uma fotografia do estado volátil do sistema no momento do incidente, podendo ser transferido para análise posterior sem depender do sistema comprometido.
