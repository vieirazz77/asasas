# 📡 Guia de Testes da API

## 🌐 Base URL

```
http://localhost:5000/api
```

## 📋 Empresas Endpoints

### 1. Listar Todas as Empresas

**Request:**
```bash
curl -X GET http://localhost:5000/api/empresas
```

**Response (200):**
```json
[
  {
    "id": 1,
    "title": "TechCorp Brasil",
    "responsavel": "João Silva",
    "email": "joao@techcorp.com.br",
    "telefone": "(11) 98765-4321",
    "observacoes": "Empresa especializada em desenvolvimento de software",
    "createdAt": "2024-05-01T10:00:00Z",
    "updatedAt": "2024-05-01T10:00:00Z",
    "tarefas": [...]
  }
]
```

---

### 2. Obter Empresa por ID

**Request:**
```bash
curl -X GET http://localhost:5000/api/empresas/1
```

**Response (200):**
```json
{
  "id": 1,
  "title": "TechCorp Brasil",
  "responsavel": "João Silva",
  "email": "joao@techcorp.com.br",
  "telefone": "(11) 98765-4321",
  "observacoes": "Empresa especializada em desenvolvimento de software",
  "tarefas": [
    {
      "id": 1,
      "title": "Implementar API REST",
      "status": "Em andamento",
      ...
    }
  ]
}
```

---

### 3. Buscar Empresas

**Request:**
```bash
curl -X GET "http://localhost:5000/api/empresas/search?q=TechCorp"
```

**Response (200):**
```json
[
  {
    "id": 1,
    "title": "TechCorp Brasil",
    ...
  }
]
```

---

### 4. Criar Empresa

**Request:**
```bash
curl -X POST http://localhost:5000/api/empresas \
  -H "Content-Type: application/json" \
  -d '{
    "title": "NovaEmpresa Ltda",
    "responsavel": "Maria Santos",
    "email": "maria@novaempresa.com.br",
    "telefone": "(21) 99876-5432",
    "observacoes": "Empresa de consultoria"
  }'
```

**Response (201):**
```json
{
  "id": 6,
  "title": "NovaEmpresa Ltda",
  "responsavel": "Maria Santos",
  "email": "maria@novaempresa.com.br",
  "telefone": "(21) 99876-5432",
  "observacoes": "Empresa de consultoria",
  "createdAt": "2024-05-15T14:30:00Z",
  "updatedAt": "2024-05-15T14:30:00Z"
}
```

**Erros:**
- `400`: Campos obrigatórios faltando
- `400`: Empresa com este nome já existe

---

### 5. Atualizar Empresa

**Request:**
```bash
curl -X PUT http://localhost:5000/api/empresas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "title": "TechCorp Brasil Atualizado",
    "responsavel": "João Silva Santos",
    "email": "joao.silva@techcorp.com.br",
    "telefone": "(11) 98765-4322",
    "observacoes": "Empresa de software - Atualizado"
  }'
```

**Response (200):**
```json
{
  "id": 1,
  "title": "TechCorp Brasil Atualizado",
  ...
}
```

---

### 6. Deletar Empresa

**Request:**
```bash
curl -X DELETE http://localhost:5000/api/empresas/1
```

**Response (200):**
```json
{
  "message": "Empresa deletada com sucesso"
}
```

---

## 📝 Tarefas Endpoints

### 1. Listar Todas as Tarefas

**Request:**
```bash
curl -X GET http://localhost:5000/api/tarefas
```

**Response (200):**
```json
[
  {
    "id": 1,
    "title": "Implementar API REST",
    "descricao": "Criar endpoints para gerenciamento de usuários",
    "dataCriacao": "2024-05-01T10:00:00Z",
    "dataVencimento": "2024-05-08T23:59:59Z",
    "status": "Em andamento",
    "empresaId": 1,
    "empresa": {
      "id": 1,
      "title": "TechCorp Brasil",
      ...
    }
  }
]
```

---

### 2. Listar Tarefas com Filtros

**Por Empresa:**
```bash
curl -X GET "http://localhost:5000/api/tarefas?empresaId=1"
```

**Por Status:**
```bash
curl -X GET "http://localhost:5000/api/tarefas?status=Pendente"
```

**Combinado:**
```bash
curl -X GET "http://localhost:5000/api/tarefas?empresaId=1&status=Em%20andamento"
```

**Por Data:**
```bash
curl -X GET "http://localhost:5000/api/tarefas?dataVencimento=2024-05-15"
```

---

### 3. Obter Tarefa por ID

**Request:**
```bash
curl -X GET http://localhost:5000/api/tarefas/1
```

**Response (200):**
```json
{
  "id": 1,
  "title": "Implementar API REST",
  "descricao": "Criar endpoints para gerenciamento de usuários",
  "dataCriacao": "2024-05-01T10:00:00Z",
  "dataVencimento": "2024-05-08T23:59:59Z",
  "status": "Em andamento",
  "empresaId": 1,
  "empresa": { ... }
}
```

---

### 4. Buscar Tarefas

**Request:**
```bash
curl -X GET "http://localhost:5000/api/tarefas/search?q=API"
```

