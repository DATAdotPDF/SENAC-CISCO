# Laboratório — Desenvolver Políticas e Procedimentos de Segurança Cibernética

**Aluno:** Pedro Ferreira  
**Curso:** SENAC — Cisco Cibersegurança  
**Data:** Dezembro de 2026  

---

## Parte 1 — Revisão do Cenário

### Contexto

A **ACME Healthcare** é uma empresa de serviços de saúde com mais de 25 instalações médicas. Após múltiplas violações de dados nos últimos cinco anos — com impacto financeiro e reputacional significativo — o novo CISO contratou uma equipe independente de penetração para realizar uma auditoria completa.

A auditoria revelou **15 vulnerabilidades** distribuídas em áreas críticas: gerenciamento de identidade e acesso, criptografia, monitoramento, controle de dispositivos e gestão de patches.

### Diferença entre Política, Padrão, Diretriz e Procedimento

| Tipo | Definição | Exemplo aplicado ao cenário |
|------|-----------|----------------------------|
| **Política** | Declaração de alto nível que define o que deve ser feito e por quê | "Senhas de todos os sistemas devem atender aos requisitos mínimos de complexidade" |
| **Padrão** | Define métricas e requisitos específicos que suportam a política | "Senhas devem ter no mínimo 12 caracteres, incluir maiúsculas, minúsculas, números e símbolos" |
| **Diretriz** | Recomendação de melhores práticas (não obrigatória) | "Recomenda-se o uso de frases longas e memoráveis como base para senhas" |
| **Procedimento** | Instruções passo a passo para executar uma tarefa | "Para criar uma nova senha: acesse o painel X, clique em 'Alterar senha'..." |

As **políticas** são atualizadas com menos frequência (ciclos anuais ou bienais), enquanto os **procedimentos** são atualizados continuamente conforme a tecnologia evolui.

---

## Parte 2 — Revisão e Priorização das Descobertas de Auditoria

### Critérios de Priorização

A priorização foi baseada em:
1. **Impacto potencial** sobre dados de saúde (PHI — Protected Health Information, regulados pela HIPAA)
2. **Facilidade de exploração** por agentes maliciosos
3. **Abrangência** — quantos sistemas/usuários são afetados
4. **Histórico de violações** documentado na empresa

### Tabela de Classificação de Vulnerabilidades (Top 5)

| Rank | # Auditoria | Vulnerabilidade | Política Recomendada | Justificativa |
|------|-------------|-----------------|----------------------|---------------|
| **1** | 4 e 5 | 40% das senhas quebradas em 6h + expiração não padronizada | Política de Senhas (*Acceptable Use / Password Policy*) | Senhas fracas são o vetor de ataque mais explorado. Em ambiente de saúde, credenciais comprometidas dão acesso direto a registros de pacientes. A combinação de senhas triviais com sem expiração definida representa risco crítico e imediato. |
| **2** | 1 e 2 | Contas de ex-funcionários ativas + privilégios não autorizados | Política de Controle de Acesso (*Access Control Policy*) | Contas órfãs e privilégios excessivos são portas abertas para insiders maliciosos e atacantes externos. O princípio do menor privilégio é fundamental para contenção de brechas. |
| **3** | 6 e 8 | Arquivos confidenciais sem criptografia + e-mails sem criptografia | Política de Criptografia (*Encryption Policy*) | Dados de saúde em texto claro — seja em disco ou em trânsito — violam diretamente as exigências da HIPAA e expõem a empresa a multas pesadas além do risco reputacional. |
| **4** | 3 e 7 | Acesso remoto não seguro + WEP em pontos de acesso Wi-Fi | Política de Rede Sem Fio e Acesso Remoto (*Wireless Communication / Remote Access Policy*) | WEP é considerado quebrado há mais de 20 anos. Acesso remoto sem controle (VPN, MFA) representa superfície de ataque ampla e de difícil monitoramento. |
| **5** | 13 e 14 | Regras de firewall permissivas + servidores sem patches | Política de Gestão de Vulnerabilidades (*Patch Management / Network Security Policy*) | Firewalls configurados no modelo "allow-all, deny-specific" são o oposto da boa prática (deny-all, allow-specific). Servidores desatualizados são alvos fáceis para exploração de CVEs conhecidas. |

