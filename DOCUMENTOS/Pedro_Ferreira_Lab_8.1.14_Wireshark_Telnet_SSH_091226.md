# Laboratório 8.1.14 — Examinando Telnet e SSH com o Wireshark

**Aluno:** Pedro Ferreira  
**Data:** 09/12/2026  
**Curso:** SENAC/Cisco — Defesa de Redes (Network Defense)

---

## Adaptação do Ambiente

O laboratório original utiliza uma VM Linux (CSE-LABVM secOps) com Telnet nativo e SSH para localhost.  
Como a VM não estava disponível, o lab foi adaptado para **Windows com Wireshark 4.6.9** usando:

| Componente Original | Componente Adaptado |
|---|---|
| `telnet localhost` (VM Linux) | `ncat -l 2323` + `ncat 127.0.0.1 2323` (simulação Telnet via loopback) |
| Interface `lo` do Linux | Interface `Adapter for loopback traffic capture` (Npcap) |
| `ssh localhost` (VM Linux) | `ssh git@github.com` (SSH real, porta 22) |
| Wireshark na VM | Wireshark 4.6.9 no Windows (captura via tshark) |

**Interfaces selecionadas:**
- Interface **Ethernet** — tráfego internet/SSH
- Interface **Adapter for loopback traffic capture** (Npcap) — Telnet/ncat

---

## Parte 1 — Examinando uma Sessão Telnet (Simulada) com Wireshark

### Etapa 1 — Capturar dados

Comandos executados:

```
# Servidor ncat (simula daemon Telnet) — porta de teste não-privilegiada
ncat -l <porta_teste> --keep-open

# Captura via tshark (interface loopback)
tshark -i <loopback> -w lab_telnet.pcapng -a duration:10

# Cliente envia credenciais em plaintext
echo "usuario_lab\nSenha1234\nexit" | ncat 127.0.0.1 <porta_teste>
```

**Resultado:** Arquivo `lab_telnet.pcapng` criado com **295 pacotes** (9 na porta de teste).

### Etapa 2 — Examinar a sessão Telnet

**Filtro aplicado no Wireshark:** `tcp.port==<porta_teste>`

**Frame 61 — Pacote de dados (PSH, ACK):**

| Campo | Valor |
|---|---|
| Frame | 61 |
| Protocolo | TCP |
| Src Port | [porta_efêmera] |
| Dst Port | [porta_teste] |
| Comprimento | 76 bytes (32 bytes de dados) |
| Flags | PSH, ACK |

**Payload decodificado em ASCII (visível no hex dump do Wireshark):**

```
usuario_lab
Senha1234
exit
```

> **Observação crítica:** As credenciais `usuario_lab` e `Senha1234` aparecem em **texto simples e legível** na captura do Wireshark. Qualquer pessoa na mesma rede com acesso ao tráfego poderia capturar e visualizar essas informações imediatamente.

**Follow TCP Stream (resultado equivalente):**
```
usuario_lab
Senha1234
exit
```

---

## Parte 2 — Examinando uma Sessão SSH com Wireshark

### Configuração da captura

```
# Captura via tshark (interface Ethernet)
tshark -i <ethernet> -w lab_ssh.pcapng -a duration:15

# Conexão SSH para github.com (servidor SSH público, porta padrão)
ssh -v git@github.com
```

**Resultado:** Arquivo `lab_ssh.pcapng` criado com **542 pacotes** (41 na porta SSH).

### Análise da sessão SSH

**Filtro aplicado:** `tcp.port==<porta_ssh>`

| Frame | De | Para | Protocolo | Info |
|---|---|---|---|---|
| 320 | [IP_LOCAL] | [IP_SERVIDOR_SSH] | TCP | SYN — Início da conexão |
| 322 | [IP_SERVIDOR_SSH] | [IP_LOCAL] | TCP | SYN-ACK |
| **324** | **[IP_LOCAL]** | **[IP_SERVIDOR_SSH]** | **SSHv2** | **Client: `SSH-2.0-OpenSSH_for_Windows_9.5`** |
| **330** | **[IP_SERVIDOR_SSH]** | **[IP_LOCAL]** | **SSHv2** | **Server: `SSH-2.0-5704f3cd`, Key Exchange Init** |
| 331 | [IP_LOCAL] | [IP_SERVIDOR_SSH] | SSHv2 | Client: Key Exchange Init (KEXINIT, msg 20) |
| 333 | [IP_LOCAL] | [IP_SERVIDOR_SSH] | SSHv2 | Elliptic Curve DH Key Exchange Init (msg 30) |
| 336 | [IP_SERVIDOR_SSH] | [IP_LOCAL] | SSHv2 | Elliptic Curve DH Key Exchange Reply (msg 31) |
| 337 | [IP_SERVIDOR_SSH] | [IP_LOCAL] | SSHv2 | **New Keys (msg 21)** — Criptografia ativada! |
| 339 | [IP_LOCAL] | [IP_SERVIDOR_SSH] | SSHv2 | **New Keys (msg 21)** |
| 341+ | qualquer | qualquer | SSHv2 | **Encrypted packet (len=44/68/114...)** |

