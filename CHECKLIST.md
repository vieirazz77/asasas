# ✅ CHECKLIST DE INICIALIZAÇÃO

Use este checklist para garantir que tudo está funcionando.

---

## 🔍 Verificação Pré-Requisitos

### Sistema Operacional
- [ ] Windows 10+, macOS 10.14+, ou Linux (Ubuntu 18+)
- [ ] Acesso como administrador/sudo (para instalar programas)
- [ ] Mínimo 2 GB RAM disponível
- [ ] Conexão com internet estável

### Node.js
- [ ] Node.js 16+ instalado
  ```bash
  node -v  # Deve exibir v16.0.0 ou superior
  npm -v   # Deve exibir 7.0.0 ou superior
  ```

### PostgreSQL
- [ ] PostgreSQL 12+ instalado
  ```bash
  psql --version  # Deve exibir versão 12+
  ```
- [ ] PostgreSQL rodando
  ```bash
  psql -U postgres -c "SELECT 1"  # Deve conectar sem erro
  ```

### Git (Opcional)
- [ ] Git instalado
  ```bash
  git --version
  ```

---

## 📦 Verificação de Download/Projeto

- [ ] Pasta `empresas-tarefas-app/` criada
- [ ] Todos os arquivos presentes:
  ```bash
  ls -la empresas-tarefas-app/
  # Deve listar README.md, QUICKSTART.md, backend/, frontend/, etc
  ```

---

## 🚀 Instalação - Backend

### Dependências
- [ ] Entrar na pasta backend
  ```bash
  cd empresas-tarefas-app/backend
  ```

- [ ] Instalar npm packages
  ```bash
  npm install
  # Deve completar sem erros
  ```

### Configuração
- [ ] Copiar .env.example para .env
  ```bash
  cp .env.example .env
  ```

- [ ] Editar .env com informações corretas
  ```bash
  # Editar backend/.env:
  # DATABASE_URL=postgresql://postgres:SENHA@localhost:5432/empresas_tarefas_db
  # EMAIL_USER=seu-email@gmail.com
  # EMAIL_PASSWORD=sua-senha-app
  ```

### Banco de Dados
- [ ] Criar banco de dados
  ```bash
  psql -U postgres -c "CREATE DATABASE empresas_tarefas_db;"
  ```

- [ ] Executar migrations
  ```bash
  npx prisma migrate dev --name init
  # Deve criar tabelas sem erro
  ```

- [ ] Verificar schema
  ```bash
  npx prisma studio
  # Deve abrir interface gráfica do Prisma
  ```

---

## 💻 Instalação - Frontend

### Dependências
- [ ] Entrar na pasta frontend
  ```bash
  cd ../frontend
  ```

- [ ] Instalar npm packages
  ```bash
  npm install
  # Deve completar sem erros
  ```

### Configuração
- [ ] Copiar .env.example para .env (se necessário)
  ```bash
  cp .env.example .env
  ```

---

## 🎯 Testes Locais

### Health Check Backend
- [ ] Iniciar backend
  ```bash
  cd backend
  npm run dev
  # Deve exibir: "✓ Servidor rodando na porta 5000"
  ```

- [ ] Verificar health
  ```bash
  curl http://localhost:5000/health
  # Deve retornar: {"status":"OK","message":"Backend está rodando"}
  ```

- [ ] Listar empresas (vazio)
  ```bash
  curl http://localhost:5000/api/empresas
  # Deve retornar: []
  ```

### Health Check Frontend
- [ ] Em novo terminal, iniciar frontend
  ```bash
  cd frontend
  npm start
  # Deve abrir http://localhost:3000 automaticamente
  ```

- [ ] Verificar se página carrega
  - [ ] Browser abre em http://localhost:3000
  - [ ] Vê "Gestão de Empresas e Tarefas" como título
  - [ ] Vê campos de busca e botão "+ Nova Empresa"

---

## 🧪 Teste Funcional - Básico

### Criar Empresa
- [ ] Clicar em "+ Nova Empresa"
- [ ] Preencher formulário:
  - [ ] Nome: "Empresa Teste"
  - [ ] Responsável: "João Silva"
  - [ ] Email: "teste@empresa.com"
  - [ ] Telefone: "(11) 99999-9999"
- [ ] Clicar "Criar Empresa"
- [ ] Empresa aparece na galeria
- [ ] Backend console mostra criação

### Criar Tarefa
- [ ] Clicar em "Ver Detalhes" da empresa
- [ ] Clicar em "+ Nova Tarefa"
- [ ] Preencher formulário:
  - [ ] Título: "Tarefa Teste"
  - [ ] Descrição: "Descrição da tarefa"
  - [ ] Data: Selecionar dia futuro
- [ ] Clicar "Criar Tarefa"
- [ ] Tarefa aparece na lista
- [ ] Backend console mostra criação

### Buscar
- [ ] Voltar para tela inicial
- [ ] Digitar "Empresa" no campo de busca
- [ ] Resultado filtra em tempo real
- [ ] Limpar busca

