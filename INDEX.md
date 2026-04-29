# 🎯 Guia de Navegação - Onde Encontrar O Quê

Bem-vindo ao **Sistema de Gestão de Empresas e Tarefas**! Use este guia para encontrar o que precisa.

---

## 🚀 Começando Agora

Se você está começando agora, siga nesta ordem:

1. **[QUICKSTART.md](QUICKSTART.md)** - Instruções para rodar em 5 minutos
2. **[README.md](README.md)** - Documentação completa do projeto
3. **Inicie o servidor e acesse http://localhost:3000**

---

## 📚 Documentação por Tema

### 🔧 Setup e Instalação
- **[QUICKSTART.md](QUICKSTART.md)** - Guia rápido (recomendado)
- **[README.md](README.md#-instalação)** - Instruções detalhadas
- **[setup.sh](setup.sh)** - Script automático (Linux/Mac)
- **[setup.bat](setup.bat)** - Script automático (Windows)

### 🎨 Interface e Funcionalidades
- **[FEATURES.md](FEATURES.md)** - O que o sistema faz
- **[README.md](README.md#-funcionalidades)** - Detalhes técnicos
- Acesse http://localhost:3000 para ver a interface

### 💻 Desenvolvimento

#### Backend
- **[README.md](README.md#backend)** - Visão geral do backend
- **[backend/package.json](backend/package.json)** - Dependências
- **[backend/src/server.js](backend/src/server.js)** - Arquivo principal
- **[backend/src/routes/](backend/src/routes/)** - Endpoints da API

#### Frontend
- **[README.md](README.md#frontend)** - Visão geral do frontend
- **[frontend/package.json](frontend/package.json)** - Dependências
- **[frontend/src/App.jsx](frontend/src/App.jsx)** - Arquivo principal
- **[frontend/src/pages/](frontend/src/pages/)** - Páginas principais

#### Banco de Dados
- **[database/schema.sql](database/schema.sql)** - Estrutura das tabelas
- **[database/seed.sql](database/seed.sql)** - Dados de teste
- **[backend/src/prisma/schema.prisma](backend/src/prisma/schema.prisma)** - Schema Prisma

### 📡 API e Testes
- **[API_TESTING.md](API_TESTING.md)** - Guia completo com exemplos curl
- **[README.md](README.md#-endpoints-da-api)** - Lista de endpoints
- Use [Postman](https://www.postman.com/) ou [Insomnia](https://insomnia.rest/) para testar

### 🆘 Resolução de Problemas
- **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** - Soluções para erros comuns
- **[README.md](README.md#-troubleshooting)** - Guia de erros
- **Checklist em [TROUBLESHOOTING.md](TROUBLESHOOTING.md#-checklist-de-verificação)**

### 📁 Estrutura do Projeto
- **[STRUCTURE.md](STRUCTURE.md)** - Explicação de cada pasta e arquivo
- **[FILES_CREATED.md](FILES_CREATED.md)** - Lista de todos os arquivos criados
- Veja [FEATURES.md](FEATURES.md#-componentes-do-backend) para detalhes dos componentes

### 🐳 Docker
- **[docker-compose.yml](docker-compose.yml)** - Orquestração
- **[backend/Dockerfile](backend/Dockerfile)** - Imagem do backend
- **[frontend/Dockerfile](frontend/Dockerfile)** - Imagem do frontend
- **[README.md](README.md#deploy-em-produção)** - Instruções de deploy

---

## 🎯 Por Caso de Uso

### Quero rodar o projeto localmente
→ [QUICKSTART.md](QUICKSTART.md) + [setup.sh](setup.sh) ou [setup.bat](setup.bat)

### Quero entender como funciona
→ [README.md](README.md) + [FEATURES.md](FEATURES.md) + [STRUCTURE.md](STRUCTURE.md)

### Quero testar a API
→ [API_TESTING.md](API_TESTING.md) com exemplos curl

### Estou com erro e não sei o que fazer
→ [TROUBLESHOOTING.md](TROUBLESHOOTING.md)

### Quero modificar o código
→ [STRUCTURE.md](STRUCTURE.md) para entender a estrutura + [backend/src/](backend/src/) e [frontend/src/](frontend/src/)

### Quero fazer deploy em produção
→ [README.md](README.md#-deploy-em-produção) + [docker-compose.yml](docker-compose.yml)

### Quero configurar alertas por email
→ [README.md](README.md#-configuração-de-email) + [backend/src/config/email.js](backend/src/config/email.js)

### Quero adicionar funcionalidades
→ Entender [STRUCTURE.md](STRUCTURE.md) + [FEATURES.md](FEATURES.md) + código em [backend/src/](backend/src/) e [frontend/src/](frontend/src/)

---

## 📊 Arquivos Importantes por Localização

### Raiz do Projeto
```
README.md               # Documentação principal ⭐
QUICKSTART.md           # Guia rápido ⭐
FEATURES.md             # O que faz
STRUCTURE.md            # Estrutura das pastas
API_TESTING.md          # Testes com exemplos curl
TROUBLESHOOTING.md      # Resolver problemas ⭐
FILES_CREATED.md        # Lista de arquivos
setup.sh / setup.bat    # Scripts de setup automático
docker-compose.yml      # Docker
.gitignore              # Git
```

### Backend ([backend/](backend/))
```
src/server.js                    # Arquivo principal ⭐
src/routes/empresas.js           # Rotas de empresas
src/routes/tarefas.js            # Rotas de tarefas
src/controllers/                 # Lógica de negócio
src/config/email.js              # Email (alertas) ⭐
src/jobs/alertJob.js             # Job agendado ⭐
src/prisma/schema.prisma         # Schema do banco ⭐
.env.example                      # Exemplo .env ⭐
package.json                      # Dependências
```

### Frontend ([frontend/](frontend/))
```
src/App.jsx                      # Componente raiz
src/pages/TelaInicial.jsx        # Tela inicial ⭐
src/pages/TelaDetalhes.jsx       # Detalhes empresa ⭐
src/components/                  # Componentes
src/services/api.js              # Cliente API ⭐
src/styles/                      # CSS
.env.example                      # Exemplo .env
package.json                      # Dependências
```

### Banco de Dados ([database/](database/))
```
schema.sql                        # Schema SQL puro
seed.sql                          # Dados de teste
```

⭐ = Arquivos mais importantes para começar

---

## 🔍 Busca Rápida

### Quero encontrar... digite aqui!

- **Criar empresa** → [FEATURES.md](FEATURES.md#2-criar-empresa) ou [backend/src/controllers/empresaController.js](backend/src/controllers/empresaController.js)
- **Criar tarefa** → [FEATURES.md](FEATURES.md#2-criar-tarefa) ou [backend/src/controllers/tarefaController.js](backend/src/controllers/tarefaController.js)
- **Buscar empresa** → [API_TESTING.md](API_TESTING.md#3-buscar-empresas) ou [backend/src/routes/empresas.js](backend/src/routes/empresas.js)
- **Email de alerta** → [backend/src/services/emailService.js](backend/src/services/emailService.js)
- **Job agendado** → [backend/src/jobs/alertJob.js](backend/src/jobs/alertJob.js)
- **Banco de dados** → [database/schema.sql](database/schema.sql) ou [backend/src/prisma/schema.prisma](backend/src/prisma/schema.prisma)
- **Tela de empresas** → [frontend/src/pages/TelaInicial.jsx](frontend/src/pages/TelaInicial.jsx)
- **Tela de detalhes** → [frontend/src/pages/TelaDetalhes.jsx](frontend/src/pages/TelaDetalhes.jsx)
- **Componente de tarefa** → [frontend/src/components/TarefaCard.jsx](frontend/src/components/TarefaCard.jsx)
- **API client** → [frontend/src/services/api.js](frontend/src/services/api.js)

---

## ⚡ Atalhos Importantes

| Ação | Comando |
|------|---------|
| Iniciar rápido | Ver [QUICKSTART.md](QUICKSTART.md) |
| Setup automático | `bash setup.sh` ou `setup.bat` |
| Rodar backend | `cd backend && npm run dev` |
| Rodar frontend | `cd frontend && npm start` |
| Abrir Prisma Studio | `cd backend && npx prisma studio` |
| Testar API | Ver [API_TESTING.md](API_TESTING.md) |
| Ver banco | `psql -d empresas_tarefas_db` |
| Docker | `docker-compose up` |

---

## 📱 Navegação no Projeto

```
Você está aqui ← GUIA DE NAVEGAÇÃO

├─ Primeiros Passos
│  ├─ [QUICKSTART.md](QUICKSTART.md) ⭐
│  └─ [README.md](README.md)
│
├─ Documentação Técnica
│  ├─ [FEATURES.md](FEATURES.md)
│  ├─ [STRUCTURE.md](STRUCTURE.md)
│  ├─ [API_TESTING.md](API_TESTING.md)
│  ├─ [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
│  └─ [FILES_CREATED.md](FILES_CREATED.md)
│
├─ Backend
│  ├─ [backend/src/server.js](backend/src/server.js)
│  ├─ [backend/src/routes/](backend/src/routes/)
│  ├─ [backend/src/controllers/](backend/src/controllers/)
│  └─ [backend/.env.example](backend/.env.example)
│
├─ Frontend
│  ├─ [frontend/src/App.jsx](frontend/src/App.jsx)
│  ├─ [frontend/src/pages/](frontend/src/pages/)
│  ├─ [frontend/src/components/](frontend/src/components/)
│  └─ [frontend/.env.example](frontend/.env.example)
│
├─ Banco de Dados
│  ├─ [database/schema.sql](database/schema.sql)
│  └─ [database/seed.sql](database/seed.sql)
│
└─ Deploy
   ├─ [docker-compose.yml](docker-compose.yml)
   ├─ [setup.sh](setup.sh)
   └─ [setup.bat](setup.bat)
```

---

## ✅ Checklist para Novo Usuário

- [ ] Li [QUICKSTART.md](QUICKSTART.md)
- [ ] Executei setup.sh ou setup.bat
- [ ] Backend rodando em http://localhost:5000
- [ ] Frontend rodando em http://localhost:3000
- [ ] Criei primeira empresa
- [ ] Criei primeira tarefa
- [ ] Testei búsca
- [ ] Li [FEATURES.md](FEATURES.md)
- [ ] Entendi a [STRUCTURE.md](STRUCTURE.md)
- [ ] Pronto para desenvolver! 🎉

---

## 🆘 Ajuda Rápida

**Não sei por onde começar:**
→ Vá para [QUICKSTART.md](QUICKSTART.md)

**Tenho erro e não sei o que fazer:**
→ Vá para [TROUBLESHOOTING.md](TROUBLESHOOTING.md)

**Quero entender o código:**
→ Vá para [STRUCTURE.md](STRUCTURE.md)

**Quero testar a API:**
→ Vá para [API_TESTING.md](API_TESTING.md)

**Quero saber o que o sistema faz:**
→ Vá para [FEATURES.md](FEATURES.md)

**Quero fazer deploy:**
→ Vá para [README.md](README.md#-deploy-em-produção)

---

**Dica**: Use Ctrl+F para procurar neste arquivo!

**Última atualização**: 29 de abril de 2026

Aproveite! 🚀
