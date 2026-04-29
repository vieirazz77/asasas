# 👥 Guia de Gestão de Equipe - Adicionar Usuários

## 🎯 Como Sua Equipe Acessa o Aplicativo

Aqui estão as instruções para você compartilhar o aplicativo com sua equipe.

---

## 📋 Opção 1: Auto-Registro (Recomendado)

**Melhor para:** Times médios a grandes, sem necessidade de controle rigoroso

### Como Funciona:
1. Cada pessoa acessa o link do aplicativo
2. Clica em **"Crie uma aqui"** ou **"Crie uma conta"**
3. Preenche Email, Senha e Nome
4. Consegue usar o aplicativo imediatamente

### Vantagens:
✅ Sem trabalho seu  
✅ Cada pessoa gerencia sua própria senha  
✅ Pode criar quantas contas quiser  

### Desvantagens:
❌ Alguém pode criar conta fake  
❌ Sem controle de quem está usando  

### Como Habilitar:
Já está habilitado! Só compartilhar o link.

---

## 🔐 Opção 2: Você Cria as Contas

**Melhor para:** Controle total, times pequenos

### Passo 1: Adicione Usuários Manualmente

Edite `backend/src/data/usuarios.json`:

```json
[
  {
    "id": 1,
    "nome": "Administrador",
    "email": "admin@empresas.com",
    "senha": "admin123"
  },
  {
    "id": 2,
    "nome": "João Silva",
    "email": "joao@empresa.com",
    "senha": "senha123"
  },
  {
    "id": 3,
    "nome": "Maria Santos",
    "email": "maria@empresa.com",
    "senha": "senha456"
  }
]
```

### Passo 2: Distribua as Credenciais

Envie para cada pessoa:
```
Olá, [NOME]

Acesso ao aplicativo:
URL: https://seu-dominio.com
Email: [seu-email]
Senha: [sua-senha]

Você pode trocar a senha após o primeiro login.
```

### Passo 3: Eles Fazem Login

1. Acessam o link
2. Entram com email e senha fornecidos
3. Mudam a senha na primeira vez (opcional)

---

## 🤖 Opção 3: Login Único (SSO) com Google

**Melhor para:** Empresas com Google Workspace, segurança aprimorada

(Implementação futura - entre em contato para ativar)

---

## 📊 Gerenciar Usuários Após o Launch

### Listar Todos os Usuários

O arquivo fica em: `backend/src/data/usuarios.json`

```bash
# Ver no terminal
cat backend/src/data/usuarios.json
```

### Desativar um Usuário

Remova a linha do usuário do arquivo JSON.

### Resetar Senha de um Usuário

1. Edite `backend/src/data/usuarios.json`
2. Encontre o usuário
3. Altere o campo `senha`
4. Salve o arquivo

Exemplo:
```json
{
  "id": 2,
  "nome": "João Silva",
  "email": "joao@empresa.com",
  "senha": "nova-senha123"
}
```

### Adicionar Novo Usuário

1. Abra `backend/src/data/usuarios.json`
2. Adicione um novo objeto na array
3. Use o próximo `id` disponível

Exemplo:
```json
{
  "id": 10,
  "nome": "Novo Usuário",
  "email": "novo@empresa.com",
  "senha": "senha123"
}
```

4. Salve e reinicie o backend:
```bash
# No terminal
npm restart
```

---

## 📧 Enviar Email Convidando Sua Equipe

Modelo de email:

```
Assunto: Acesso ao Aplicativo de Gestão de Empresas

Olá [NOME],

Você já tem acesso ao novo aplicativo de gestão de empresas e tarefas!

🔗 Acesse aqui: https://seu-dominio.com

Seus dados de acesso:
📧 Email: seu-email@empresa.com
🔐 Senha: sua-senha-inicial

Primeira vez usando?
1. Acesse o link acima
2. Digite seu email e senha
3. Explore as funcionalidades

Dúvidas?
Peça ajuda ao administrador do projeto.

Bem-vindo! 🚀
```

---

## 🔑 Regras de Senha Recomendadas

Peça à sua equipe para usar senhas fortes:

✅ **Boas senhas:**
- MuditaSenha123!
- G3st@oEmpres@s
- ProjetoABC2024!

❌ **Senhas fracas:**
- 123456
- senha
- 12345678
- abc123

---

## 📈 Limites e Requisitos

### Requisitos de Sistema

Para sua equipe usar, precisam de:
- ✅ Navegador moderno (Chrome, Firefox, Safari, Edge)
- ✅ Conexão com internet
- ✅ Email válido
- ✅ Qualquer dispositivo (PC, Mac, Tablet)

### Limites Práticos

- **Número de usuários:** Até milhares
- **Empresas por usuário:** Sem limite
- **Tarefas:** Sem limite
- **Armazenamento:** Depende do plano do banco de dados

---

## 🚨 Segurança - Dicas Importantes

1. **Não compartilhe credenciais no grupo do WhatsApp**
   - Envie por email criptografado ou pessoalmente

2. **Senhas não devem ser iguais**
   - Cada pessoa deve ter senha única

3. **Mude senhas regularmente**
   - A cada 3-6 meses

4. **Implemente autenticação de dois fatores (futura melhoria)**
   - Adiciona camada extra de segurança

5. **Monitore acessos**
   - Veja quem está usando quando

---

## 🔄 Processo Recomendado

### Para Time Pequeno (2-5):
👉 **Opção 2** - Você cria as contas

### Para Time Médio (6-15):
👉 **Opção 1** - Auto-registro com validação posterior

### Para Time Grande (15+):
👉 **Opção 3** - SSO com Google (quando implementado)

---

## 📞 FAQ da Equipe

**P: Posso trocar minha senha?**
R: Sim! (Funcionalidade em desenvolvimento)

**P: Esqueci minha senha?**
R: Peça ao administrador para resetar

**P: Posso usar em múltiplos navegadores?**
R: Sim, faça login em qualquer lugar

**P: Minha conta é segura?**
R: Sim, use senhas fortes

**P: Posso deletar uma empresa por acidente?**
R: Será pedida confirmação primeiro

---

## 🎯 Próximas Melhorias

- [ ] Recuperação de senha por email
- [ ] Autenticação de dois fatores (2FA)
- [ ] SSO com Google/Microsoft
- [ ] Logs de acesso
- [ ] Gerenciamento de permissões

---

Sua equipe está pronta para usar! 🎉
