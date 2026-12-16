# Cyber Threat Management — SENAC RJ Cisco Cybersecurity

This branch is the Cyber Threat Management module of the SENAC RJ Cisco Cybersecurity course. It collects written labs, incident response simulations, policy documents, and compliance analyses produced during the security management unit.

The other course projects live in their own branches. The [central course README](https://github.com/DATAdotPDF/SENAC-CISCO/tree/senac-cisco-ciberseguranca) describes the full repository structure and links every branch.

---

## What this branch covers

The cybersecurity management module shifts from configuring routers and switches to defending organisations. The work here covers security policy, ethical frameworks, compliance requirements, incident response procedures, network monitoring, and evidence collection. Each lab follows a written scenario and produces a documented deliverable.

---

## Labs completed

### Lab 1 — Information Security Policy (ACME Healthcare)

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Lab_PolíticasSegurançaCibernética_ACME.md`

A fictional healthcare company (ACME) suffered a data breach. The lab asks for a complete information security policy addressing the incident.

Deliverables:
- Vulnerability prioritisation ranking for the exposed assets.
- Written password management policy with complexity, rotation, and storage requirements.
- Step-by-step implementation procedure for deploying the policy across the company.
- Dissemination plan covering training, communication, and compliance verification.

Skills demonstrated: security policy authoring, risk prioritisation, regulatory framing, written technical documentation.

---

### Lab 2 — Personal Code of Ethical Conduct

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Lab_CódigoPessoalCondutaÉtica.md`

Security professionals operate with privileged access to systems, data, and networks. This lab defines a personal code of ethical conduct through four ethical frameworks applied to cybersecurity scenarios.

Deliverables:
- Utilitarian analysis of a security decision with competing stakeholder interests.
- Rights-based framework applied to data privacy and user consent.
- Common good analysis for an organisation-wide security control.
- Equity framework addressing unequal access to security protections.

Skills demonstrated: applied ethics, professional conduct standards, decision-making frameworks, security governance.

---

### Lab 3 — HIPAA Technical Safeguards Compliance (Dental Practice)

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Lab_MedidasSegurançaConformidadeHIPAA.md`

A dentist opening a new practice needs guidance on US HIPAA Security Rule compliance (45 CFR Part 164). The lab maps the five technical safeguard standards to concrete technical controls appropriate for a small healthcare setting.

Deliverables:
- Analysis of the five HIPAA technical safeguard standards (§ 164.312): access control, audit controls, integrity, authentication, and transmission security.
- Required vs addressable implementation specification table.
- Specific control recommendations: MFA, AES-256 encryption at rest and in transit, audit log retention, automatic session lock, and certificate-based email encryption.
- Comparison of HIPAA requirements against PCI-DSS objectives to show regulatory overlap and differences.

Skills demonstrated: regulatory compliance, healthcare data security, control mapping, technical writing for a non-technical audience.

---

### Lab 4 — Wireshark: Telnet vs SSH Traffic Analysis (8.1.14)

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Docs/`

A network packet capture exercise using Wireshark to compare plaintext Telnet traffic against encrypted SSH traffic. The lab captures both sessions, identifies credential exposure in Telnet, and confirms the absence of readable payload in SSH.

Skills demonstrated: packet capture and analysis, protocol inspection, cleartext credential risk identification, Wireshark filtering.

---

### Lab 5 — Incident Response: System Information Collection

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Lab_ColetaInformacoesPosiIncidente.md`

A CSIRT (*Computer Security Incident Response Team*) scenario where the first responder must collect volatile system data before shutting down a potentially compromised machine. Data in RAM disappears on shutdown, making immediate collection critical.

The lab adapts the original Linux-based Cisco CyberOps exercise to Windows 11 (PowerShell). Every command is paired with its Linux equivalent.

Deliverables:
- PowerShell script ([`coleta_sistema_incidente.ps1`](GERENCIAMENTO%20DE%20AMEAÇAS%20CIBERNÉTICAS/coleta_sistema_incidente.ps1)) that automates the full collection sequence and writes `report.txt`.
- Real `report.txt` generated from the system at incident time (included in the branch).
- Written analysis of each collection step with Linux ↔ Windows command mapping.
- Log analysis section: Windows Event Log equivalents of `auth.log`, `btmp`, and `wtmp`.

| Linux command | Windows equivalent | What it captures |
|---|---|---|
| `uname -a` | `Get-CimInstance Win32_OperatingSystem` | OS version, kernel, architecture |
| `ifconfig -a` | `ipconfig /all` + `Get-NetAdapter` | All network interfaces and IP config |
| `netstat -ano` | `netstat -ano` | Active connections and listening ports |
| `ps axu` | `Get-Process` | Running processes with CPU and memory |
| `route -n` | `route print` | Routing table |
| `/var/log/auth.log` | Event Log Security, ID 4624/4625 | Successful and failed logons |
| `/var/log/btmp` | Event Log Security, ID 4625 | Failed logon attempts |
| `/var/log/wtmp` | `query session` | Active sessions |

Skills demonstrated: incident response, volatile data collection, Windows forensics, log analysis, PowerShell scripting, Linux-to-Windows command translation.

---

### Lab 6 — Attack Analysis: ANY.RUN + MITRE ATT&CK (6.3.5)

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Lab_AnáliseAtaques.md`

A CSIRT analyst receives five MD5 hashes and must classify each one as benign, suspicious, or malicious using the ANY.RUN interactive sandbox. For each confirmed malicious file, the lab extracts the process tree, network behaviour, and MITRE ATT&CK technique mapping.

The lab adapts the original Linux scenario to Windows by using ANY.RUN (online malware sandbox) instead of a local VM — producing the same analytical output without the risk of executing live malware locally.

Deliverables:
- Classification table for all five MD5 hashes with verdict, filename, and malware family.
- Process trees for three malicious samples: wireframe.exe, gh2st.exe, and file1.exe.
- Key Findings panels (malware families, process/signature/MITRE counts) for each sample.
- MITRE ATT&CK technique tables mapped for AsyncRAT and Redline Stealer.
- Written reflection on the difference between digital forensics and law enforcement.
- Technical description of Redline Stealer: capabilities, evasion techniques, and distribution methods.

| Hash | Verdict | File | Malware Family |
|---|---|---|---|
| `2fd03624...` | Malicious | wireframe.exe | AsyncRAT — Remote Access Trojan |
| `c419df63...` | Benign | Updreg.EXE | No threats detected |
| `3acf52e5...` | Suspicious | BACs_Payment2847.html | Phishing (obfuscated JS) |
| `766b7746...` | Malicious | gh2st.exe | Redline Stealer + MetaStealer |
| `422a6ca2...` | Malicious | file1.exe | Redline Stealer |

Skills demonstrated: malware analysis (dynamic sandbox), IOC classification, process tree analysis, MITRE ATT&CK framework mapping, threat intelligence, Redline Stealer and AsyncRAT behaviour, evasion technique identification (Themida, Netreactor, process masquerading).

---

### Lab 7 — Incident Handling: NIST 800-61r2 Scenarios (6.4.12)

**Folder:** `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/Lab_TratamentoIncidentes.md`

Two incident response scenarios requiring the analyst to formulate the right questions at each phase of the NIST SP 800-61r2 incident lifecycle — Preparation, Detection & Analysis, Containment/Eradication/Recovery, and Post-Incident Activity.

**Scenario 1 — Worm + DDoS agent (small investment firm, <100 employees):** a worm spreads through removable media and Windows open shares, installing a DDoS agent on each host. AV signatures are unavailable for hours. The team applies the Diamond Model of intrusion analysis. Questions cover: removable media policy enforcement, network segmentation, IoC-based detection before AV signatures, containment strategy without shutting down evidence, verification that all hosts are clean before reconnection, and DDoS traffic notification to upstream providers.

**Scenario 2 — Unauthorised payroll access (medium hospital, 5000+ employees, distributed CSIRC + MSSP):** an unknown person accesses an unlocked workstation with the payroll system open. Questions cover: audit log granularity, physical badge and CCTV evidence, Kill Chain phase identification, VERIS database classification (Actor/Action/Asset/Attribute), MSSP alerting, forensic preservation order (RAM image vs disk image), legal notification obligations under HIPAA/LGPD, and law enforcement referral with chain-of-custody requirements.

Skills demonstrated: NIST 800-61r2 lifecycle application, Diamond Model analysis, Cyber Kill Chain mapping, VERIS incident classification, physical security and IT integration, forensic evidence preservation, regulatory notification (HIPAA/LGPD), distributed CSIRC coordination, MSSP integration.

---

## Packet Tracer activities

The `Packet Tracer/NetAcad/` folder contains the NetAcad guided activities completed during the course. These are `.pka` and `.pkt` files for configuring and verifying Cisco device behavior inside the simulator.

| Activity | Topic |
|---|---|
| Navegue no IOS | IOS CLI navigation, help, and modes |
| Usando comandos Show do Cisco IOS | `show` commands for interface, routing, and device state |
| Implementação da conectividade básica | Switch and PC basic connectivity |
| Configuração do SSH | SSHv2, RSA keys, VTY access control |
| Solucionar problemas de gateway padrão | Default gateway troubleshooting |
| Use ICMP para testar e corrigir a conectividade de rede | ICMP, ping, traceroute |
| Comunicações TCP e UDP | TCP/UDP protocol behavior and port identification |
| Use comandos de diagnóstico | Packet Tracer diagnostic command set |

---

## Course certificates

The `CERTIFICADOS/` folder holds the completion certificates for the SENAC and Cisco modules covered during the course.

---

## Repository structure

```
master branch
├── GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/
│   ├── Lab_PolíticasSegurançaCibernética_ACME.md
│   ├── Lab_CódigoPessoalCondutaÉtica.md
│   ├── Lab_MedidasSegurançaConformidadeHIPAA.md
│   ├── Lab_ColetaInformacoesPosiIncidente.md
│   ├── Lab_AnáliseAtaques.md
│   ├── Lab_TratamentoIncidentes.md
│   ├── coleta_sistema_incidente.ps1
│   ├── report.txt
│   └── Docs/
├── Packet Tracer/
│   └── NetAcad/           (guided .pka and .pkt activities)
├── CERTIFICADOS/
├── DOCUMENTOS/
├── CODEX/
├── IMG/
└── VIDEOS/
```

---

## Skills highlighted for recruiters

| Area | Evidence in this branch |
|---|---|
| **Incident Response** | Lab 5 — volatile data collection, CSIRT procedure, Windows forensics |
| **Malware Analysis** | Lab 6 — ANY.RUN sandbox, IOC classification, process trees, AsyncRAT + Redline Stealer |
| **MITRE ATT&CK** | Lab 6 — technique mapping for two malware families (T1059, T1055, T1555, T1005…) |
| **Threat Intelligence** | Lab 6 — MaaS stealer identification, evasion technique analysis (Themida, Netreactor) |
| **Incident Handling** | Lab 7 — NIST 800-61r2 lifecycle, Diamond Model, Kill Chain, VERIS, MSSP integration |
| **Security Policy** | Lab 1 — written policy, risk ranking, dissemination plan |
| **Regulatory Compliance** | Lab 3 — HIPAA § 164.312 mapping, PCI-DSS comparison |
| **Network Monitoring** | Lab 4 — Wireshark, Telnet vs SSH, credential exposure |
| **Scripting** | PowerShell automation (`coleta_sistema_incidente.ps1`) |
| **Linux & Windows CLI** | Command equivalence demonstrated in Lab 5 |
| **Ethics** | Lab 2 — four ethical frameworks applied to security decisions |
| **Cisco IOS** | Packet Tracer activities: SSH, ICMP, show commands, gateway troubleshooting |

The practical network projects (LAN-WAN, ACLs, Copa Norte) are in their own branches. See the [central README](https://github.com/DATAdotPDF/SENAC-CISCO/tree/senac-cisco-ciberseguranca) for the full course scope.

---

## Author

Pedro Dutra Ferreira  
Cisco Cybersecurity Course  
Senac RJ
