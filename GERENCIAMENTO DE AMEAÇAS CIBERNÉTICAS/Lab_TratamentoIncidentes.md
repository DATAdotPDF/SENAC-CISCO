# Laboratório — Tratamento de Incidentes (Lab 6.4.12)

**Aluno:** Pedro Ferreira  
**Curso:** SENAC — Cisco Cibersegurança  
**Data:** Dezembro de 2026  
**Referência:** NIST Special Publication 800-61r2 — Computer Security Incident Handling Guide

---

## Objetivos

Aplicar conhecimentos sobre procedimentos de tratamento de incidentes de segurança para formular perguntas pertinentes em cada estágio do processo de resposta a incidentes, considerando as características específicas de cada organização e do seu CSIRC.

---

## Contexto

A NIST SP 800-61r2 define quatro fases do ciclo de vida de resposta a incidentes:

1. **Preparação** — estabelecer capacidade de resposta antes que incidentes ocorram
2. **Detecção e Análise** — identificar e confirmar o incidente, determinar escopo e impacto
3. **Contenção, Erradicação e Recuperação** — limitar danos, eliminar a ameaça e restaurar operações
4. **Atividade Pós-Incidente** — aprender com o incidente e melhorar a postura de segurança

---

## Cenário 1 — Infestação de Worm com Agente DDoS

### Contexto do cenário

**Organização:** pequena empresa de investimento familiar  
**Porte:** 1 localização, menos de 100 funcionários  
**Modelo de resposta:** Diamond Model de manipulação de incidentes de segurança  
**Equipe:** pequena equipe de especialistas em segurança

**O incidente:** em uma manhã de terça-feira, um novo worm é lançado. Propaga-se via **mídia removível** e **compartilhamentos abertos do Windows**. Ao infectar um host, instala um **agente DDoS**. As assinaturas de antivírus levaram horas para ficar disponíveis; a organização já apresentava infecção generalizada quando foram lançadas.

---

### Preparação

> *Perguntas que a equipe deveria ter respondido ANTES do incidente:*

1. A organização possuía uma **política formal de uso de mídia removível** (pen drives, HDs externos)? Essa política estava sendo aplicada tecnicamente (bloqueio por GPO) ou apenas como orientação?

2. Havia um **plano de resposta a incidentes documentado**, com papéis, responsabilidades e procedimentos específicos para surtos de malware?

3. A solução de antivírus estava configurada para **atualização automática de assinaturas** com a menor latência possível, incluindo feeds de ameaças emergentes?

4. Os **compartilhamentos de rede Windows** seguiam o princípio do menor privilégio — somente usuários que precisavam de acesso tinham permissão de leitura/escrita?

5. A rede estava **segmentada** de forma que a propagação lateral fosse limitada (VLANs por departamento, firewalls internos)?

6. Existiam **backups regulares e isolados** dos sistemas críticos, testados e prontos para restauração?

7. A equipe de segurança possuía **playbooks documentados** para cenários de infecção por worm, incluindo critérios de isolamento e comunicação com a liderança?

8. O **Diamond Model** havia sido treinado pela equipe para correlacionar eventos — adversário, infraestrutura, capacidade e vítima — de forma que todos soubessem como aplicá-lo em campo?

---

### Detecção e Análise

> *Perguntas a fazer durante a identificação e confirmação do incidente:*

1. **Como o worm foi detectado inicialmente** — por um alerta de antivírus, por comportamento anômalo de rede detectado por IDS/IPS, ou por relato de um usuário?

2. Qual foi o **vetor inicial de entrada**: a mídia removível introduzida por qual funcionário, em qual estação de trabalho, em que horário?

3. Usando o **Diamond Model**, quais são os atributos conhecidos do adversário (origem, motivação), da infraestrutura (IPs de C2 do agente DDoS), da capacidade (técnicas de propagação) e da vítima (ativos afetados)?

4. Qual é o **escopo atual da infecção** — quantos hosts foram comprometidos, em quais segmentos de rede?

