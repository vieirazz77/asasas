# 📊 Sistema de Gestão de Empresas e Tarefas

Sistema completo para gerenciamento de empresas e tarefas com alertas automáticos por email.

## 🚀 Tecnologias Utilizadas

### Backend
- **Node.js** + **Express**: Framework web rápido e minimalista
- **PostgreSQL**: Banco de dados relacional
- **Prisma**: ORM moderno para acesso ao banco
- **Nodemailer**: Envio de emails automáticos
- **node-cron**: Agendamento de tarefas automáticas
- **CORS**: Controle de requisições cross-origin

### Frontend
- **React 18**: Biblioteca para construção de interfaces
- **React Router**: Navegação entre páginas
- **Axios**: Cliente HTTP para consumir API
- **CSS3**: Estilização responsiva

## 📋 Funcionalidades

### ✅ Empresas
- [x] Cadastrar novas empresas
- [x] Editar informações de empresas
- [x] Deletar empresas
- [x] Buscar empresas por nome, responsável ou email
- [x] Visualizar tarefas associadas a cada empresa

### ✅ Tarefas
- [x] Criar tarefas vinculadas a empresas
- [x] Editar status e datas das tarefas
- [x] Deletar tarefas
- [x] Filtrar por status (Pendente, Em andamento, Concluído)
- [x] Filtrar por data de vencimento
- [x] Buscar tarefas por título ou descrição
- [x] Indicadores visuais de prazos (Atrasada, Vence hoje, Próxima)

### ✅ Alertas Automáticos
- [x] Job agendado diariamente (configurável)
- [x] Detecta tarefas atrasadas
- [x] Detecta tarefas vencendo hoje
- [x] Detecta tarefas vencendo amanhã
- [x] Envia email com detalhes completos
- [x] Formatação HTML dos emails

### ✅ Interface
- [x] Tela inicial com galeria de empresas
- [x] Tela de detalhes com tarefas filtradas
- [x] Formulários para criação/edição
- [x] Design responsivo (mobile-friendly)
- [x] Indicadores visuais de status

## 🏗️ Estrutura do Projeto

```
empresas-tarefas-app/
├── backend/
│   ├── src/
│   │   ├── config/           # Configurações (DB, Email)
│   │   ├── prisma/           # Schema e client Prisma
│   │   ├── routes/           # Rotas das APIs
│   │   ├── controllers/      # Lógica das requisições
│   │   ├── middleware/       # Middlewares (se necessário)
│   │   ├── services/         # Serviços (Email, etc)
│   │   ├── jobs/             # Jobs agendados
│   │   └── server.js         # Arquivo principal
│   ├── .env.example          # Variáveis de ambiente (exemplo)
│   └── package.json
│
├── frontend/
│   ├── src/
│   │   ├── components/       # Componentes React (Cards, Forms)
│   │   ├── pages/            # Páginas (TelaInicial, TelaDetalhes)
│   │   ├── services/         # Serviço de API
│   │   ├── styles/           # Arquivos CSS
│   │   ├── App.jsx           # Componente raiz
│   │   └── index.jsx         # Entrada do React
│   ├── public/
│   │   └── index.html        # HTML base
│   ├── .env.example          # Variáveis de ambiente
│   └── package.json
│
├── README.md                 # Este arquivo
└── docker-compose.yml        # Stack Docker (opcional)
```

## 🔧 Requisitos

- **Node.js** 16+ ou 18+
- **PostgreSQL** 12+
- **npm** ou **yarn**
- **Git** (para clonar o repositório)

## 📦 Instalação

### 1️⃣ Clonar/Preparar o Projeto

```bash
cd empresas-tarefas-app
```

### 2️⃣ Configurar Backend

#### Instalar dependências
```bash
cd backend
npm install
```

#### Configurar variáveis de ambiente
```bash
# Copiar arquivo de exemplo
cp .env.example .env

# Editar .env com suas informações
# DATABASE_URL=postgresql://user:password@localhost:5432/empresas_tarefas_db
# EMAIL_USER=seu-email@gmail.com
# EMAIL_PASSWORD=sua-senha-app
# FRONTEND_URL=http://localhost:3000
```

#### Configurar banco de dados
```bash
# Inicializar Prisma
npx prisma migrate dev --name init

# (Opcional) Abrir Prisma Studio para visualizar dados
npx prisma studio
```

#### Rodar servidor
```bash
# Desenvolvimento (com auto-reload)
npm run dev

# Produção
npm start
```

O servidor estará disponível em: **http://localhost:5000**

### 3️⃣ Configurar Frontend

#### Instalar dependências
```bash
cd ../frontend
npm install
```

#### Configurar variáveis de ambiente
```bash
# Copiar arquivo de exemplo
cp .env.example .env

# Editar .env (se necessário)
# REACT_APP_API_URL=http://localhost:5000/api
```

#### Rodar aplicação
```bash
npm start
```

A aplicação abrirá em: **http://localhost:3000**

## ⚙️ Configuração de Email

### Gmail (Recomendado)