---

## Parte 3 — Desenvolvimento dos Documentos de Política

### Vulnerabilidade Escolhida: Senhas Fracas e Sem Padronização de Expiração (Auditoria #4 e #5)

---

### Etapa 1 — Política de Segurança: Política de Gerenciamento de Senhas

---

**ACME Healthcare Services**  
**Política de Gerenciamento de Senhas**  
**Versão:** 1.0  
**Data de vigência:** Janeiro de 2027  
**Próxima revisão:** Janeiro de 2028  
**Responsável:** Diretor de Segurança da Informação (CISO)  
**Classificação:** Uso Interno

---

#### 1. Visão Geral

As senhas são o mecanismo primário de autenticação utilizado pela ACME Healthcare para proteger o acesso a sistemas, aplicações e dados clínicos e administrativos. Senhas fracas ou mal gerenciadas representam o principal vetor de comprometimento de contas e acesso não autorizado a informações protegidas de saúde (PHI). Esta política estabelece os requisitos mínimos para criação, proteção, expiração e recuperação de senhas em todos os sistemas da ACME Healthcare.

#### 2. Propósito

O propósito desta política é garantir que todos os usuários com acesso aos sistemas da ACME Healthcare utilizem senhas seguras, reduzindo o risco de acesso não autorizado a registros de pacientes, sistemas clínicos e infraestrutura corporativa.

#### 3. Escopo

Esta política se aplica a:
- Todos os funcionários, contratados, temporários e prestadores de serviço da ACME Healthcare
- Todos os sistemas, aplicações, dispositivos e redes de propriedade ou administrados pela ACME Healthcare
- Contas de usuário locais, de domínio e de acesso remoto

#### 4. Política

**4.1 Requisitos de Complexidade de Senhas**

Todas as senhas de acesso aos sistemas da ACME Healthcare devem atender **obrigatoriamente** aos seguintes requisitos:

- Comprimento mínimo de **14 caracteres**
- Conter ao menos uma letra **maiúscula** (A–Z)
- Conter ao menos uma letra **minúscula** (a–z)
- Conter ao menos um **número** (0–9)
- Conter ao menos um **caractere especial** (ex.: `! @ # $ % ^ & * ( ) _ + - = [ ] { }`)
- **Não** conter o nome do usuário, nome completo ou denominações óbvias da ACME Healthcare
- **Não** repetir nenhuma das últimas **12 senhas** utilizadas

**4.2 Expiração e Renovação de Senhas**

- Senhas de contas padrão de usuário devem ser alteradas a cada **90 dias**
- Senhas de contas com privilégios administrativos devem ser alteradas a cada **60 dias**
- Contas de serviço e sistemas devem ter senhas rotacionadas a cada **180 dias** e gerenciadas por ferramenta de cofre de senhas aprovada pelo TI
- O sistema deve **impedir** a reutilização das últimas 12 senhas
- Após **5 tentativas de login malsucedidas**, a conta deve ser bloqueada automaticamente por **30 minutos** ou até desbloqueio manual pelo suporte

**4.3 Proteção e Armazenamento de Senhas**

- Senhas **nunca** devem ser escritas em papel, armazenadas em arquivos de texto simples ou compartilhadas por e-mail, chat ou telefone
- O compartilhamento de credenciais entre usuários é **estritamente proibido**
- O uso de gerenciadores de senhas aprovados corporativamente é **recomendado**
- Senhas não devem ser reutilizadas entre sistemas corporativos e pessoais
- Em caso de suspeita de comprometimento, a senha deve ser alterada **imediatamente** e o incidente reportado à equipe de segurança

**4.4 Senhas Padrão e Temporárias**

- Nenhum sistema poderá ser colocado em produção com senhas padrão de fábrica
- Senhas temporárias geradas por suporte técnico devem ser alteradas no **primeiro acesso**
- Contas com senha temporária não alterada após **24 horas** serão desativadas automaticamente

**4.5 Autenticação Multifator (MFA)**

