# 🔐 Guia de Login - Acesso Simplificado

## ✅ Como Entrar no Aplicativo

Agora o aplicativo tem uma **tela de login simplificada** para proteger seus dados!

### 📌 Opção 1: Login com Credenciais Padrão (Recomendado)

Use as credenciais padrão para acessar:

**Email:** `admin@empresas.com`  
**Senha:** `admin123`

**Passos:**
1. Acesse o aplicativo em `http://localhost:3000`
2. Na tela de login, preencha os campos
3. Clique em **"Entrar"**
4. Pronto! Você será redirecionado para o aplicativo

---

### ⚡ Opção 2: Entrada Rápida (Mais Fácil)

Se não quiser digitar credenciais, use:

1. Na tela de login, clique em **"⚡ Entrar Rapidamente"**
2. Você será imediatamente redirecionado para o aplicativo

**Nota:** Esta opção é útil para testes e desenvolvimento rápido.

---

## 👤 Usuários Disponíveis

| Email | Senha | Descrição |
|-------|-------|-----------|
| `admin@empresas.com` | `admin123` | Administrador (padrão) |
| `user@empresas.com` | `user123` | Usuário comum |

---

## 🚪 Como Sair (Logout)

1. Na página principal (com suas empresas), procure no canto superior direito
2. Clique em **"Sair"** ou no botão de logout
3. Você será redirecionado para a tela de login

---

## 🔧 Personalizar Credenciais

Se quiser adicionar mais usuários ou alterar as credenciais padrão:

**Arquivo:** `backend/src/routes/auth.js`

Procure por:
```javascript
const usuariosValidos = [
  { id: 1, email: 'admin@empresas.com', senha: 'admin123', nome: 'Administrador' },
  { id: 2, email: 'user@empresas.com', senha: 'user123', nome: 'Usuário' },
];
```

Edite email, senha e nome conforme necessário, depois reinicie o backend!

---

## 🛠️ Arquivos Modificados

### Frontend
- `frontend/src/pages/TelaLogin.jsx` - Página de login
- `frontend/src/components/ProtecaoRota.jsx` - Proteção de rotas
- `frontend/src/App.jsx` - Rotas e autenticação
- `frontend/src/styles/TelaLogin.css` - Estilos da página de login

### Backend
- `backend/src/routes/auth.js` - Rotas de autenticação
- `backend/src/server.js` - Integração da rota de auth

---

## 💡 Dicas

✅ **Entrada Rápida** é recomendada para desenvolver e testar  
✅ **Login com Credenciais** é melhor para proteger seus dados  
✅ Credenciais são verificadas no backend de forma simples (sem banco de dados complexo)

---

## ⚠️ Próximos Passos (Futuro)

Para segurança em produção:
- Implementar JWT (JSON Web Tokens)
- Usar banco de dados para armazenar usuários
- Implementar hash de senhas (bcrypt)
- Adicionar 2FA (autenticação de dois fatores)

---

**Seu acesso ao aplicativo agora é mais seguro e fácil!** 🎉