1. **Habilitar 2FA** na sua conta Google
2. **Gerar Senha de Aplicativo**:
   - Ir para: https://myaccount.google.com/apppasswords
   - Selecionar: App = "Mail" e Device = "Windows/Mac/Linux"
   - Copiar a senha gerada
3. **Configurar .env**:
   ```
   EMAIL_HOST=smtp.gmail.com
   EMAIL_PORT=587
   EMAIL_USER=seu-email@gmail.com
   EMAIL_PASSWORD=sua-senha-app-16-caracteres
   ```

### Outro provedor SMTP
Ajustar `EMAIL_HOST` e `EMAIL_PORT` conforme seu provedor.

## 📅 Configurar Agendamento de Alertas

O job de alertas é executado **diariamente às 8:00** (configurável).

Para alterar o horário, editar `.env`:
```bash
ALERT_JOB_HOUR=8      # Hora (0-23)
ALERT_JOB_MINUTE=0    # Minuto (0-59)
```

Em **desenvolvimento**, o job também roda a cada **30 minutos** para testes rápidos.

## 🌐 Endpoints da API

### Empresas
```
GET    /api/empresas              # Listar todas
GET    /api/empresas/:id          # Obter por ID
GET    /api/empresas/search?q=    # Buscar por termo
POST   /api/empresas              # Criar
PUT    /api/empresas/:id          # Atualizar
DELETE /api/empresas/:id          # Deletar
```

### Tarefas
```
GET    /api/tarefas                        # Listar todas
GET    /api/tarefas?empresaId=1&status=   # Filtrar
GET    /api/tarefas/:id                   # Obter por ID
GET    /api/tarefas/search?q=             # Buscar
GET    /api/tarefas/proximas/listar       # Próximas 3 dias
GET    /api/tarefas/atrasadas/listar      # Atrasadas
POST   /api/tarefas                       # Criar
PUT    /api/tarefas/:id                   # Atualizar
DELETE /api/tarefas/:id                   # Deletar
```

## 💡 Exemplos de Uso

### Criar Empresa
```bash
curl -X POST http://localhost:5000/api/empresas \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Tech Corp",
    "responsavel": "João Silva",
    "email": "joao@techcorp.com",
    "telefone": "(11) 99999-9999",
    "observacoes": "Empresa de tecnologia"
  }'
```

### Criar Tarefa
```bash
curl -X POST http://localhost:5000/api/tarefas \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Implementar API",
    "descricao": "Criar endpoints REST",
    "dataVencimento": "2024-12-31",
    "empresaId": 1,
    "status": "Em andamento"
  }'
```

## 🐳 Docker (Opcional)

Para rodar com Docker Compose:

```bash
# Criar containers
docker-compose up -d

# Parar containers
docker-compose down
```

O arquivo `docker-compose.yml` configura:
- PostgreSQL na porta 5432
- Backend na porta 5000
- Frontend na porta 3000

## 🚀 Deploy em Produção

### Backend (Heroku, Railway, etc)
```bash
npm install
npx prisma migrate deploy
npm start
```

### Frontend (Vercel, Netlify, etc)
```bash
npm run build
# Deploy a pasta 'build/'
```

## 🔐 Boas Práticas

- ✅ Use variáveis de ambiente para dados sensíveis
- ✅ Valide inputs no backend e frontend
- ✅ Use HTTPS em produção
- ✅ Configure CORS adequadamente
- ✅ Implemente rate limiting para APIs
- ✅ Use senhas seguras para banco de dados

## 🐛 Troubleshooting

### "Erro de conexão com banco"
```
Verificar se PostgreSQL está rodando
Confirmar DATABASE_URL está correta
Tentar: npx prisma migrate dev --name init
```

### "Erro ao enviar email"
```
Verificar EMAIL_USER e EMAIL_PASSWORD
Se usar Gmail, gerar nova senha de app
Verificar se porta SMTP está correta
```

### "CORS error no frontend"
```
Verificar FRONTEND_URL no .env do backend
Certificar que frontend e backend estão na mesma origem (localhost)
```

## 📝 Logs

O backend exibe logs automaticamente no console:
```
✓ Servidor rodando na porta 5000
✓ Servidor de email conectado com sucesso
⏰ Agendando job de alertas para 8:0 diariamente
📧 Executando verificação de tarefas próximas/atrasadas...
✓ Email enviado para empresa@email.com - Tarefa: XXX
```

## 📚 Recursos Úteis

- [Documentação Prisma](https://www.prisma.io/docs)
- [Documentação Express](https://expressjs.com)
- [Documentação React](https://react.dev)
- [Documentação Nodemailer](https://nodemailer.com)
- [Documentação node-cron](https://github.com/kelektiv/node-cron)

## 📄 Licença

Este projeto está disponível sob a licença MIT.

## 👤 Autor

Sistema desenvolvido como exemplo completo de aplicação web moderna.

## 💬 Suporte

Para dúvidas ou problemas:
1. Verificar seção de Troubleshooting
2. Revisar console do navegador (F12)
3. Revisar logs do backend

---

**Última atualização**: Abril de 2026

Aproveite o sistema! 🚀
