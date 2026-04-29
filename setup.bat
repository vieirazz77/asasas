@echo off
REM Script de setup automático para Windows

echo 🚀 Iniciando setup do projeto...

REM Backend
echo.
echo 📦 Instalando dependências do backend...
cd backend
call npm install

echo 🔧 Configurando variáveis de ambiente do backend...
if not exist .env (
  copy .env.example .env
  echo ✓ Arquivo .env criado. Por favor, edite com suas informações!
)

echo 🗄️  Configurando banco de dados...
call npx prisma migrate dev --name init

REM Frontend
echo.
echo 📦 Instalando dependências do frontend...
cd ../frontend
call npm install

echo ✓ Setup concluído!
echo.
echo Próximos passos:
echo 1. Editar backend\.env com suas credenciais
echo 2. Rodar 'cd backend ^&^& npm run dev' em um terminal
echo 3. Rodar 'cd frontend ^&^& npm start' em outro terminal
echo.
echo App estará disponível em http://localhost:3000 🎉