5. O **agente DDoS instalado já iniciou ataques externos**? Qual é o alvo, qual o volume de tráfego de saída, e a empresa já está sendo responsabilizada como origem do ataque?

6. Existem **Indicadores de Comprometimento (IoCs)** disponíveis da comunidade (hashes, domínios de C2, mutexes) que podem ser usados para varredura antes das assinaturas de AV ficarem disponíveis?

7. A **taxa de propagação** está aumentando, estabilizando ou diminuindo? Qual é a janela de tempo para contenção antes que todos os hosts sejam infectados?

8. O worm está modificando arquivos, exfiltrando dados ou apenas usando os hosts como zumbis de DDoS? Qual é o **impacto real sobre a confidencialidade e integridade dos dados**?

---

### Contenção, Erradicação e Recuperação

> *Perguntas para limitar o dano, eliminar a ameaça e restaurar as operações:*

1. Qual é a **estratégia de contenção** mais adequada para o porte da organização: isolamento total da rede, desconexão de segmentos específicos, ou bloqueio de compartilhamentos na camada de switch?

2. Os hosts infectados devem ser **desligados imediatamente** ou mantidos ligados para coleta de evidências forenses (imagem de memória RAM, conexões de rede ativas)?

3. Como **bloquear a propagação via compartilhamentos Windows** enquanto o worm ainda está ativo — desabilitar o serviço de compartilhamento, bloquear SMB na borda, ou ambos?

4. Todos os **dispositivos de mídia removível** presentes nas instalações foram identificados e colocados em quarentena para análise?

5. Após as assinaturas de AV ficarem disponíveis, como garantir que a **varredura centralizada** seja executada em todos os hosts antes de reconectá-los à rede?

6. Como verificar que os hosts "limpos" pelo AV **não reinstalaram o agente DDoS** de um compartilhamento ainda infectado?

7. Se o agente DDoS gerou tráfego de saída, **provedores de upstream ou terceiros** precisam ser notificados para limpar listas de bloqueio de IP?

8. Os **backups disponíveis** são anteriores ao início da infecção? Como confirmar que a imagem de restauração está limpa?

9. Qual é o **critério de retorno à operação normal** — varredura limpa em 100% dos hosts, monitoramento de rede por X horas, ou outro gatilho definido?

---

### Atividade Pós-Incidente

> *Perguntas para aprender com o incidente e prevenir recorrências:*

1. O **relatório de lições aprendidas** foi elaborado e compartilhado com a liderança? Quais controles preventivos teriam reduzido o impacto se já estivessem em vigor?

2. Como o **Diamond Model** ajudou — ou poderia ter ajudado mais — a correlacionar os quatro vértices (adversário, infraestrutura, capacidade, vítima) durante a resposta?

3. A política de **bloqueio de mídia removível** será implementada via GPO (Group Policy Object) em todos os hosts?

4. Deve-se implementar um **feed de threat intelligence** (como STIX/TAXII) que forneça IoCs antes das assinaturas de AV para reduzir o tempo de exposição em infecções zero-day?

5. O incidente deve ser **reportado a autoridades externas** (US-CERT, reguladores financeiros) ou a parceiros de negócios que possam ter sido afetados pelo tráfego DDoS gerado?

6. O plano de resposta a incidentes foi **atualizado** com as lições aprendidas, incluindo procedimentos específicos para worms de propagação lateral?

7. Qual foi o **custo total do incidente** — horas da equipe, downtime, restauração de sistemas — e como isso justifica investimentos adicionais em controles preventivos?

---

## Cenário 2 — Acesso Não Autorizado a Registros de Folha de Pagamento

### Contexto do cenário

**Organização:** hospital de médio porte com escritórios satélites  
**Porte:** dezenas de localizações, mais de 5.000 funcionários  
**Modelo de resposta:** CSIRC distribuído + equipe de coordenação central + MSSP 24×7  
**Modelos utilizados:** Kill Chain e banco de dados VERIS

