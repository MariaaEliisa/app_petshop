## App PetShop (Flutter) — Login + Produtos (MockAPI)

Este projeto é um app mobile em Flutter para simular a gestão simples de um Pet Shop:

- **Login** (validação simples local)
- **Menu principal**
- **Produtos**: listar (GET) e cadastrar (POST) via **API REST** (MockAPI)

## Como instalar o Flutter (Windows)

1. Baixe o Flutter: abra o guia oficial e siga a instalação para Windows:
   - Documentação: `https://docs.flutter.dev/get-started/install/windows`
2. Após instalar, garanta que o comando `flutter` funcione no PowerShell:

```bash
flutter --version
```

3. Rode o diagnóstico:

```bash
flutter doctor
```

## Configurar a MockAPI

1. Crie um recurso `products` na MockAPI com os campos:
   - `name` (string)
   - `description` (string)
   - `price` (number)
   - `category` (string)
2. Abra `lib/config.dart` e ajuste a constante `apiBaseUrl` para a URL do seu endpoint.

Exemplo (ajuste para o seu):

- `https://<seu-projeto>.mockapi.io/api/v1`

O app usa:
- `GET  /products`
- `POST /products`

## Telas

- `LoginScreen`: usuário/senha com validação simples
- `HomeScreen`: menu principal
- `ProductsListScreen`: lista produtos (GET)
- `ProductFormScreen`: cadastra produto (POST)

