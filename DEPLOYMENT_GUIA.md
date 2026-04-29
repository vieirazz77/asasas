# 🚀 Guia de Hospedagem - Publicar Online

## 📌 Opções de Hospedagem

Aqui estão as opções mais fáceis para publicar seu aplicativo online para sua equipe.

---

## ✅ Opção 1: Vercel (RECOMENDADO - Mais Fácil)

**Melhor para:** Startups, pequenos times, desenvolvimento rápido

### Vantagens:
✅ Grátis até 100GB de tráfego/mês  
✅ Deploy automático do GitHub  
✅ SSL/HTTPS incluído  
✅ Muito rápido  

### Como Fazer:

#### Passo 1: Preparar o Backend

1. Instale Vercel CLI:
```bash
npm install -g vercel
```

2. Crie arquivo `vercel.json` na raiz do projeto `backend/`:
```json
{
  "version": 2,
  "builds": [
    {
      "src": "src/server.js",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "src/server.js"
    }
  ],
  "env": {
    "DATABASE_URL": "@database_url",
    "PORT": "3001"
  }
}
```

3. Deploy do backend:
```bash
cd backend
vercel --prod
```

#### Passo 2: Preparar o Frontend

1. Na raiz do `frontend/`, crie `.env.production`:
```
REACT_APP_API_URL=https://seu-backend.vercel.app
```

2. Build do frontend:
```bash
cd frontend
npm run build
```

3. Deploy do frontend:
```bash
cd frontend
vercel --prod
```

---

## ✅ Opção 2: Render (Fácil, Grátis)

**Melhor para:** Testes rápidos, prototipagem

### Como Fazer:

1. Acesse https://render.com
2. Crie conta com GitHub
3. Clique em "New Web Service"
4. Conecte seu repositório
5. Preencha os dados:
   - **Name:** seu-app-backend
   - **Environment:** Node
   - **Build Command:** `npm install`
   - **Start Command:** `node src/server.js`
6. Clique em "Create Web Service"

---

## ✅ Opção 3: Heroku (Com Cartão Crédito)

**Melhor para:** Produção estável, aplicativos profissionais

### Como Fazer:

1. Instale Heroku CLI:
```bash
npm install -g heroku
```

2. Faça login:
```bash
heroku login
```

3. Crie aplicação:
```bash
heroku create seu-app-backend
```

4. Configure variáveis:
```bash
heroku config:set DATABASE_URL=postgresql://...
```

5. Deploy:
```bash
git push heroku main
```

---

## ✅ Opção 4: Railway (Fácil, Teste Grátis)

**Melhor para:** Prototipagem rápida com banco de dados

### Como Fazer:

1. Acesse https://railway.app
2. Crie conta com GitHub
3. Crie novo projeto
4. Adicione "PostgreSQL"
5. Conecte seu repositório
6. Railway faz deploy automático

---

## 📊 Comparação

| Plataforma | Preço | Facilidade | Melhor Para |
|-----------|-------|-----------|-----------|
| **Vercel** | Grátis | ⭐⭐⭐⭐⭐ | Frontend + API simples |
| **Render** | Grátis | ⭐⭐⭐⭐ | Testes rápidos |
| **Railway** | Grátis (teste) | ⭐⭐⭐⭐ | Prototipagem |
| **Heroku** | $5+/mês | ⭐⭐⭐ | Produção estável |
| **AWS** | Variável | ⭐⭐ | Aplicações grandes |

---

## 🛠️ Checklist Pré-Deploy

Antes de publicar, verifique:

- [ ] Arquivo `.env` com variáveis de ambiente
- [ ] Banco de dados PostgreSQL configurado
- [ ] CORS configurado para seu domínio
- [ ] Email SMTP configurado (para alertas)
- [ ] Senha de usuários criptografadas (bcrypt)
- [ ] Variáveis sensíveis em variáveis de ambiente
- [ ] Testes funcionando localmente

---

## 🔒 Segurança Para Produção

Antes de publicar, implemente:

1. **Hash de Senhas** (bcrypt)
```bash
npm install bcryptjs
```

2. **JWT para Tokens**
```bash
npm install jsonwebtoken
```

3. **CORS Restritivo**
```javascript
app.use(cors({
  origin: 'https://seu-dominio.com',
  credentials: true,
}));
```

4. **Rate Limiting**
```bash
npm install express-rate-limit
```

5. **Variáveis de Ambiente**
- Nunca commitar `.env` com dados sensíveis
- Usar `.env.example` como modelo

---

## 📝 Arquivo `.env.example` para Equipe

Crie um arquivo `backend/.env.example`:

```
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/empresas_tarefas_db

# Email
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=seu-email@gmail.com
EMAIL_PASSWORD=sua-senha-app

# Server
PORT=5000
NODE_ENV=production
FRONTEND_URL=https://seu-dominio.com

# JWT
JWT_SECRET=uma-chave-secreta-muito-forte

# Email para alertas
ALERT_EMAIL=seu-email@gmail.com
ALERT_JOB_HOUR=8
ALERT_JOB_MINUTE=0
```

---

## 🚀 Próximas Etapas

1. Escolha uma plataforma
2. Configure seu banco de dados
3. Implemente segurança (bcrypt, JWT)
4. Compartilhe o link com sua equipe
5. Crie documentação interna

---

## 📞 Suporte

- **Vercel Docs:** https://vercel.com/docs
- **Render Docs:** https://render.com/docs
- **Railway Docs:** https://docs.railway.app
- **Heroku Docs:** https://devcenter.heroku.com

Pronto para publicar seu aplicativo! 🎉