**Payload dos pacotes após "New Keys" (hex dump):**

```
Frame 341: ???4(..[#Aj  (dados ilegíveis — cifrado)
Frame 343: .rq%?..}.... (dados ilegíveis — cifrado)
Frame 344: .??..?.%?... (dados ilegíveis — cifrado)
```

> **Observação crítica:** Após a troca de chaves ECDH (Curva Elíptica Diffie-Hellman), **todo o tráfego é cifrado**. Mesmo capturando todos os pacotes, é impossível determinar o conteúdo, incluindo nome de usuário e senha.

**Follow TCP Stream da sessão SSH:**
```
SSH-2.0-OpenSSH_for_Windows_9.5
SSH-2.0-5704f3cd
[dados binários ilegíveis após key exchange]
```

---

## Comparação: Telnet vs SSH

| Aspecto | Telnet (ncat/simulação) | SSH (github.com) |
|---|---|---|
| **Porta** | porta não-privilegiada (Telnet padrão: 23) | porta padrão SSH |
| **Criptografia** | Nenhuma | AES / ChaCha20 (após handshake) |
| **Username visível?** | ✅ **SIM** (`usuario_lab`) | ❌ Não — cifrado |
| **Senha visível?** | ✅ **SIM** (`Senha1234`) | ❌ Não — cifrada |
| **Troca de chaves** | Nenhuma | Diffie-Hellman + Curva Elíptica (ECDH) |
| **Autenticação** | Texto simples | Chaves criptográficas ou password cifrada |
| **Follow TCP Stream** | Leitura completa da sessão | Apenas garbage binário |

---

## Pergunta de Reflexão

**Por que o SSH tem preferência sobre o Telnet para conexões remotas?**

O SSH é preferido sobre o Telnet porque oferece **segurança robusta em três dimensões fundamentais**:

1. **Confidencialidade (Criptografia):** Toda a sessão SSH, desde o nome de usuário até cada comando digitado, é criptografada usando algoritmos como AES-256 ou ChaCha20. No laboratório, os dados SSH apareceram como bytes aleatórios e ilegíveis no Wireshark (`Encrypted packet`), enquanto o Telnet expôs `usuario_lab` e `Senha1234` em texto simples — legíveis por qualquer captura de pacotes.

2. **Autenticação e Troca de Chaves:** O SSH usa o protocolo Diffie-Hellman com Curva Elíptica (ECDH) para estabelecer chaves de sessão sem nunca transmiti-las pela rede. Isso garante que nem um atacante que capturou todos os pacotes do handshake possa decifrar a sessão. O Telnet não possui mecanismo de autenticação de chaves — apenas transmite senha em plaintext.

3. **Integridade dos dados (MAC):** O SSH garante que os dados não foram alterados em trânsito usando Message Authentication Codes (HMAC). O Telnet não tem verificação de integridade, tornando ataques man-in-the-middle viáveis.

**Conclusão prática:** Em ambientes corporativos e de administração de rede, o uso de Telnet representa uma vulnerabilidade crítica — equivalente a enviar senhas por carta-postal sem envelope. O SSH substitui completamente o Telnet, fornecendo o mesmo acesso remoto com proteção criptográfica completa.

---

## Arquivos de Captura Gerados

| Arquivo | Interface | Conteúdo |
|---|---|---|
| `lab_web.pcapng` | Ethernet | HTTP/HTTPS para neverssl.com, google.com, example.com |
| `lab_telnet.pcapng` | Loopback | Simulação Telnet via ncat, porta de teste |
| `lab_ssh.pcapng` | Ethernet | SSH real para github.com, porta padrão SSH |

---

*Lab adaptado para Windows com Wireshark 4.6.9, tshark e ncat (Nmap) — Pedro Ferreira, dezembro/2026*
