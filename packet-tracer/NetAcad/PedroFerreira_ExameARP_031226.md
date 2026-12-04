# Exame da Tabela ARP

**Autor:** Pedro Dutra Ferreira  
**Data:** 2026-12-03  
**Arquivo:** `Exame da Tabela ARP.pka`

---

## Tabela de Endereçamento (verificada via MCP)

| Dispositivo | Interface | Endereço IP | Endereço MAC | Porta Switch |
|---|---|---|---|---|
| Router0 | Gi0/0 | 10.10.10.1/24 | 0001.6458.2501 | Switch0 Gi0/1 |
| Router0 | S0/0/0 | 192.168.0.1/24 | N/D | — |
| Router1 | Gi0/0 | 172.16.31.1/24 | 00E0.F7B1.8901 | Switch1 Gi0/1 |
| Router1 | S0/0/0 | 192.168.0.2/24 | N/D | — |
| 10.10.10.2 | Wireless | 10.10.10.2 | 0060.2F84.4AB6 | Switch0 Fa0/2 |
| 10.10.10.3 | Wireless | 10.10.10.3 | 0060.4706.572B | Switch0 Fa0/2 |
| 172.16.31.2 | F0 | 172.16.31.2 | 000C.85CC.1DA7 | Switch1 Fa0/1 |
| 172.16.31.3 | F0 | 172.16.31.3 | 0060.7036.2849 | Switch1 Fa0/2 |
| 172.16.31.4 | G0 | 172.16.31.4 | 0002.1640.8D75 | Switch1 Fa0/3 |

---

## Parte 1 — Examinar uma Requisição ARP

### Etapa 1 — Gerar requisição ARP (ping de 172.16.31.2 para 172.16.31.3)

**d. Endereço MAC de destino da PDU ARP broadcast:**  
`FFFF.FFFF.FFFF` — endereço broadcast Ethernet. Não está na tabela de endereçamento (que lista apenas MACs unicast de dispositivos individuais).

**e. Quantas cópias da PDU o Switch1 fez?**  
**3 cópias** — flooding em todas as portas exceto a de origem (Fa0/1): envia para Fa0/2, Fa0/3 e Gi0/1.  
**IP do dispositivo que aceitou:** `172.16.31.3`

**f. O que aconteceu com os MACs de origem e destino na resposta ARP?**  
Os endereços **inverteram**: o MAC de 172.16.31.3 (`0060.7036.2849`) tornou-se a origem; o MAC de 172.16.31.2 (`000C.85CC.1DA7`) tornou-se o destino. A resposta ARP é unicast, dirigida ao solicitante.

**g. Quantas cópias o switch fez durante a resposta ARP?**  
**1 cópia** — a resposta ARP é unicast; o switch conhece a porta de destino e encaminha diretamente sem flooding.

### Etapa 2 — Examinar a tabela ARP

**a. Os MACs de origem e destino estão alinhados aos IPs no pacote ICMP?**  
Sim. IP 172.16.31.2 ↔ MAC `000C.85CC.1DA7`; IP 172.16.31.3 ↔ MAC `0060.7036.2849`.

**c. A qual endereço IP corresponde a entrada ARP após o ping?**  
`172.16.31.3` — o host que respondeu ao ARP.

**Em geral, quando um dispositivo envia requisição ARP?**  
Quando precisa comunicar com um host na mesma rede local e não possui o endereço MAC correspondente em sua tabela ARP (ou a entrada expirou).

---

## Parte 2 — Tabela de Endereços MAC do Switch

### Etapa 1 — Gerar tráfego adicional

**c. Quantas respostas no ping 172.16.31.4 e ping 10.10.10.3?**  
4 enviadas / 4 recebidas (100%) em ambos os pings.

### Etapa 2 — Examinar a tabela MAC

**a. Switch1 `show mac-address-table` corresponde à tabela?**

