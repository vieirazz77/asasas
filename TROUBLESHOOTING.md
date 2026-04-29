# 🔧 Troubleshooting & Troubleshoot

## ❌ Problemas Comuns e Soluções

### 1. Erro: "Não consigo conectar ao PostgreSQL"

**Sintoma:**
```
Error: connect ECONNREFUSED 127.0.0.1:5432
```

**Soluções:**

✅ **Verificar se PostgreSQL está rodando:**
```bash
# Linux/Mac
pg_isready

# Windows
psql -U postgres -c "SELECT 1"
```

✅ **Iniciar PostgreSQL:**
```bash
# Linux
sudo systemctl start postgresql

# Mac
brew services start postgresql@15

# Windows
# Abra Services (services.msc) e inicie "PostgreSQL"
```

✅ **Verificar DATABASE_URL no .env:**
```bash
# Correto
DATABASE_URL="postgresql://postgres:senha@localhost:5432/empresas_tarefas_db"

# Incorreto - sem porta
DATABASE_URL="postgresql://postgres:senha@localhost/empresas_tarefas_db"
```

✅ **Testar conexão diretamente:**
```bash
psql -U postgres -h localhost -d empresas_tarefas_db
```

---

### 2. Erro: "Migration failed"

**Sintoma:**
```
Error: P1003 - The database "empresas_tarefas_db" does not exist
```

**Soluções:**

✅ **Criar banco de dados manualmente:**
```bash
psql -U postgres -c "CREATE DATABASE empresas_tarefas_db;"
```

✅ **Rodar migration novamente:**
```bash
cd backend
npx prisma migrate dev --name init
```

✅ **Limpar Prisma e tentar novamente:**
```bash
# Remover pasta de migração
rm -rf prisma/migrations

# Recriar
npx prisma migrate dev --name init
```

---

### 3. Erro: "Email não é enviado"

**Sintoma:**
```
Error: Invalid login: 535-5.7.8 Username and password not accepted
```

**Soluções:**

✅ **Se usar Gmail:**
1. Acesse: https://myaccount.google.com/apppasswords
2. Ative 2FA na conta
3. Selecione App = "Mail", Device = "Windows/Mac/Linux"
4. Copie a senha gerada (16 caracteres)
5. Coloque no .env

✅ **Verificar .env:**
```bash
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=seu-email@gmail.com
EMAIL_PASSWORD=sua-senha-app-16-caracteres
```

✅ **Testar transporter manualmente:**
```bash
# No console Node.js
const transporter = require('./src/config/email');
transporter.verify((error, success) => {
  if (error) console.log(error);
  else console.log('✓ Email conectado');
});
```

✅ **Se usar outro provedor SMTP:**
```bash
# Ajustar conforme seu provedor
EMAIL_HOST=smtp.seuservidor.com
EMAIL_PORT=587  # ou 465 para secure
```

---

### 4. Erro: "CORS policy blocked the request"

**Sintoma:**
```
Access to XMLHttpRequest blocked by CORS policy
```

**Soluções:**

✅ **Verificar FRONTEND_URL no backend .env:**
```bash
FRONTEND_URL=http://localhost:3000
```

✅ **Certificar que frontend e backend estão no mesmo host:**
- Frontend: http://localhost:3000
- Backend: http://localhost:5000

✅ **Verificar API_URL no frontend .env:**
```bash
REACT_APP_API_URL=http://localhost:5000/api
```

✅ **Se usar subdomain, configurar CORS com cuidado:**
```bash
# No backend (backend/src/server.js)
app.use(cors({
  origin: ['http://localhost:3000', 'https://seu-dominio.com'],
  credentials: true,
}));
```

---

### 5. Erro: "npm start não funciona"

**Sintoma:**
```
'nodemon' is not recognized
ou
ENOENT: no such file or directory
```

**Soluções:**

✅ **Reinstalar dependências:**
```bash
cd backend
rm -rf node_modules
npm install
```

✅ **Instalar nodemon globalmente:**
```bash
npm install -g nodemon
```

✅ **Usar npm run dev em vez de npm start:**
```bash
npm run dev  # Usa nodemon
npm start    # Usa node direto
```

---

### 6. Erro: "Prisma não encontrado"

**Sintoma:**
```
Cannot find module '@prisma/client'
```

**Soluções:**

✅ **Instalar Prisma:**
```bash
cd backend
npm install @prisma/client
npm install -D prisma
```

✅ **Gerar cliente Prisma:**
```bash
npx prisma generate
```

---

### 7. Erro: "React não compila"

**Sintoma:**
```
Failed to compile
'React' is not defined
```

**Soluções:**

✅ **Reinstalar dependências:**
```bash
cd frontend
rm -rf node_modules
npm install
```

