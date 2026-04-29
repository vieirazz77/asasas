# Guia Rápido de Início

## ⚡ Setup Rápido (5 minutos)

### 1. Instalar PostgreSQL

**Windows:**
- Baixar de: https://www.postgresql.org/download/windows/
- Instalar com pgAdmin
- Anotaro user, password e porta

**macOS:**
```bash
brew install postgresql@15
brew services start postgresql@15
```

**Linux (Ubuntu):**
```bash
sudo apt-get update
sudo apt-get install postgresql postgresql-contrib
sudo systemctl start postgresql
```

### 2. Criar Banco de Dados

```bash
# Conectar ao PostgreSQL
psql -U postgres

# Criar banco (no prompt do psql)
CREATE DATABASE empresas_tarefas_db;

# Sair
\q
```

### 3. Backend Setup

```bash
cd backend

# Instalar dependências
npm install

# Copiar e editar .env
cp .env.example .env

# Editar .env com seus dados:
# DATABASE_URL=postgresql://postgres:SEUPASSWORD@localhost:5432/empresas_tarefas_db
# EMAIL_USER=seu-email@gmail.com
# EMAIL_PASSWORD=sua-senha-app

# Rodar migrations
npx prisma migrate dev --name init

# Iniciar servidor
npm run dev
```

### 4. Frontend Setup

```bash
cd ../frontend

# Instalar dependências
npm install

# Iniciar app
npm start
```

## ✅ Verificar se tudo funciona

1. **Backend** deve estar em: http://localhost:5000/health
2. **Frontend** deve estar em: http://localhost:3000
3. **Criar uma empresa** via interface
4. **Criar uma tarefa** vinculada à empresa
5. **Verificar logs** do backend para alertas

## 🔧 Dicas

- Se DB falhar, verificar: `psql -U postgres -d empresas_tarefas_db`
- Se email falhar, usar conta Gmail com 2FA + Senha App
- Logs do backend mostram tudo que acontece
- Use `npx prisma studio` para ver dados da DB graficamente

---

Pronto! Sistema rodando 🚀
