# Frontend - Empréstimos App (Flutter)

Aplicativo mobile desenvolvido em Flutter para autenticação e cadastro de clientes.

## 🚀 Tecnologias

- **Flutter** - Framework UI
- **Provider** - Gerenciamento de estado
- **HTTP** - Requisições à API
- **SharedPreferences** - Armazenamento local

## 📱 Funcionalidades

- ✅ Tela de Login
- ✅ Tela de Cadastro
- ✅ Tela Inicial (Home)
- ✅ Autenticação JWT
- ✅ Persistência de sessão
- ✅ Validações de formulário
- ✅ Loading states
- ✅ Tratamento de erros

## 📁 Estrutura de Pastas

```
lib/
├── main.dart                 # Entrada do app
├── models/
│   └── user.dart            # Modelo de usuário
├── services/
│   ├── api_service.dart     # Comunicação com API
│   └── auth_service.dart    # Gerenciamento de autenticação
└── screens/
    ├── login_screen.dart    # Tela de login
    ├── register_screen.dart # Tela de cadastro
    └── home_screen.dart     # Tela inicial
```

## 🔧 Instalação

### Pré-requisitos:
- Flutter SDK instalado (>=3.0.0)
- Dart SDK
- Android Studio ou VS Code
- Emulador ou dispositivo físico

### Passos:

1. **Instalar dependências:**
```bash
cd frontend
flutter pub get
```

2. **Configurar URL da API:**

Edite o arquivo `lib/services/api_service.dart` e ajuste a URL base:

```dart
static const String baseUrl = 'http://localhost:4000/api';
```

**Notas importantes:**
- Para Android Emulator: use `http://10.0.2.2:4000/api`
- Para iOS Simulator: use `http://localhost:4000/api`
- Para dispositivo físico: use o IP da sua máquina, ex: `http://192.168.1.100:4000/api`

## 🚀 Executar

### Modo desenvolvimento:

```bash
# Listar dispositivos disponíveis
flutter devices

# Executar no dispositivo/emulador
flutter run

# Executar com hot reload
flutter run --hot
```

### Build para produção:

```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS
flutter build ios
```

## 📱 Telas

### 1. Login Screen (`/login`)
- Campo de email
- Campo de senha
- Botão "Entrar"
- Link para tela de cadastro
- Validações em tempo real

### 2. Register Screen (`/register`)
- Nome completo
- Email
- CPF (somente números)
- Telefone (somente números)
- Senha
- Confirmar senha
- Validações completas
- Link para tela de login

### 3. Home Screen (`/home`)
- Dados do usuário logado
- Avatar com inicial do nome
- Informações pessoais formatadas
- Botão de logout

## 🔐 Autenticação

### Fluxo de Login:
1. Usuário insere credenciais
2. App envia para `/api/auth/login`
3. Backend retorna token JWT + dados do usuário
4. Token é salvo no SharedPreferences
5. Usuário é redirecionado para `/home`

### Fluxo de Cadastro:
1. Usuário preenche formulário
2. App envia para `/api/auth/register`
3. Backend cria usuário
4. Mensagem de sucesso
5. Redireciona para tela de login

### Persistência de Sessão:
- Token salvo localmente
- App verifica token ao iniciar
- Se válido, busca dados do usuário
- Se inválido, redireciona para login

## 🎨 Design

- **Material Design 3**
- **Tema customizado**
- **Cores primárias**: Blue
- **Componentes arredondados** (12px)
- **Inputs com preenchimento**
- **Feedback visual** (loading, erros)

## ✅ Validações

### Login:
- Email não vazio e formato válido
- Senha não vazia

### Cadastro:
- Nome não vazio
- Email válido e único
- CPF com 11 dígitos numéricos
- Telefone não vazio
- Senha mínima de 6 caracteres
- Confirmação de senha igual à senha

## 🌐 Comunicação com API

### Endpoints utilizados:

```dart
POST /api/auth/register
Body: {
  "name": "string",
  "email": "string",
  "cpf": "string",
  "phone": "string",
  "password": "string"
}

POST /api/auth/login
Body: {
  "email": "string",
  "password": "string"
}

GET /api/auth/me
Headers: {
  "Authorization": "Bearer TOKEN"
}
```

## 📦 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0                    # Requisições HTTP
  shared_preferences: ^2.2.2      # Storage local
  provider: ^6.1.1                # State management

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0          # Linting
```

## 🐛 Troubleshooting

### Erro de conexão:
- Verifique se o backend está rodando na porta 4000
- Ajuste a URL base conforme seu ambiente (emulador/dispositivo)
- Verifique permissões de internet no AndroidManifest.xml

### Token inválido:
- Limpe o cache do app
- Faça logout e login novamente
- Verifique se o JWT_SECRET é o mesmo no backend

### Build errors:
```bash
# Limpar cache
flutter clean

# Reinstalar dependências
flutter pub get

# Rebuild
flutter run
```

## 🔜 Próximos Passos

- [ ] Tela de recuperação de senha
- [ ] Validação de CPF real
- [ ] Máscara de formatação (CPF, telefone)
- [ ] Biometria/Face ID
- [ ] Tema dark mode
- [ ] Internacionalização (i18n)
- [ ] Testes unitários
- [ ] Testes de integração

## 📝 Notas

- Este é um projeto de demonstração
- Em produção, use HTTPS
- Implemente refresh token
- Adicione analytics e crashlytics
- Configure deep linking
- Implemente push notifications

