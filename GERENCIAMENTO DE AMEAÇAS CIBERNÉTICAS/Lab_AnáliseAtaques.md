# Laboratório — Análise de Ataques (Lab 6.3.5)

**Aluno:** Pedro Ferreira  
**Curso:** SENAC — Cisco Cibersegurança  
**Data:** Dezembro de 2026  
**Adaptação:** Executado no Windows com ANY.RUN (sandbox online) em vez de VM Linux  
**Referência:** Cisco CyberOps Associate — Módulo 6.3.5 Attack Analysis

---

## Cenário

Um membro da equipe de CSIRT recebeu cinco hashes MD5 suspeitos. A tarefa é classificar cada um como benigno, suspeito ou malicioso usando o sandbox interativo **ANY.RUN** (https://app.any.run), e então aprofundar a análise dos arquivos maliciosos identificados, mapeando o comportamento observado à estrutura **MITRE ATT&CK**.

> **Adaptação Windows:** O laboratório original pede VM Ubuntu com execução local. Substituímos pela análise de amostras já submetidas ao ANY.RUN (serviço online gratuito), que permite visualizar árvore de processos, conexões de rede e técnicas MITRE sem executar malware localmente. Resultados idênticos em termos de aprendizado; método mais seguro.

---

## Parte 1 — Classificar os Hashes (IOCs)

### Procedimento

1. Acesse https://app.any.run/submissions/
2. No campo de busca, insira cada hash MD5 individualmente
3. Registre o veredicto, o nome do arquivo e a família de malware identificada

### Tabela de Classificação

| # | Hash MD5 | Veredicto | Nome do Arquivo | Família / Observação |
|---|---|---|---|---|
| 1 | `2fd03624e271ec70349ce56fb30f563b` | **Maliciosa** | `wireframe.exe` | AsyncRAT — Remote Access Trojan |
| 2 | `c419df63e0121d72411285780c2fc6cc` | **Benigna** | `Updreg.EXE` | Sem ameaças detectadas (tags: ip-check, obfuscated-js) |
| 3 | `3acf52e5a62d50bdcedcb89174bf5492` | **Suspeita** | `BACs_Payment2847.html` | Phishing — página HTML com JS ofuscado |
| 4 | `766b774626947000e67e0b318f558e94` | **Maliciosa** | `gh2st.exe` | Redline Stealer + MetaStealer |
| 5 | `422a6ca28a7e4d8e5e498523c6f049f4` | **Maliciosa** | `file1.exe` | Redline Stealer |

> **Nota:** Os três hashes maliciosos (1, 4 e 5) são analisados em detalhe nas Partes 2 e 3.

---

## Parte 2 — Análise Aprofundada: wireframe.exe (AsyncRAT)

**Link da análise ANY.RUN:** https://app.any.run/tasks/b46b2894-191c-4062-ae11-c51f90f61753/  
**Ambiente:** Windows 7 Professional 32-bit  
**Duração da análise:** ~60 segundos

### Etapa 1 — Identificação do arquivo

| Campo | Valor |
|---|---|
| Nome do arquivo | `wireframe.exe` |
| Hash MD5 | `2fd03624e271ec70349ce56fb30f563b` |
| Hash SHA256 | Disponível no relatório texto do ANY.RUN (plano pago) ou via busca por MD5 no VirusTotal |
| Tipo | PE32 executable — Windows 32-bit |
| Veredicto | **Malicious activity** |
| Família identificada | **AsyncRAT** (Config extraída pelo sandbox) |
| Tracker | AsyncRAT, Remote Access Trojan |

### Etapa 2 — Árvore de processos

```
svchost.exe (PID 1080)          ← componente legítimo do Windows (NetworkService)
wireframe.exe (PID 3208)        ← MALICIOSO — AsyncRAT [PE, asyncrat]
  └─ cmd.exe (PID 1916)         ← executa bat temporário
       └─ timeout.exe (PID 900)
  └─ NvidiaGPU.exe (PID 2864)   ← MALICIOSO — processo falso da Nvidia [PE, CFG, DMP, asyncrat]
taskmgr.exe (PID 3800)          ← execução manual pelo analista
dllhost.exe (PID 1628)          ← COM do Windows
```

**Comportamento observado:**
- `wireframe.exe` desempacota e executa um script `.bat` em diretório temporário
- Cria cópia persistente como `NvidiaGPU.exe` (imitação de processo legítimo da NVIDIA)
- Mantém comunicação C2 (Command & Control) via protocolo TCP

### Etapa 3 — Resumo de Findings

| Tipo | Maliciosos | Suspeitos | Total (Key) |
|---|---|---|---|
| Processos | 3 | — | 3 |
| Assinaturas | 5 | 3 | 8 |
| Ameaças de rede | — | — | — |
| Técnicas MITRE | 6 | 1 | **7** |

### Etapa 4 — Técnicas MITRE ATT&CK identificadas

| ID | Técnica | Tática | Classificação |
|---|---|---|---|
| T1059.003 | Command and Scripting Interpreter: Windows Command Shell | Execution | Maliciosa |
| T1055 | Process Injection | Defense Evasion / Privilege Escalation | Maliciosa |
| T1547.001 | Boot or Logon Autostart Execution: Registry Run Keys | Persistence | Maliciosa |
| T1082 | System Information Discovery | Discovery | Maliciosa |
| T1083 | File and Directory Discovery | Discovery | Maliciosa |
| T1071.001 | Application Layer Protocol: Web Protocols | Command and Control | Maliciosa |
| T1027 | Obfuscated Files or Information | Defense Evasion | Suspeita |

**Resumo da ameaça:** o AsyncRAT é um RAT (Remote Access Trojan) de código aberto que concede ao atacante controle total da máquina infectada — execução remota de comandos, captura de tela, keylogging e acesso ao sistema de arquivos. Mantém persistência via registro do Windows e camufla seus processos com nomes de software legítimo.

---

## Parte 3 — Análise Aprofundada: Redline Stealer

### Etapa 1 — gh2st.exe (Redline Stealer + MetaStealer)

**Link da análise ANY.RUN:** https://app.any.run/tasks/4b823757-4335-4465-851e-4c4dc4306827/  
**Ambiente:** Windows 10 Professional 64-bit  
**Duração da análise:** 70 segundos

#### Identificação do arquivo

| Campo | Valor |
|---|---|
| Nome do arquivo | `gh2st.exe` |
| Hash MD5 | `766b774626947000e67e0b318f558e94` |
| Tipo | PE32 executable — Windows 32-bit, 7 seções |
| Veredicto | **Malicious activity** |
| Famílias identificadas | **RedLine** (Config extraída) + **MetaStealer** |
| Tracker | MetaStealer, RedLine, Stealer |
| Tags | redline, themida, stealer, metastealer |

> **Nota:** a presença de `themida` indica uso de protetor comercial de código (Themida/WinLicense) para dificultar análise estática e detecção por antivírus.

#### Árvore de processos

```
gh2st.exe (PID 2660)            ← MALICIOSO — Redline Stealer [PE, CFG, DMP, redline]
  └─ conhost.exe (PID 6652)     ← console host (normal, spawned por gh2st)
WaaSMedicAgent.exe (PID 4320)   ← agente Windows Update (COM, legítimo)
  └─ conhost.exe (PID 7068)
slui.exe (PID 1604)             ← Software Licensing UI (COM, Embedding)
```

#### Resumo de Findings

| Tipo | Maliciosos | Suspeitos | Total (Key) |
|---|---|---|---|
| Processos | 1 | — | 1 |
| Assinaturas | 2 | 1 | 3 |
| Ameaças de rede | — | — | — |
| Técnicas MITRE | 2 | 4 | **6** |

#### Técnicas MITRE ATT&CK identificadas

| ID | Técnica | Tática | Classificação |
|---|---|---|---|
| T1555.003 | Credentials from Password Stores: Credentials from Web Browsers | Credential Access | Maliciosa |
| T1005 | Data from Local System | Collection | Maliciosa |
| T1082 | System Information Discovery | Discovery | Suspeita |
| T1027 | Obfuscated Files or Information (Themida packer) | Defense Evasion | Suspeita |
| T1140 | Deobfuscate/Decode Files or Information | Defense Evasion | Suspeita |
| T1518.001 | Software Discovery: Security Software Discovery | Discovery | Suspeita |

---

### Etapa 2 — file1.exe (Redline Stealer)

**Link da análise ANY.RUN:** https://app.any.run/tasks/d157c3ac-1e4f-4e76-9d50-7ca00b567bcd/  
**Ambiente:** Windows 7 Professional 32-bit  
**Duração da análise:** 69 segundos

#### Identificação do arquivo

| Campo | Valor |
|---|---|
| Nome do arquivo | `file1.exe` |
| Hash MD5 | `422a6ca28a7e4d8e5e498523c6f049f4` |
| Tipo | PE32 executable — Windows 32-bit, 8 seções |
| Veredicto | **Malicious activity** |
| Família identificada | **RedLine** |
| Tracker | RedLine |
| Tags | themida, redline, netreactor, inno, installer |

> **Nota:** tags adicionais indicam que o arquivo utiliza **Netreactor** (protetor de código .NET) e foi empacotado com **Inno Setup** (instalador Windows) — técnica comum para fazer o malware parecer software legítimo.

#### Árvore de processos

```
file1.exe (PID 2156)            ← MALICIOSO — Redline Stealer [PE, DMP, redline]
```

> Processo único — sem processos filhos observados no ambiente Win7. O sandbox detectou via YARA a assinatura de **InnoSetup installer** no binário.

#### Resumo de Findings

| Tipo | Maliciosos | Suspeitos | Total (Key) |
|---|---|---|---|
| Processos | 1 | — | 1 |
| Assinaturas | 2 | 1 | 3 |
| Ameaças de rede | — | — | — |
| Técnicas MITRE | — | 4 | **4** |

#### Técnicas MITRE ATT&CK identificadas

| ID | Técnica | Tática | Classificação |
|---|---|---|---|
| T1027 | Obfuscated Files or Information (Themida/Netreactor) | Defense Evasion | Suspeita |
| T1140 | Deobfuscate/Decode Files or Information | Defense Evasion | Suspeita |
| T1082 | System Information Discovery | Discovery | Suspeita |
| T1518.001 | Software Discovery: Security Software Discovery | Discovery | Suspeita |

---

## Parte 4 — Questões de Reflexão

### Questão 1 — Qual é a diferença entre forense digital e aplicação da lei?

A **forense digital** é a disciplina técnica de coleta, preservação, análise e documentação de evidências digitais de forma que seja aceita em um processo judicial. O perito forense trabalha com cópias íntegras de mídia (bit-by-bit), mantém cadeia de custódia rigorosa e produz relatórios objetivos sobre *o que aconteceu* — sem emitir julgamentos sobre culpa ou inocência.

A **aplicação da lei** (law enforcement) é a atuação institucional da polícia, promotoria e sistema judicial para investigar crimes, prender suspeitos, processá-los e sentenciá-los. Envolve autoridade coercitiva do Estado, mandados judiciais, detenção e julgamento.

**Relação prática:** o analista de CSIRT faz forense técnica e entrega evidências (logs, hashes, capturas de memória, relatórios de sandbox como os do ANY.RUN) para que a aplicação da lei possa construir o caso legal. A forense *fundamenta* a investigação; a aplicação da lei *age* sobre ela.

---

### Questão 2 — O que é o Redline Stealer?

O **Redline Stealer** é um *infostealer* (ladrão de informações) comercializado como MaaS (Malware-as-a-Service) desde 2020 em fóruns clandestinos. É um dos stealers mais prevalentes globalmente.

**O que ele rouba:**
- Credenciais salvas em navegadores (Chrome, Firefox, Edge, Opera) — senhas, cookies, histórico
- Carteiras de criptomoeda (MetaMask, Exodus, Electrum, Coinbase)
- Dados de cartões de crédito armazenados no navegador
- Tokens de sessão de Discord, Telegram, Steam
- Arquivos de interesse no sistema (configurações, documentos)
- Informações do sistema: IP externo, hardware, versão do OS, software instalado, lista de processos

**Por que é difícil de detectar:**
- Usa empacotadores comerciais como **Themida** e **Netreactor** para evadir análise estática
- Binário de execução curta (segundos) — coleta e exfiltra rapidamente antes que EDR reaja
- Distribuído via phishing, cracks de software, loaders em jogos pirateados
- Infraestrutura C2 rotativa e uso de serviços legítimos (Telegram, Discord) para exfiltração

**Impacto nos dois casos analisados:**
- `gh2st.exe` (hash 4): config do Redline extraída pelo sandbox + MetaStealer detectado — dupla família de stealer em um mesmo binário
- `file1.exe` (hash 5): Redline puro, empacotado com InnoSetup para simular instalador legítimo

---

## Resumo do Laboratório

| Item | Resultado |
|---|---|
| Total de hashes analisados | 5 |
| Benignos | 1 (`Updreg.EXE`) |
| Suspeitos | 1 (`BACs_Payment2847.html` — phishing HTML) |
| Maliciosos | 3 (`wireframe.exe`, `gh2st.exe`, `file1.exe`) |
| Famílias de malware identificadas | AsyncRAT, Redline Stealer, MetaStealer |
| Ferramenta utilizada | ANY.RUN Sandbox (sandbox interativo online) |
| Framework de classificação | MITRE ATT&CK |

**Habilidades demonstradas:**
- Uso de sandbox de malware (ANY.RUN) para análise dinâmica segura
- Identificação de IOCs (Indicators of Compromise) via hash MD5
- Leitura e interpretação de árvore de processos e conexões de rede
- Mapeamento de comportamento malicioso para técnicas MITRE ATT&CK
- Diferenciação entre famílias de malware (RAT vs. Stealer)
- Compreensão de técnicas de evasão (Themida, Netreactor, process masquerading)
