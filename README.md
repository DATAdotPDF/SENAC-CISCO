# SENAC-CISCO Cybersecurity Course

This repository records my study projects from the SENAC RJ Cisco Cybersecurity course. Each branch keeps one project or one study collection with its own files, evidence, procedure, and limitations.

## Start here

| Branch | Project | What you can inspect first |
|---|---|---|
| [`projeto-lan-wan`](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-lan-wan) | LAN-WAN and security | Three offices, serial WAN, OSPF, DHCP, DNS, WEP, VLANs, SSH, port security, and ACLs. |
| [`projeto-copa-norte`](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-copa-norte) | Copa Norte LTDA | Two buildings, wired and wireless clients, DHCP, DNS, Web, WPA2, NAT/PAT, and simulated Internet. |
| [`projeto-acl`](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-acl) | ACL studies | Numbered and named standard IPv4 ACL exercises, the extended ACL activity, the three-router activity, and the one-router comparison. |
| [`projeto-netacad-estudos`](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-netacad-estudos) | NetAcad studies | 47 Packet Tracer activities and reference files collected during the course, plus documented firewall study exercises and a cryptography challenge. |
| [`master` → Cyber Threat Management](https://github.com/DATAdotPDF/SENAC-CISCO/tree/master) | Cyber Threat Management | Five labs: security policy (ACME Healthcare), personal ethics code, HIPAA compliance, Wireshark Telnet vs SSH, and incident response volatile data collection (Windows/Linux). |

Open the branch README before opening a `.pkt`, `.pka`, or `.pksz` file. The branch README explains the topology, addressing, configuration order, verification commands, evidence, and limits.

The ACL branch also contains the separate numbered ACL package at [Configurar-ACLs-IPv4-Padrao-Numeradas](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-acl/packet-tracer/Configurar-ACLs-IPv4-Padrao-Numeradas). It includes the original PKA, the completed PKA, an English README, and a Portuguese report.

It also contains the extended ACL package at [Configurar-ACL-Estendida](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-acl/packet-tracer/Configurar-ACL-Estendida), with numbered and named extended ACLs, the original and completed PKA files, an English README, and a Portuguese report.

The NetAcad branch also contains the [Configure a ZPF package](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-netacad-estudos/packet-tracer/NetAcad/PedroFerreira_2026-10-23_Configurar-ZPF-README.md), with the base PKA, completed PKA, English README, and Portuguese report.

It also contains the [cryptography challenge](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-netacad-estudos/criptografia/PedroFerreira_2026-10-28_Desafio-Criptografia): seven exercises on classical, symmetric and asymmetric encryption, hashes, HMAC, random numbers and digital signatures, solvable in JCrypTool and in the terminal. It has a Portuguese and an [English version](https://github.com/DATAdotPDF/SENAC-CISCO/tree/projeto-netacad-estudos/criptografia/PedroFerreira_2026-10-28_Desafio-Criptografia/en), each with its own files, answer checks and solutions.

## How the projects were produced

1. Read the assignment and separate its requirements from optional design choices.
2. Draw the logical topology and define the addressing table before configuring devices.
3. Build the devices and links in Cisco Packet Tracer.
4. Configure interfaces, routing, DHCP, DNS, Web, wireless access, and security controls in a repeatable order.
5. Test the expected paths with ICMP, DNS, HTTP, SSH, wireless association, and ACL counters.
6. Save the Packet Tracer file, reports, screenshots or maps, and command evidence.
7. Record limits such as simulated client counts, first-ping ARP delay, or differences between the written assignment and the supplied activity file.

## What each branch teaches

### LAN-WAN and security

The branch demonstrates a three-office routed network. It records OSPF area 0, serial addressing, DHCP and DNS services, Web servers, WEP association, department VLANs, SSH management, port security, and inter-network ACLs. The physical map uses the Brazilian locations as part of the explanation.

### Copa Norte LTDA

The branch demonstrates a small corporate network with two buildings. Building A uses DHCP. Building B uses static addressing. The project adds WPA2 Personal with AES, printers, DNS names, Web servers, NAT/PAT, and a simulated external provider.

### ACL studies

The branch keeps the standard and extended ACL activities separate. The three-router EIGRP version follows the numbered ACL DOCX. The one-router version follows the visual named ACL activity. The extended package follows the Task 4 PKA with numbered and named extended ACLs. The branch README explains why the topologies cannot be evaluated as the same scenario.

### NetAcad studies

The branch is an academic archive. It preserves source activity formats so the exercises can be reopened in Packet Tracer. New study deliverables use the `PedroFerreira_YYYY-MM-DD_Task-name` naming pattern. It is study material, not a production deployment.

### Cyber Threat Management

The folder lives on the `master` branch under `GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/`. It collects written labs from the cybersecurity management module.

**Lab 1 — Security Policy:** Develops an information security policy for the fictional ACME Healthcare company, covering vulnerability prioritisation, a password management policy, its step-by-step procedure, and a dissemination plan.

**Lab 2 — Ethics Code:** Defines a personal code of ethical conduct through four frameworks — utilitarian, rights-based, common good, and equity — applied to real security scenarios.

**Lab 3 — HIPAA Compliance:** Maps the five HIPAA Security Rule technical safeguard standards (§ 164.312), recommends concrete controls for a small dental practice, and compares HIPAA against PCI-DSS objectives.

**Lab 4 — Wireshark (8.1.14):** Captures and compares Telnet (plaintext, credentials exposed) against SSH (encrypted) traffic using Wireshark filters and stream analysis.

**Lab 5 — Incident Response:** Simulates a CSIRT first-response procedure to collect volatile system data (RAM, processes, network state, routing table, active sessions) before machine shutdown. Includes a PowerShell automation script and a real `report.txt` collected from the system, with full Linux ↔ Windows command mapping.

The [master branch README](https://github.com/DATAdotPDF/SENAC-CISCO/tree/master) has the full lab index, file structure, and a skills table for each lab.

## Repository structure

```text
README.md                         central course guide
packet-tracer/README.md           Packet Tracer project index
documentos/                       course requirements and written work
branches:
  projeto-lan-wan                LAN-WAN project
  projeto-copa-norte             Copa Norte project
  projeto-acl                    ACL project and comparison
  projeto-netacad-estudos        NetAcad study archive
master branch:
  GERENCIAMENTO DE AMEAÇAS CIBERNÉTICAS/   Cyber Threat Management labs
```

## File and branch conventions

- Branch names identify the project or study collection.
- Source Packet Tracer files keep the original course filename. New deliverables use `PedroFerreira_YYYY-MM-DD_Task-name`.
- Reports and evidence stay beside the project file they explain.
- Wi-Fi passwords and private tokens are not published.
- A study activity is marked as study material when it is not a production deployment.

## Course scope

These files are controlled simulations for study and assessment. The number of visible PCs does not equal the planned number of users. DHCP pools, address blocks, routing, and port planning are used to explain how a design can scale without adding every client to the file.

## Author

Pedro Dutra Ferreira

Cisco Cybersecurity Course

Senac RJ
