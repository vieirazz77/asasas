# 📁 Estrutura Completa do Projeto

```
empresas-tarefas-app/
│
├── 📚 Documentação
│   ├── README.md                 # Documentação completa
│   ├── QUICKSTART.md             # Guia rápido de início
│   ├── FEATURES.md               # Detalhes das funcionalidades
│   ├── .gitignore                # Arquivos ignorados pelo Git
│   │
│   └── 🗄️ database/
│       ├── schema.sql            # Schema do banco de dados
│       └── seed.sql              # Dados de teste
│
├── 🚀 backend/
│   ├── src/
│   │   ├── config/               # Configurações
│   │   │   ├── database.js       # Configuração do banco
│   │   │   └── email.js          # Transporter de email
│   │   │
│   │   ├── prisma/               # ORM Prisma
│   │   │   ├── schema.prisma     # Schema do banco
│   │   │   └── client.js         # Cliente Prisma
│   │   │
│   │   ├── routes/               # Rotas da API
│   │   │   ├── empresas.js       # Rotas de empresas
│   │   │   └── tarefas.js        # Rotas de tarefas
│   │   │
│   │   ├── controllers/          # Lógica das requisições
│   │   │   ├── empresaController.js    # CRUD de empresas
│   │   │   └── tarefaController.js     # CRUD de tarefas
│   │   │
│   │   ├── services/             # Serviços de negócio
│   │   │   └── emailService.js   # Serviço de envio de emails
│   │   │
│   │   ├── middleware/           # Middlewares
│   │   │   └── cors.js           # Configuração CORS
│   │   │
│   │   ├── jobs/                 # Jobs agendados
│   │   │   └── alertJob.js       # Job de alertas automáticos
│   │   │
│   │   ├── __tests__/            # Testes
│   │   │   └── api.test.js       # Testes da API
│   │   │
│   │   └── server.js             # Arquivo principal do servidor
│   │
│   ├── .env.example              # Exemplo de variáveis de ambiente
│   ├── .gitignore                # Arquivos ignorados
│   ├── package.json              # Dependências Node
│   ├── Dockerfile                # Imagem Docker
│   │
│   └── 📝 Instruções
│       ├── npm install           # Instalar dependências
│       ├── npm run dev           # Rodar em desenvolvimento
│       ├── npm start             # Rodar em produção
│       ├── npm run prisma:migrate # Executar migrations
│       └── npm run prisma:studio # Abrir Prisma Studio
│
├── 💻 frontend/
│   ├── src/
│   │   ├── components/           # Componentes React reutilizáveis
│   │   │   ├── EmpresaCard.jsx   # Card de empresa
│   │   │   ├── EmpresaForm.jsx   # Formulário de empresa
│   │   │   ├── TarefaCard.jsx    # Card de tarefa
│   │   │   └── TarefaForm.jsx    # Formulário de tarefa
│   │   │
│   │   ├── pages/                # Páginas completas
│   │   │   ├── TelaInicial.jsx   # Tela inicial (dashboard)
│   │   │   └── TelaDetalhes.jsx  # Tela de detalhes da empresa
│   │   │
│   │   ├── services/             # Serviços (API client)
│   │   │   └── api.js            # Cliente Axios para API
│   │   │
│   │   ├── styles/               # Arquivos CSS
│   │   │   ├── TelaInicial.css
│   │   │   ├── TelasDetalhes.css
│   │   │   ├── Cards.css
│   │   │   ├── Formularios.css
│   │   │   └── index.css
│   │   │
│   │   ├── App.jsx               # Componente raiz com rotas
│   │   ├── App.css               # Estilos globais
│   │   └── index.jsx             # Entrada do React
│   │
│   ├── public/
│   │   └── index.html            # HTML base da aplicação
│   │
│   ├── .env.example              # Exemplo de variáveis de ambiente
│   ├── .gitignore                # Arquivos ignorados
│   ├── package.json              # Dependências Node
│   ├── Dockerfile                # Imagem Docker
│   │
│   └── 📝 Instruções
│       ├── npm install           # Instalar dependências
│       ├── npm start             # Rodar em desenvolvimento
│       ├── npm run build         # Build para produção
│       └── npm test              # Rodar testes
│
├── ⚙️ Setup & Deploy
│   ├── setup.sh                  # Script de setup (Linux/Mac)
│   ├── setup.bat                 # Script de setup (Windows)
│   ├── docker-compose.yml        # Orquestração com Docker
│   └── .gitignore                # Arquivos ignorados
│
└── 📚 Documentação Adicional
    └── SHAREPOINT_POWER_APPS_GUIDE.md # Guia SharePoint (complementar)
```

## 🗂️ Árvore de Arquivos Completa