### Filtrar Tarefas
- [ ] Entrar em detalhes da empresa novamente
- [ ] Clicar em "Filtro por Status"
- [ ] Selecionar "Pendente"
- [ ] Lista filtra corretamente
- [ ] Selecionar "Todos" para voltar

---

## 📧 Teste de Email (Opcional)

### Configurar Email (Gmail)
- [ ] Habilitar 2FA na conta Google
- [ ] Gerar Senha de Aplicativo:
  - [ ] Ir em myaccount.google.com/apppasswords
  - [ ] Selecionar App = "Mail" e Device = "Windows/Mac/Linux"
  - [ ] Copiar senha gerada
- [ ] Editar backend/.env:
  ```bash
  EMAIL_USER=seu-email@gmail.com
  EMAIL_PASSWORD=sua-senha-app-16-caracteres
  ```
- [ ] Restart backend: `npm run dev`

### Testar Envio
- [ ] Criar tarefa com vencimento hoje
- [ ] Esperar execução do job (ou forçar)
- [ ] Verificar email

---

## 🔍 Diagnóstico de Problemas

### Se Backend não inicia
- [ ] [ ] Verificar porta 5000 em uso
  ```bash
  lsof -i :5000  # Linux/Mac
  netstat -ano | findstr :5000  # Windows
  ```
- [ ] [ ] Verificar .env correto
  ```bash
  cat backend/.env
  ```
- [ ] [ ] Verificar PostgreSQL rodando
  ```bash
  psql -U postgres -c "SELECT 1"
  ```

### Se Frontend não abre
- [ ] [ ] Verificar porta 3000 em uso
  ```bash
  lsof -i :3000  # Linux/Mac
  netstat -ano | findstr :3000  # Windows
  ```
- [ ] [ ] Limpar cache Node
  ```bash
  cd frontend
  rm -rf node_modules
  npm install
  ```

### Se Banco não conecta
- [ ] [ ] Verificar PostgreSQL rodando
- [ ] [ ] Verificar DATABASE_URL em .env
- [ ] [ ] Testar conexão direta
  ```bash
  psql -U postgres -h localhost -d empresas_tarefas_db
  ```

---

## 📋 Lista Final de Verificação

Antes de usar em produção:

### Código
- [ ] Revisou backend/src/config/
- [ ] Revisou frontend/src/services/api.js
- [ ] Revisou variáveis de ambiente
- [ ] Removeu console.log de debug
- [ ] Sem senhas no git

### Banco de Dados
- [ ] Migrations executadas
- [ ] Schema revisado
- [ ] Índices presentes
- [ ] Backup configurado (produção)

### Email
- [ ] Credenciais SMTP válidas
- [ ] Teste de envio realizado
- [ ] Template HTML OK

### Alertas
- [ ] Job agendado funcionando
- [ ] Horário configurado corretamente
- [ ] Email de alerta testado

### Performance
- [ ] Sem console errors/warnings
- [ ] API responde rápido (<100ms)
- [ ] Frontend carrega rápido (<1s)

### Documentação
- [ ] README atualizado
- [ ] .env.example atualizado
- [ ] Instruções claras

### Segurança
- [ ] CORS configurado
- [ ] Sem dados sensíveis em código
- [ ] Variáveis de ambiente em .gitignore
- [ ] Senhas fortes

---

## 🚢 Pronto para Produção?

Se todos os itens acima estão marcados:

✅ **Você está pronto para usar o sistema!**

### Próximas Ações
1. Fazer backup do banco
2. Fazer deploy (Docker ou servidor)
3. Testar endpoints principais
4. Monitorar logs
5. Configurar alertas de erro (opcional)

---

## 🆘 Suporte

Se algo falhar:

1. **Copie a mensagem de erro exata**
2. **Procure em [TROUBLESHOOTING.md](TROUBLESHOOTING.md)**
3. **Execute o comando de teste apropriado**
4. **Siga as instruções passo a passo**

---

## 📊 Resumo de Status

```
╔═══════════════════════════════════════════╗
║        STATUS DO PROJETO                  ║
╠═══════════════════════════════════════════╣
║ Pré-requisitos        [ ] ◻️ ◻️ ◻️ ◻️     ║
║ Backend Install       [ ] ◻️ ◻️ ◻️ ◻️     ║
║ Database Setup        [ ] ◻️ ◻️ ◻️ ◻️     ║
║ Frontend Install      [ ] ◻️ ◻️ ◻️ ◻️     ║
║ Testes Básicos        [ ] ◻️ ◻️ ◻️ ◻️     ║
║ Email (Opcional)      [ ] ◻️ ◻️ ◻️ ◻️     ║
║ Segurança             [ ] ◻️ ◻️ ◻️ ◻️     ║
║                                           ║
║ PRONTO PARA USAR?     ☑️ SIM / ☐ NÃO    ║
╚═══════════════════════════════════════════╝
```

---

**Última atualização**: 29 de abril de 2026

Aproveite o sistema! 🎉
