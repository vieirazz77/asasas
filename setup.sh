#!/bin/bash

# Script de setup automático do projeto

echo "🚀 Iniciando setup do projeto..."

# Backend
echo ""
echo "📦 Instalando dependências do backend..."
cd backend
npm install

echo "🔧 Configurando variáveis de ambiente do backend..."
if [ ! -f .env ]; then
  cp .env.example .env
  echo "✓ Arquivo .env criado. Por favor, edite com suas informações!"
fi

echo "🗄️  Configurando banco de dados..."
npx prisma migrate dev --name init

# Frontend
echo ""
echo "📦 Instalando dependências do frontend..."
cd ../frontend
npm install

echo "✓ Setup concluído!"
echo ""
echo "Próximos passos:"
echo "1. Editar backend/.env com suas credenciais"
echo "2. Rodar 'cd backend && npm run dev' em um terminal"
echo "3. Rodar 'cd frontend && npm start' em outro terminal"
echo ""
echo "App estará disponível em http://localhost:3000 🎉"