```
Fa0/1   000c.85cc.1da7   DYNAMIC   (172.16.31.2) ✓
Fa0/3   0002.1640.8d75   DYNAMIC   (172.16.31.4) ✓
Gi0/1   00e0.f7b1.8901   DYNAMIC   (Router1)     ✓
```

Sim, as entradas ativas correspondem. A entrada de 172.16.31.3 pode não aparecer se não houver tráfego recente (entrada expirada).

**b. Switch0 `show mac-address-table` corresponde?**

```
Gi0/1   0001.6458.2501   DYNAMIC   (Router0)      ✓
Fa0/2   0060.2f84.4ab6   DYNAMIC   (10.10.10.2)   ✓
Fa0/2   0060.4706.572b   DYNAMIC   (10.10.10.3)   ✓
```

**Por que dois MACs estão na mesma porta (Fa0/2)?**  
Porque o Access Point está conectado à Fa0/2, e ambos os laptops se conectam a ele via Wi-Fi. O switch enxerga ambos os MACs chegando pela mesma porta física.

---

## Parte 3 — Comunicações Remotas (ARP entre redes diferentes)

### Etapa 1 — Gerar tráfego ARP para host remoto (ping 10.10.10.1)

**c. Qual IP aparece na nova entrada ARP após `ping 10.10.10.1`?**  
`172.16.31.1` (gateway padrão = Router1 Gi0/0) — **não** 10.10.10.1. Para hosts remotos, o PC faz ARP do gateway, não do destino final.

**e. Quantas PDUs são exibidas no modo Simulação?**  
**2 PDUs**: uma ARP request e uma ICMP (ping).

**f. Qual é o endereço IP destino da requisição ARP?**  
`172.16.31.1` — o gateway padrão do PC 172.16.31.2.

**g. Por que o destino ARP não é 10.10.10.1?**  
Porque 10.10.10.1 está em **outra rede** (10.10.10.0/24). ARP só funciona dentro da mesma sub-rede. O PC detecta que o destino é remoto (via máscara de sub-rede) e resolve apenas o MAC do seu gateway padrão para encaminhar o pacote ao roteador.

### Etapa 2 — Tabela ARP do Router1

**b. Quantos endereços MAC há na tabela `show mac-address-table` do Router1?**  
**0** — roteadores **não possuem** tabela de endereços MAC. Essa é uma função exclusiva de switches (Camada 2). Roteadores utilizam tabelas de roteamento e tabelas ARP.

**c. Existe uma entrada para 172.16.31.2 no `show arp` do Router1?**  
**Sim:** `172.16.31.2 → 000C.85CC.1DA7` (aprendida dinamicamente, Age 0).

**O que acontece com o primeiro ping quando o roteador precisa fazer ARP?**  
O **primeiro ping falha** (`Request timed out`) — enquanto o roteador processa a requisição ARP para descobrir o MAC do destino, o pacote ICMP inicial é descartado. Os pings seguintes têm sucesso pois o MAC já está na tabela ARP.

---

## Verificação via MCP (Packet Tracer MCP Bridge)

As tabelas abaixo foram lidas diretamente do Packet Tracer via MCP em 2026-12-03.

**Router0 `show arp`:**
```
Internet  10.10.10.1   -   0001.6458.2501   ARPA   GigabitEthernet0/0
Internet  10.10.10.2   0   0060.2F84.4AB6   ARPA   GigabitEthernet0/0
```

**Router1 `show arp`:**
```
Internet  172.16.31.1   -   00E0.F7B1.8901   ARPA   GigabitEthernet0/0
Internet  172.16.31.2   0   000C.85CC.1DA7   ARPA   GigabitEthernet0/0
```

**PC 172.16.31.2 `arp -a`:**
```
172.16.31.1   00e0.f7b1.8901   dynamic
```

> Nota: O link Serial (192.168.0.x) não aparece em nenhuma tabela ARP porque ARP é exclusivo de redes Ethernet/IEEE 802. Links seriais são ponto-a-ponto e não utilizam endereços MAC.