**O incidente:** em uma quarta-feira à noite, segurança física recebe chamada de uma administradora de folha de pagamento que viu uma **pessoa desconhecida sair do escritório** correndo. A administradora havia deixado sua estação de trabalho **desbloqueada e sem supervisão por alguns minutos**, com o sistema de folha de pagamento logado na tela principal. Ao retornar, percebe que o **mouse parece ter sido movido**. A equipe de IR é acionada para adquirir evidências e determinar quais ações foram realizadas.

---

### Preparação

> *Perguntas que a organização deveria ter respondido ANTES do incidente:*

1. Existia uma **política de bloqueio automático de estação de trabalho** após inatividade (ex.: tela bloqueada em 5 minutos)? Estava sendo aplicada via GPO em todos os departamentos?

2. O sistema de **folha de pagamento possuía logs de auditoria** com registro granular de acessos: qual usuário fez login, quais registros foram visualizados, se houve exportação, impressão ou modificação?

3. As **câmeras de circuito fechado** cobriam o corredor, a entrada do escritório de folha de pagamento e as saídas do prédio? As gravações eram retidas por quanto tempo?

4. Os **crachás de acesso físico** (badging) registravam entradas e saídas de cada área restrita com timestamp? O escritório de folha de pagamento era área de acesso restrito?

5. A **equipe de folha de pagamento** havia recebido treinamento sobre bloqueio de estação de trabalho e sobre o procedimento para reportar acessos físicos suspeitos?

6. O **MSSP tinha visibilidade sobre o sistema de folha de pagamento** (logs de acesso, conexões de rede, tentativas de exportação de dados)?

7. O CSIRC distribuído possuía um **protocolo claro de acionamento** quando segurança física reportasse um incidente potencial envolvendo TI?

---

### Detecção e Análise

> *Perguntas durante a coleta e análise de evidências:*

1. Qual é o **timestamp exato** em que a administradora saiu da estação de trabalho versus o horário em que a pessoa desconhecida foi vista saindo do prédio?

2. Os **logs de auditoria do sistema de folha de pagamento** mostram alguma ação realizada durante a janela de ausência — visualização de registros, busca por nome, exportação, alteração de dados?

3. Usando o **Kill Chain**, em qual fase o adversário está: reconhecimento, intrusão, exploração, instalação de backdoor, ou só na fase de "Actions on Objectives" (acesso a dados)?

4. As **câmeras de segurança** capturaram imagens da pessoa desconhecida — rosto identificável, vestimenta, crachá de visitante, objeto carregado (pen drive, celular apontado para tela)?

5. Os **logs de acesso físico (badging)** mostram como a pessoa entrou no prédio e no andar — crachá de visitante, crachá de funcionário, tailgating?

6. O **MSSP detectou tráfego anômalo** saindo do sistema de folha de pagamento durante o período suspeito — uploads, conexões a endereços IP externos incomuns?

7. Houve evidência de **exfiltração física ou lógica de dados**: arquivos copiados para pen drive (logs de USB), screenshots, fotografias da tela, impressão de relatórios?

8. Quais **registros de funcionários** poderiam ter sido acessados — todos os 5.000 funcionários, apenas um departamento, apenas registros de executivos?

9. No **banco de dados VERIS**, como este evento seria categorizado — qual seria o Actor, a Action, o Asset afetado e o Attribute comprometido?

---

### Contenção, Erradicação e Recuperação

> *Perguntas para preservar evidências, limitar o dano e restaurar a confiança:*

1. A **estação de trabalho deve ser preservada como evidência** — mantida ligada para imagem forense de memória RAM, ou desligada para imagem de disco? Qual abordagem preserva melhor as evidências deste cenário?

2. Os **logs do sistema de folha de pagamento** foram exportados e preservados com **hash criptográfico** (SHA-256) para garantir integridade como evidência?

3. O **acesso remoto ao sistema de folha de pagamento** deve ser suspenso temporariamente enquanto a investigação está em andamento?