```
empresas-tarefas-app/
├── README.md
├── QUICKSTART.md
├── FEATURES.md
├── STRUCTURE.md (este arquivo)
├── setup.sh
├── setup.bat
├── docker-compose.yml
├── .gitignore
│
├── database/
│   ├── schema.sql
│   └── seed.sql
│
├── backend/
│   ├── src/
│   │   ├── config/
│   │   │   ├── database.js
│   │   │   └── email.js
│   │   ├── prisma/
│   │   │   ├── schema.prisma
│   │   │   └── client.js
│   │   ├── routes/
│   │   │   ├── empresas.js
│   │   │   └── tarefas.js
│   │   ├── controllers/
│   │   │   ├── empresaController.js
│   │   │   └── tarefaController.js
│   │   ├── services/
│   │   │   └── emailService.js
│   │   ├── middleware/
│   │   │   └── cors.js
│   │   ├── jobs/
│   │   │   └── alertJob.js
│   │   ├── __tests__/
│   │   │   └── api.test.js
│   │   └── server.js
│   ├── .env.example
│   ├── .gitignore
│   ├── package.json
│   └── Dockerfile
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── EmpresaCard.jsx
│   │   │   ├── EmpresaForm.jsx
│   │   │   ├── TarefaCard.jsx
│   │   │   └── TarefaForm.jsx
│   │   ├── pages/
│   │   │   ├── TelaInicial.jsx
│   │   │   └── TelaDetalhes.jsx
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── styles/
│   │   │   ├── TelaInicial.css
│   │   │   ├── TelasDetalhes.css
│   │   │   ├── Cards.css
│   │   │   ├── Formularios.css
│   │   │   ├── App.css
│   │   │   └── index.css
│   │   ├── App.jsx
│   │   └── index.jsx
│   ├── public/
│   │   └── index.html
│   ├── .env.example
│   ├── .gitignore
│   ├── package.json
│   └── Dockerfile
│
└── .gitignore
```

## 📊 Componentes do Backend

### Server (src/server.js)
- Express app configurado
- CORS habilitado
- Rotas registradas
- Jobs agendados iniciados

### Controllers
**empresaController.js:**
- `getEpresas()` - Listar todas com relacionamento
- `getEmpresaById()` - Buscar por ID
- `createEmpresa()` - Criar empresa
- `updateEmpresa()` - Editar empresa
- `deleteEmpresa()` - Deletar empresa
- `searchEmpresas()` - Buscar por termo

**tarefaController.js:**
- `getTarefas()` - Listar com filtros
- `getTarefaById()` - Buscar por ID
- `createTarefa()` - Criar tarefa
- `updateTarefa()` - Editar tarefa
- `deleteTarefa()` - Deletar tarefa
- `searchTarefas()` - Buscar por termo
- `getTarefasProximas()` - Tarefas próximas ao vencimento
- `getTarefasAtrasadas()` - Tarefas vencidas

### Services
**emailService.js:**
- `enviarAlertaTarefa()` - Envia email para uma tarefa
- `processarAlertas()` - Processa todas as tarefas com alerta

### Jobs
**alertJob.js:**
- `iniciarJobsAgendados()` - Configura cron jobs

## 📊 Componentes do Frontend

### Pages
**TelaInicial.jsx:**
- Listagem de empresas
- Busca em tempo real
- Criar nova empresa
- Estatísticas (cards)

**TelaDetalhes.jsx:**
- Informações da empresa
- Listagem de tarefas
- Filtro por status
- Criar nova tarefa

### Components
**EmpresaCard.jsx:**
- Exibe informações da empresa
- Botão de ação
- Link para detalhes

**EmpresaForm.jsx:**
- Formulário de criação/edição
- Validação básica
- Envio de dados

**TarefaCard.jsx:**
- Exibe informações da tarefa
- Indicador visual de prazo
- Status colorido

**TarefaForm.jsx:**
- Formulário de criação/edição
- Seletor de data
- Dropdown de status

### Services
**api.js:**
- Cliente Axios configurado
- Métodos para cada endpoint
- Tratamento de erros

## 🔄 Fluxo de Dados

```
Frontend              Backend              Banco de Dados
─────────────────────────────────────────────────────────
    │                   │                      │
    │  GET /empresas    │                      │
    ├──────────────────>│                      │
    │                   │  SELECT * FROM      │
    │                   ├─────────────────────>│
    │                   │<─────────────────────┤
    │  Array de         │                      │
    │<──────────────────┤                      │
    │  empresas         │                      │
    │                   │                      │
    │  POST /tarefas    │                      │
    ├──────────────────>│                      │
    │  (nova tarefa)    │  INSERT INTO        │
    │                   ├─────────────────────>│
    │                   │<─────────────────────┤
    │  Tarefa criada    │                      │
    │<──────────────────┤                      │
```

## 💾 Banco de Dados (PostgreSQL)

### Tabela: empresas
```sql
id (PRIMARY KEY)
title (UNIQUE)
responsavel
email
telefone
observacoes
createdAt
updatedAt
```

### Tabela: tarefas
```sql
id (PRIMARY KEY)
title
descricao
dataCriacao
dataVencimento
status (DEFAULT: 'Pendente')
empresaId (FOREIGN KEY)
createdAt
updatedAt
```

### Relacionamentos
- 1 Empresa → Muitas Tarefas
- Cascade delete: Deletar empresa remove suas tarefas

---

**Total de Arquivos:** 50+
**Linhas de Código:** 2000+
**Tecnologias:** React, Express, PostgreSQL, Prisma, Nodemailer
**Status:** ✅ Completo e Funcional

Aproveite o sistema! 🚀