✅ **Limpar cache:**
```bash
npm cache clean --force
```

✅ **Usar Create React App corretamente:**
```bash
# Se estiver usando um template antigo
npm install react@18 react-dom@18
```

---

### 8. Erro: "Porta 3000 já está em uso"

**Sintoma:**
```
Port 3000 is already in use
```

**Soluções:**

✅ **Encontrar e matar processo:**
```bash
# Linux/Mac
lsof -i :3000
kill -9 <PID>

# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

✅ **Usar outra porta:**
```bash
# Windows
$env:PORT=3001; npm start

# Linux/Mac
PORT=3001 npm start
```

---

### 9. Erro: "Dados não são salvos"

**Sintoma:**
- Dados aparecem na interface mas desaparecem após recarregar
- Console não mostra erros

**Soluções:**

✅ **Verificar Network Tab do DevTools:**
1. Abrir DevTools (F12)
2. Ir em "Network"
3. Criar/atualizar dados
4. Verificar status de resposta (200, 201, etc)

✅ **Ver resposta da API:**
```bash
# Testar endpoint direto
curl -X GET http://localhost:5000/api/empresas
```

✅ **Verificar banco de dados:**
```bash
# Conectar e verificar dados
psql -U postgres -d empresas_tarefas_db -c "SELECT * FROM empresas;"
```

---

## ✅ Checklist de Verificação

### Setup
- [ ] Node.js 16+ instalado (`node -v`)
- [ ] PostgreSQL 12+ instalado (`psql --version`)
- [ ] Git instalado (`git --version`)

### Backend
- [ ] Backend instalado (`cd backend && npm install`)
- [ ] .env configurado com DATABASE_URL correto
- [ ] Banco de dados criado
- [ ] Migrations rodadas (`npx prisma migrate dev`)
- [ ] Email configurado (opcional para desenvolvimento)
- [ ] Servidor iniciado (`npm run dev`)
- [ ] Health check: `curl http://localhost:5000/health`

### Frontend
- [ ] Frontend instalado (`cd frontend && npm install`)
- [ ] .env configurado (se necessário)
- [ ] App iniciado (`npm start`)
- [ ] Abre em http://localhost:3000

### Funcionalidades
- [ ] Criar empresa funciona
- [ ] Buscar empresa funciona
- [ ] Criar tarefa funciona
- [ ] Filtrar tarefas funciona
- [ ] Deletar item funciona
- [ ] Alertas por email funcionam (quando configurado)

### Deploy (se aplicável)
- [ ] Variáveis de ambiente em produção
- [ ] CORS configurado para produção
- [ ] Banco de dados em produção configurado
- [ ] Email em produção configurado
- [ ] HTTPS habilitado

---

## 📊 Tabela de Diagnóstico

| Problema | Verificar | Comando |
|----------|-----------|---------|
| Sem conexão BD | PostgreSQL rodando | `psql -U postgres` |
| Sem dados | Migrations | `npx prisma migrate status` |
| Sem emails | SMTP | `node -e "require('./src/config/email').verify()"` |
| CORS erro | FRONTEND_URL | `grep FRONTEND_URL backend/.env` |
| Porta ocupada | Processo | `lsof -i :3000` |
| React erro | node_modules | `rm -rf frontend/node_modules && npm install` |

---

## 🆘 Se Tudo Falhar

### Reset Completo (cuidado!)

```bash
# 1. Deletar node_modules
cd backend && rm -rf node_modules
cd ../frontend && rm -rf node_modules

# 2. Resetar banco
psql -U postgres -c "DROP DATABASE empresas_tarefas_db;"
psql -U postgres -c "CREATE DATABASE empresas_tarefas_db;"

# 3. Reinstalar
cd backend && npm install && npx prisma migrate dev --name init
cd ../frontend && npm install

# 4. Reconfigure .env arquivos
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
# Editar backend/.env com suas credenciais

# 5. Rodar novamente
# Terminal 1
cd backend && npm run dev
# Terminal 2
cd frontend && npm start
```

---

## 📞 Como Reportar Problemas

Se ainda tiver problemas:

1. **Copie a mensagem de erro exata**
2. **Rode os comandos de teste:**
   ```bash
   node -v
   npm -v
   psql --version
   curl http://localhost:5000/health
   ```
3. **Verifique .env** (não compartilhe senhas!)
4. **Veja os logs** do backend e frontend
5. **Tente reset completo** (última opção)

---

## 🎓 Recursos de Aprendizado

- [Documentação Express](https://expressjs.com/pt-br/)
- [Documentação Prisma](https://www.prisma.io/docs)
- [Documentação React](https://react.dev)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [Node.js Docs](https://nodejs.org/docs/)

Boa sorte! 🚀