**Response (200):**
```json
[
  {
    "id": 1,
    "title": "Implementar API REST",
    ...
  }
]
```

---

### 5. Tarefas Próximas ao Vencimento

**Request (padrão: 3 dias):**
```bash
curl -X GET http://localhost:5000/api/tarefas/proximas/listar
```

**Com parâmetro (7 dias):**
```bash
curl -X GET "http://localhost:5000/api/tarefas/proximas/listar?dias=7"
```

**Response (200):**
```json
[
  {
    "id": 1,
    "title": "Tarefa Urgente",
    "dataVencimento": "2024-05-17T23:59:59Z",
    "status": "Pendente",
    ...
  }
]
```

---

### 6. Tarefas Atrasadas

**Request:**
```bash
curl -X GET http://localhost:5000/api/tarefas/atrasadas/listar
```

**Response (200):**
```json
[
  {
    "id": 2,
    "title": "Tarefa Atrasada",
    "dataVencimento": "2024-04-01T23:59:59Z",
    "status": "Pendente",
    ...
  }
]
```

---

### 7. Criar Tarefa

**Request:**
```bash
curl -X POST http://localhost:5000/api/tarefas \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Nova Tarefa",
    "descricao": "Descrição detalhada da nova tarefa",
    "dataVencimento": "2024-06-01",
    "empresaId": 1,
    "status": "Pendente"
  }'
```

**Response (201):**
```json
{
  "id": 11,
  "title": "Nova Tarefa",
  "descricao": "Descrição detalhada da nova tarefa",
  "dataCriacao": "2024-05-15T14:30:00Z",
  "dataVencimento": "2024-06-01T00:00:00Z",
  "status": "Pendente",
  "empresaId": 1,
  "empresa": { ... }
}
```

---

### 8. Atualizar Tarefa

**Request:**
```bash
curl -X PUT http://localhost:5000/api/tarefas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Implementar API REST - Atualizado",
    "descricao": "Criar endpoints para gerenciamento de usuários e autenticação",
    "dataVencimento": "2024-05-20",
    "status": "Concluído"
  }'
```

**Response (200):**
```json
{
  "id": 1,
  "title": "Implementar API REST - Atualizado",
  ...
}
```

---

### 9. Deletar Tarefa

**Request:**
```bash
curl -X DELETE http://localhost:5000/api/tarefas/1
```

**Response (200):**
```json
{
  "message": "Tarefa deletada com sucesso"
}
```

---

## 🧪 Testar Emails de Alerta

### Forçar Execução do Job de Alertas

Os alertas são enviados automaticamente no horário agendado, mas para testar:

1. **Editar .env do backend:**
   ```
   ALERT_JOB_HOUR=seu-hora-atual
   ALERT_JOB_MINUTE=seu-minuto-atual+1
   ```

2. **Criar tarefa com vencimento hoje/amanhã:**
   ```bash
   curl -X POST http://localhost:5000/api/tarefas \
     -H "Content-Type: application/json" \
     -d '{
       "title": "Tarefa Teste Alerta",
       "descricao": "Tarefa para teste de alerta",
       "dataVencimento": "2024-05-15",
       "empresaId": 1
     }'
   ```

3. **Verificar logs do backend** para confirmar envio

---

## 📊 Códigos de Status HTTP

| Código | Significado |
|--------|-------------|
| 200 | OK - Sucesso |
| 201 | Created - Recurso criado |
| 400 | Bad Request - Erro na requisição |
| 404 | Not Found - Recurso não encontrado |
| 500 | Internal Server Error - Erro do servidor |

---

## 🔐 Dicas de Teste

1. **Use Postman ou Insomnia** para testar com interface
2. **Copie-cole os exemplos curl** direto no terminal
3. **Verifique console do backend** para ver logs
4. **Use httpstat.us** para testar conexão
5. **Teste primeiramente GET** antes de POST

---

## 💡 Exemplos Completos

### Cenário 1: Criar Empresa e Tarefa

```bash
# 1. Criar empresa
EMPRESA_ID=$(curl -s -X POST http://localhost:5000/api/empresas \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Teste Corp",
    "responsavel": "Teste User",
    "email": "teste@corp.com",
    "telefone": "(11) 99999-9999"
  }' | jq '.id')

# 2. Criar tarefa
curl -X POST http://localhost:5000/api/tarefas \
  -H "Content-Type: application/json" \
  -d "{
    \"title\": \"Tarefa Teste\",
    \"descricao\": \"Descrição\",
    \"dataVencimento\": \"2024-06-01\",
    \"empresaId\": $EMPRESA_ID
  }"
```

### Cenário 2: Buscar e Atualizar

```bash
# 1. Buscar tarefa atrasada
curl -X GET http://localhost:5000/api/tarefas/atrasadas/listar | jq '.[0]'

# 2. Atualizar para concluída
TAREFA_ID=1
curl -X PUT http://localhost:5000/api/tarefas/$TAREFA_ID \
  -H "Content-Type: application/json" \
  -d '{"status": "Concluído"}'
```

---

Aproveite os testes! 🚀