- MFA é **obrigatório** para todos os acessos remotos, VPN e sistemas de informação clínica (EHR/EMR)
- MFA é **obrigatório** para contas com privilégios administrativos
- O segundo fator deve ser um aplicativo autenticador aprovado, token físico ou SMS corporativo

#### 5. Conformidade

O descumprimento desta política poderá resultar em medidas disciplinares, incluindo advertência, suspensão ou desligamento, conforme a gravidade da violação e a política de recursos humanos da ACME Healthcare. Violações que impliquem acesso não autorizado a PHI serão reportadas às autoridades competentes conforme exigido pela HIPAA.

Auditorias de conformidade com esta política serão realizadas trimestralmente pelo Departamento de Segurança da Informação.

#### 6. Exceções

Exceções a esta política devem ser solicitadas formalmente ao CISO com justificativa documentada e aprovadas por escrito. Exceções aprovadas são válidas por no máximo **90 dias** e sujeitas a revisão.

#### 7. Documentos Relacionados

- Política de Controle de Acesso — ACME Healthcare v1.0
- Política de Uso Aceitável — ACME Healthcare v1.0
- Procedimento de Gerenciamento de Senhas — ACME Healthcare v1.0

#### 8. Histórico de Revisões

| Versão | Data | Autor | Descrição |
|--------|------|-------|-----------|
| 1.0 | Jan/2027 | Equipe CISO | Versão inicial — resposta à auditoria de segurança 2026 |

---

### Etapa 2 — Procedimento: Gerenciamento de Senhas

---

**ACME Healthcare Services**  
**Procedimento: Criação e Gerenciamento de Senhas Seguras**  
**Versão:** 1.0  
**Data de vigência:** Janeiro de 2027  
**Responsável:** Departamento de TI / Help Desk

---

#### Objetivo

Fornecer instruções passo a passo para que todos os funcionários da ACME Healthcare criem, alterem e protejam suas senhas de acordo com a Política de Gerenciamento de Senhas vigente.

#### Público-alvo

Todos os usuários com acesso a sistemas da ACME Healthcare.

#### Pré-requisitos

- Ter acesso à rede corporativa ou ao portal de autoatendimento de TI
- Ter recebido treinamento básico de integração de segurança

---

#### Procedimento 1 — Criação de Nova Senha (Primeiro Acesso ou Senha Expirada)

1. Acesse o portal de autoatendimento de TI em `https://itportal.acmehealthcare.local` ou pressione `Ctrl + Alt + Del` em sua estação de trabalho e selecione **"Alterar senha"**.
2. Insira sua **senha atual** (ou a senha temporária recebida do suporte técnico).
3. No campo **"Nova senha"**, crie uma senha que atenda a **todos** os critérios abaixo:
   - Mínimo de **14 caracteres**
   - Pelo menos **1 letra maiúscula** (ex.: `A`, `M`, `Z`)
   - Pelo menos **1 letra minúscula** (ex.: `a`, `m`, `z`)
   - Pelo menos **1 número** (ex.: `3`, `7`, `9`)
   - Pelo menos **1 caractere especial** (ex.: `@`, `#`, `!`, `$`)
   - **Exemplo aceitável:** `Saúde@ACME#2027!` *(não utilize este exemplo)*
4. No campo **"Confirmar nova senha"**, redigite exatamente a mesma senha.
5. Clique em **"Salvar"** ou pressione **Enter**.
6. Se o sistema exibir mensagem de erro, leia o motivo indicado (ex.: "senha muito curta", "senha já utilizada anteriormente") e repita os passos 3 a 5 com uma nova senha.
7. Após a confirmação de sucesso, **não anote** a senha em papel nem a armazene em e-mail.

---

#### Procedimento 2 — Alteração Periódica de Senha (a cada 90 dias)

1. Ao receber a notificação de expiração via e-mail corporativo (enviada **14 dias** e **3 dias** antes da expiração), acesse imediatamente o portal de autoatendimento.
2. Siga os passos 1 a 7 do **Procedimento 1**.
3. Certifique-se de que a nova senha é **diferente das últimas 12 senhas** utilizadas (o sistema bloqueará automaticamente tentativas de reutilização).
4. Após alterar a senha, atualize-a em todos os dispositivos onde estiver configurada (celular corporativo, cliente de e-mail, VPN).

