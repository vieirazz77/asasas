# 📊 Guia de Funcionalidades

## Interface do Usuário

### Tela Inicial (Dashboard)

A tela inicial apresenta:
- **Busca Global**: Procure empresas por nome, responsável ou email
- **Botão Criar**: Adicione novas empresas
- **Cards de Estatísticas**: Total de empresas e tarefas
- **Grid de Empresas**: Visualize todas as empresas cadastradas

Cada card de empresa mostra:
- Nome, responsável, email e telefone
- Número total de tarefas
- Botão para ver detalhes
- Opção para deletar

### Tela de Detalhes da Empresa

Após clicar em "Ver Detalhes", você acessa:
- **Informações Completas**: Todos os dados da empresa
- **Lista de Tarefas**: Todas as tarefas vinculadas
- **Filtro por Status**: Filtre tarefas por status
- **Formulário de Criação**: Adicione novas tarefas

Cada tarefa mostra:
- Título e descrição
- Status com cor: Verde (Concluído), Azul (Em andamento), Laranja (Pendente)
- **Indicador Visual**: 
  - 🚨 Atrasada (vermelho - venceu)
  - ⏰ Vence hoje (laranja)
  - ⚠️ Vence amanhã (amarelo)
  - 📅 X dias restantes (verde)
- Datas de criação e vencimento
- Empresa associada
- Botão para deletar

## Funcionalidades de Backend

### API RESTful Completa

**Empresas:**
- `GET /api/empresas` - Listar todas
- `GET /api/empresas/:id` - Detalhes específicos
- `GET /api/empresas/search?q=termo` - Buscar
- `POST /api/empresas` - Criar
- `PUT /api/empresas/:id` - Editar
- `DELETE /api/empresas/:id` - Deletar

**Tarefas:**
- `GET /api/tarefas` - Listar todas
- `GET /api/tarefas?empresaId=1&status=Pendente` - Filtrar
- `GET /api/tarefas/proximas/listar` - Próximas 3 dias
- `GET /api/tarefas/atrasadas/listar` - Atrasadas
- `GET /api/tarefas/search?q=termo` - Buscar
- `POST /api/tarefas` - Criar
- `PUT /api/tarefas/:id` - Editar
- `DELETE /api/tarefas/:id` - Deletar

### Sistema de Alertas Automáticos

**Job Agendado (node-cron):**
- Executa diariamente em horário configurável (padrão: 8:00)
- Em desenvolvimento: também a cada 30 minutos

**Detecta:**
- Tarefas que **já venceram** (status ≠ Concluído)
- Tarefas que **vencem hoje** (status ≠ Concluído)
- Tarefas que **vencem amanhã** (status ≠ Concluído)

**Envia:**
- Email HTML formatado para o email da empresa
- Detalhes completos da tarefa e empresa
- Notificação clara do status

**Exemplo de Email:**

```
Assunto: 🚨 ALERTA CRÍTICO: Tarefa ATRASADA - Implementar API REST

Detalhes da Tarefa
  Título: Implementar API REST
  Descrição: Criar endpoints para gerenciamento de usuários
  Status: Pendente
  Data de Vencimento: 15/05/2024
  Data de Criação: 01/05/2024

Informações da Empresa
  Empresa: TechCorp Brasil
  Responsável: João Silva
  Email: joao@techcorp.com.br
  Telefone: (11) 98765-4321
  Observações: Empresa especializada em desenvolvimento de software
```

## Fluxos de Usuário

### 1. Criar Empresa
1. Clique em "Nova Empresa"
2. Preencha os campos obrigatórios (Nome, Responsável, Email, Telefone)
3. Adicione observações (opcional)
4. Clique em "Criar Empresa"
5. Empresa aparece na galeria

### 2. Criar Tarefa
1. Clique em "Ver Detalhes" de uma empresa
2. Clique em "Nova Tarefa"
3. Preencha: Título, Descrição, Data de Vencimento
4. Selecione o status (padrão: Pendente)
5. Clique em "Criar Tarefa"
6. Tarefa aparece na lista

### 3. Buscar Empresa
1. Na tela inicial, use a barra de busca
2. Digite nome, responsável ou email
3. Resultados filtram em tempo real

### 4. Filtrar Tarefas
1. Na tela de detalhes, selecione o status
2. Lista atualiza mostrando apenas tarefas com esse status
3. Selecione "Todos" para voltar ao padrão

### 5. Deletar Item
1. Clique no ícone 🗑️ no card
2. Confirme a ação
3. Item é removido imediatamente

## Recursos Visuais

### Cores e Indicadores

**Status da Tarefa:**
- Verde (#4caf50): Concluído
- Azul (#2196f3): Em andamento
- Laranja (#ff9800): Pendente

**Prazos:**
- 🚨 Vermelho: Atrasada (vencimento < hoje)
- 🟠 Laranja: Vence hoje
- 🟡 Amarelo: Vence amanhã
- 🟢 Verde: 2+ dias restantes

**Design:**
- Gradiente roxo no header (responsivo)
- Cards com sombras sutis
- Transições suaves ao interagir
- Layout grid que se adapta ao tamanho da tela

## Boas Práticas

- ✅ Use datas futuras para tarefas normais
- ✅ Atualize status conforme progresso
- ✅ Mantenha emails corretos para alertas funcionarem
- ✅ Adicione observações para contexto
- ✅ Revise tarefas próximas regularmente

---

Aproveite o sistema! 🎉
