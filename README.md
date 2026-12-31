# .NET Core Web API + SQL Server + JWT

A clean, portfolio-ready sample REST API built by **Vishnu R Chandran** showing
authentication and CRUD the way I build them in production FinTech work:
ASP.NET Core, Entity Framework Core with SQL Server, JWT bearer tokens,
hashed passwords, DTOs, and role-based authorization.

> Sample project for demonstration. It contains **no secrets** and no
> production data. Set your own JWT key and connection string locally
> (see Configuration) — never commit real values.

## Tech stack

- .NET 8 / ASP.NET Core Web API
- C#, Entity Framework Core, SQL Server (T-SQL scripts in `sql/`)
- JWT bearer authentication, role-based authorization (`Admin`, `User`)
- PBKDF2 password hashing (built into .NET, no plain-text passwords)
- Swagger / OpenAPI for trying the endpoints

## Features

- `POST /api/auth/register` — create a user (password stored hashed)
- `POST /api/auth/login` — returns a signed JWT
- `GET /api/products` — list products (authenticated)
- `GET /api/products/{id}` — get one product (authenticated)
- `POST /api/products` — create product (Admin only)
- `PUT /api/products/{id}` — update product (Admin only)
- `DELETE /api/products/{id}` — delete product (Admin only)
- Input validation, consistent error responses, async EF Core queries

## Project structure

```
src/DotNetApiJwt.Api/
  Controllers/   AuthController, ProductsController
  Data/          AppDbContext (EF Core)
  Dtos/          Request/response models (entities are never exposed)
  Models/        User, Product
  Services/      TokenService (JWT), PasswordHasher (PBKDF2)
  Program.cs     DI, authentication, Swagger wiring
sql/
  001_create_tables.sql   Users + Products tables, indexes
  002_seed_products.sql   Optional sample rows
```

## Getting started

Prerequisites: .NET 8 SDK, SQL Server (LocalDB / Express / Docker).

1. Create the database and tables:

   ```sql
   CREATE DATABASE DotNetApiJwtDb;
   ```
   Then run `sql/001_create_tables.sql` (and optionally `sql/002_seed_products.sql`).

2. Configure secrets locally — do **not** put them in `appsettings.json`:

   ```bash
   cd src/DotNetApiJwt.Api
   dotnet user-secrets init
   dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Server=localhost;Database=DotNetApiJwtDb;Trusted_Connection=True;TrustServerCertificate=True"
   dotnet user-secrets set "Jwt:Key" "replace-with-a-long-random-key-at-least-32-chars"
   ```
   Or use environment variables: `ConnectionStrings__DefaultConnection`, `Jwt__Key`.

3. Run:

   ```bash
   dotnet run
   ```
   Open the Swagger URL printed in the console (e.g. `https://localhost:7001/swagger`).

4. Try it: register a user, log in to get a token, click **Authorize** in
   Swagger, paste `Bearer <token>`, then call the product endpoints.
   New users get the `User` role; set a user's `Role` to `Admin` in the
   database to try create/update/delete.

## Configuration

| Setting | Where | Notes |
| --- | --- | --- |
| `ConnectionStrings:DefaultConnection` | user-secrets / env | SQL Server connection string |
| `Jwt:Key` | user-secrets / env | Signing key, minimum 32 characters |
| `Jwt:Issuer`, `Jwt:Audience` | `appsettings.json` | Token issuer/audience names |
| `Jwt:ExpiryMinutes` | `appsettings.json` | Token lifetime (default 60) |

`appsettings.json` in this repo contains placeholders only.

## Security notes

- Passwords are hashed with PBKDF2 (100,000 iterations, per-user salt).
- JWTs are signed with HMAC-SHA256 and validated for issuer, audience,
  lifetime, and signature.
- Write endpoints require the `Admin` role; reads require any valid token.
- DTOs keep password hashes and internal fields out of API responses.

## Author

Vishnu R Chandran — Full Stack Developer (ASP.NET Core, C#, React, SQL Server), Kochi, India.
GitHub: https://github.com/vishnur-chandran · LinkedIn: https://www.linkedin.com/in/vishnu-r-chandran-2227551a3

## License

MIT — free to use as a starting point.