---

#### Procedimento 3 — Uso do Gerenciador de Senhas Corporativo

1. Solicite ao Help Desk (ramal 5500 ou `helpdesk@acmehealthcare.local`) a licença do gerenciador de senhas corporativo aprovado.
2. Instale o aplicativo conforme as instruções enviadas pelo TI.
3. Crie uma **senha-mestre** para o gerenciador seguindo os critérios do Procedimento 1 — esta senha **não pode ser recuperada** pelo TI, guarde-a com cuidado.
4. Adicione ao gerenciador todas as suas credenciais corporativas.
5. Utilize a função de **geração automática de senhas** do gerenciador para criar novas senhas com máxima segurança.
6. Nunca exporte ou compartilhe o cofre de senhas.

---

#### Procedimento 4 — Conta Bloqueada (após 5 tentativas falhas)

1. Aguarde **30 minutos** — o sistema desbloqueia automaticamente após esse período.
2. Se precisar de acesso imediato, entre em contato com o Help Desk:
   - **Telefone:** Ramal 5500
   - **E-mail:** `helpdesk@acmehealthcare.local`
   - **Presencial:** Sala 102, Bloco Administrativo
3. O Help Desk verificará sua identidade por dois fatores (crachá + pergunta de segurança cadastrada) antes de desbloquear a conta.
4. Uma senha temporária será fornecida e **deve ser alterada imediatamente** no primeiro login.
5. Se o bloqueio recorrer com frequência, relate ao seu gestor — pode indicar tentativa de acesso não autorizado à sua conta.

---

#### Procedimento 5 — Suspeita de Comprometimento de Senha

1. Se suspeitar que sua senha foi comprometida (ex.: alerta de login em local/horário incomum, e-mail de confirmação de alteração que você não realizou):
   - **Altere imediatamente** sua senha conforme Procedimento 1.
   - **Notifique** o Help Desk pelo ramal 5500 **no mesmo momento**.
2. O Help Desk abrirá um chamado de incidente de segurança (Prioridade Alta).
3. A equipe de Segurança da Informação realizará análise de log para verificar acessos suspeitos.
4. **Não** tente resolver o incidente por conta própria — siga as orientações da equipe de segurança.
5. Documente a data, horário e qualquer atividade suspeita observada para compor o relatório de incidente.

---

## Parte 4 — Plano de Disseminação e Avaliação de Políticas

### Etapa 1 — Plano de Implementação e Disseminação

#### Fase 1 — Preparação (Mês 1)

| Tarefa | Responsável | Prazo |
|--------|-------------|-------|
| Aprovação formal da política pela liderança executiva | CISO + CEO | Semana 1 |
| Revisão jurídica (conformidade HIPAA/LGPD) | Departamento Jurídico | Semana 1-2 |
| Tradução da política em comunicações acessíveis | RH + Comunicação Interna | Semana 2-3 |
| Configuração técnica dos controles de senha no AD/sistemas | TI — Infraestrutura | Semana 2-4 |
| Treinamento dos administradores de sistema | TI — Segurança | Semana 3-4 |

#### Fase 2 — Lançamento (Mês 2)

| Tarefa | Responsável | Prazo |
|--------|-------------|-------|
| E-mail corporativo para todos os funcionários com link para a política | CISO + RH | Dia 1 do mês 2 |
| Publicação da política na intranet corporativa (seção "Políticas de Segurança") | TI | Dia 1 do mês 2 |
| Sessões de treinamento presencial/online obrigatório (por turno/unidade) | RH + Segurança da Informação | Semanas 1-3 |
| Envio de cartilha resumida impressa para todas as unidades médicas | Comunicação Interna | Semana 1 |
| Abertura de canal de dúvidas (FAQ na intranet + e-mail dedicado) | Help Desk | Dia 1 do mês 2 |

#### Fase 3 — Reforço e Conformidade (Meses 3-6)

