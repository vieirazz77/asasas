# 🎬 COMECE POR AQUI!

Bem-vindo ao **Sistema de Gestão de Empresas e Tarefas**! 

Se é sua primeira vez aqui, siga este guia passo a passo.

---

## 🎯 5 Passos para Começar

### 1️⃣ Leia o Guia Rápido (2 minutos)

👉 **[QUICKSTART.md](QUICKSTART.md)**

Este arquivo tem tudo que você precisa para rodar em 5 minutos.

### 2️⃣ Execute o Setup (5 minutos)

Abra seu terminal na pasta `empresas-tarefas-app`:

**Linux/Mac:**
```bash
bash setup.sh
```

**Windows:**
```bash
setup.bat
```

Isso vai instalar todas as dependências automaticamente.

### 3️⃣ Configure o Banco (2 minutos)

Editar `backend/.env`:

```bash
# Abrir arquivo e editar:
# DATABASE_URL=postgresql://postgres:SEUPASSWORD@localhost:5432/empresas_tarefas_db
```

Depois:
```bash
cd backend
npx prisma migrate dev --name init
```

### 4️⃣ Inicie os Servidores (1 minuto)

**Terminal 1:**
```bash
cd backend
npm run dev
```

**Terminal 2:**
```bash
cd frontend
npm start
```

### 5️⃣ Acesse a Aplicação (Agora!)

Abra seu navegador: **http://localhost:3000**

---

## 📚 Documentação Organizada

Escolha o que você quer fazer:

| Quero... | Arquivo |
|----------|---------|
| **Rodar rápido** | [QUICKSTART.md](QUICKSTART.md) ⭐ |
| **Entender tudo** | [README.md](README.md) |
| **Ver funcionalidades** | [FEATURES.md](FEATURES.md) |
| **Testar a API** | [API_TESTING.md](API_TESTING.md) |
| **Resolver erro** | [TROUBLESHOOTING.md](TROUBLESHOOTING.md) |
| **Entender o código** | [STRUCTURE.md](STRUCTURE.md) |
| **Ver arquivo por arquivo** | [FILES_CREATED.md](FILES_CREATED.md) |
| **Ver mapa visual** | [MAP.md](MAP.md) |
| **Ver checklist** | [CHECKLIST.md](CHECKLIST.md) |
| **Ver resumo** | [SUMMARY.md](SUMMARY.md) |
| **Navegar tudo** | [INDEX.md](INDEX.md) |

---

## ❓ Perguntas Frequentes

### Preciso de um banco de dados?
✅ Sim, PostgreSQL. Instruções em [QUICKSTART.md](QUICKSTART.md)

### Posso rodar sem email?
✅ Sim! Email é opcional. Sistema funciona sem.

### Funciona no Windows?
✅ Sim! Use `setup.bat` em vez de `setup.sh`

### É gratuito?
✅ Sim! Código aberto, use como quiser.

### Posso modificar?
✅ Sim! Estrutura clara e bem organizada.

### Como faço deploy?
👉 [README.md - Deploy](README.md#-deploy-em-produção) ou [SUMMARY.md](SUMMARY.md)

### Estou com erro!
👉 [TROUBLESHOOTING.md](TROUBLESHOOTING.md) tem as soluções

---

## 🚀 Depois de Começar

Uma vez rodando, você pode:

1. **Criar empresas** - Clique em "+ Nova Empresa"
2. **Criar tarefas** - Entre em detalhes e clique em "+ Nova Tarefa"
3. **Buscar** - Use o campo de busca
4. **Filtrar** - Filtre por status ou data
5. **Receber alertas** - Por email automaticamente

---

## 📊 O que Você Tem

✅ **Frontend React** - Interface moderna e responsiva  
✅ **Backend Node.js** - API REST completa  
✅ **PostgreSQL** - Banco de dados robusto  
✅ **Alertas Automáticos** - Job diário com node-cron  
✅ **Email** - Nodemailer configurado  
✅ **Docker** - Pronto para produção  
✅ **11 Arquivos de Documentação** - Tudo explicado  
✅ **60+ Arquivos de Código** - Bem organizado  

---

## 🎓 Aprenda Conforme Vai

Este projeto é ótimo para aprender:

- **React** - Componentes, hooks, routing
- **Node.js** - Express, middleware, validação
- **PostgreSQL** - Schema, migrations, relationships
- **Prisma** - ORM moderno para Node.js
- **APIs REST** - Design, endpoints, status codes
- **Arquitetura Web** - Frontend/Backend/Database

---

## 💡 Dicas

1. **Leia [QUICKSTART.md](QUICKSTART.md) primeiro** - Poupa horas
2. **Quando tiver erro, procure em [TROUBLESHOOTING.md](TROUBLESHOOTING.md)**
3. **Use [API_TESTING.md](API_TESTING.md) para testar endpoints**
4. **Revise [STRUCTURE.md](STRUCTURE.md) antes de modificar código**
5. **Abra [INDEX.md](INDEX.md) quando se perder**

---

## ✅ Próximos Passos Após Começar

1. Leia [FEATURES.md](FEATURES.md) para entender funcionalidades
2. Teste API usando [API_TESTING.md](API_TESTING.md)
3. Configure email (opcional) - veja [README.md](README.md#-configuração-de-email)
4. Explore o código em `backend/src/` e `frontend/src/`
5. Considere fazer deploy com Docker

---

## 🆘 Precisa de Ajuda?

**Setup:**  
→ [QUICKSTART.md](QUICKSTART.md)

**Erros:**  
→ [TROUBLESHOOTING.md](TROUBLESHOOTING.md)

**Código:**  
→ [STRUCTURE.md](STRUCTURE.md) + [README.md](README.md)

**API:**  
→ [API_TESTING.md](API_TESTING.md)

**Tudo:**  
→ [INDEX.md](INDEX.md)

---

## 🚀 Está Pronto?

Vamos começar! Siga os **5 Passos** no topo desta página.

---

**Boa sorte! Você vai adorar! 🎉**

---

*Documentação criada em 29 de abril de 2026*  
*Última atualização: 29 de abril de 2026*