4. Se dados foram comprometidos, quais são as obrigações legais de **notificação aos funcionários** cujos dados podem ter sido expostos?

5. Dependendo dos dados acessados, o incidente pode configurar **violação regulatória** — HIPAA (dados de funcionários de hospital), LGPD no contexto brasileiro, ou outras normas aplicáveis?

6. As **credenciais de acesso ao sistema de folha de pagamento** de todos os usuários devem ser redefinidas, ou apenas da administradora envolvida?

7. Como a equipe de coordenação CSIRC vai **comunicar o incidente** para as dezenas de localizações sem criar pânico desnecessário ou comprometer a investigação?

8. Deve-se envolver **autoridades policiais** dada a natureza da intrusão física? Quais evidências (imagens de câmera, logs de badging, imagem forense) precisam ser preservadas seguindo cadeia de custódia para eventual processo legal?

---

### Atividade Pós-Incidente

> *Perguntas para aprender com o incidente e fortalecer os controles:*

1. O **relatório VERIS** foi preenchido completamente — Actor (externo, desconhecido), Action (acesso físico não autorizado), Asset (servidor/workstation de RH), Attribute (confidencialidade de dados de funcionários)?

2. Como o **Kill Chain** do adversário foi mapeado retroativamente — quais fases passaram despercebidas e quais controles existentes detectaram a atividade?

3. A política de **bloqueio automático de estação de trabalho** (screen lock timeout) será implementada imediatamente via GPO em todas as localizações?

4. As **câmeras de segurança** e os **logs de badging** foram suficientes para identificar o invasor? Que melhorias no sistema de segurança física são necessárias?

5. O MSSP receberá **informações do incidente** (IoCs, TTPs observadas) para atualizar suas regras de detecção e melhorar o monitoramento 24×7?

6. O modelo **CSIRC distribuído** funcionou adequadamente — a comunicação entre segurança física, TI e a equipe de coordenação foi ágil o suficiente?

7. Qual foi o **tempo de detecção** (a administradora reportou imediatamente) e o **tempo de resposta** da equipe de IR — esses tempos estão dentro dos SLOs definidos?

8. O incidente revela necessidade de **treinamento adicional** de conscientização em segurança para todos os funcionários, com foco em tailgating, desbloqueio de estações e reporte imediato de comportamentos suspeitos?

---

## Comparação dos Cenários

| Critério | Cenário 1 — Worm/DDoS | Cenário 2 — Acesso Não Autorizado |
|---|---|---|
| **Tipo de ameaça** | Malware (worm + agente DDoS) | Intrusão física + acesso lógico |
| **Vetor** | Mídia removível / compartilhamentos SMB | Acesso físico a estação desbloqueada |
| **Escopo** | Toda a rede (<100 hosts) | Um sistema específico (folha de pagamento) |
| **Urgência de contenção** | Alta — worm se propaga ativamente | Média — evento já ocorreu, dados podem estar expostos |
| **Modelo usado** | Diamond Model | Kill Chain + VERIS |
| **Evidências primárias** | Logs de rede, imagens de host, IoCs de AV | Logs de auditoria, câmeras, badging, forense de endpoint |
| **Notificação externa** | Possível (ataque DDoS a terceiros) | Provável (violação de dados de funcionários, HIPAA/LGPD) |
| **Foco pós-incidente** | Controles técnicos (GPO, segmentação, threat intel) | Controles físicos + políticas de bloqueio + treinamento |

---

## Referências

- NIST SP 800-61r2 — Computer Security Incident Handling Guide (https://csrc.nist.gov/publications/detail/sp/800-61/rev-2/final)
- MITRE ATT&CK — Enterprise Matrix (https://attack.mitre.org)
- VERIS Community Database (https://verisframework.org)
- Lockheed Martin — Cyber Kill Chain (https://www.lockheedmartin.com/en-us/capabilities/cyber/cyber-kill-chain.html)
- Diamond Model of Intrusion Analysis — Caltagirone, Pendergast, Betz (2013)