| Tarefa | Responsável | Prazo |
|--------|-------------|-------|
| Monitoramento automático de conformidade (relatório de senhas expiradas, contas não conformes) | TI — Segurança | Contínuo |
| Lembretes periódicos via e-mail 14 e 3 dias antes do vencimento da senha | Sistema Automatizado | Contínuo |
| Auditoria de conformidade — relatório trimestral | Equipe de Segurança | Mês 3 e 6 |
| Atualização de procedimento conforme feedbacks recebidos | CISO + TI | Mês 4 |

---

#### Departamentos Envolvidos

| Departamento | Papel |
|--------------|-------|
| **Segurança da Informação (CISO)** | Proprietário da política; responsável por aprovação, auditoria e atualização |
| **Tecnologia da Informação (TI)** | Implementação técnica dos controles; suporte ao usuário; relatórios de conformidade |
| **Recursos Humanos (RH)** | Comunicação interna; gestão disciplinar; integração de novos funcionários |
| **Departamento Jurídico** | Revisão de conformidade com HIPAA, LGPD e regulamentações de saúde |
| **Liderança Executiva** | Aprovação formal; patrocínio e suporte visível à iniciativa |
| **Gestores de Unidade** | Garantir que suas equipes completem o treinamento e estejam em conformidade |
| **Comunicação Interna** | Disseminação de materiais; criação de campanha de conscientização |

---

### Etapa 2 — Avaliação de Conhecimento e Conformidade

#### Métodos de Avaliação

**Avaliação Individual de Conhecimento:**

- **Teste online obrigatório** ao final do treinamento (mínimo 80% de aproveitamento para certificação)
  - Plataforma: LMS corporativo (ex.: intranet de treinamento ACME)
  - Prazo máximo para conclusão: 15 dias após o treinamento
  - Funcionários reprovados realizam nova tentativa após 48h
  - Terceira reprovação gera notificação automática ao gestor imediato

- **Atualização anual:** todos os funcionários refazem o teste a cada 12 meses ou sempre que a política for atualizada

**Avaliação Técnica de Conformidade (Automatizada):**

| Indicador | Meta | Frequência de Medição |
|-----------|------|----------------------|
| % de contas com senha expirada | 0% | Semanal |
| % de senhas quebradas em teste de força bruta | < 1% | Trimestral |
| % de contas com MFA ativado (acesso remoto) | 100% | Mensal |
| Nº de incidentes relacionados a senhas comprometidas | Redução de 80% em 12 meses | Mensal |
| % de funcionários com treinamento concluído | ≥ 95% | Por ciclo de treinamento |

**Relatório de Conformidade Trimestral:**

O CISO apresentará à liderança executiva um relatório trimestral contendo:
1. Percentual de conformidade com cada item da política
2. Incidentes de segurança relacionados a credenciais no período
3. Resultados dos testes de avaliação de funcionários
4. Eventuais exceções aprovadas e seu status
5. Recomendações de melhoria para o próximo ciclo

---

## Conclusão

Este laboratório demonstrou o ciclo completo de desenvolvimento de políticas de segurança da informação, desde a priorização de vulnerabilidades identificadas em auditoria até a criação de documentos de política e procedimento, e o planejamento de sua disseminação.

A análise das 15 vulnerabilidades identificadas na ACME Healthcare revelou que as vulnerabilidades mais críticas envolvem autenticação fraca (senhas e gerenciamento de identidade), criptografia inadequada e controle de acesso deficiente. Esses vetores são consistentemente os mais explorados em violações de dados de saúde, e sua mitigação deve ser a prioridade imediata da nova liderança de segurança.

A construção de uma cultura de segurança sólida exige que políticas bem elaboradas sejam acompanhadas de comunicação efetiva, treinamento contínuo e mecanismos de verificação — apenas a existência de um documento não garante conformidade. O ciclo de revisão periódica garante que as políticas evoluam junto com o cenário de ameaças.

---

*Documento elaborado como parte do laboratório de Cibersegurança — SENAC/Cisco. As políticas aqui descritas são baseadas nos modelos SANS e adaptadas ao cenário fictício da ACME Healthcare.*
