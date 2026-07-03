# CrypoWallet

Aplicação web para cadastro e consulta de criptomoedas e tipos de mineração (Proof of Work, Proof of Stake, etc.).

## Stack

| Tecnologia | Versão |
|------------|--------|
| Ruby | 3.4.9 |
| Rails | 8.0.x |
| Banco (dev/test) | SQLite3 |
| Banco (produção) | PostgreSQL |
| Assets | Propshaft + esbuild + Sass |
| Frontend | Bootstrap 5, Turbo, Stimulus, jQuery 3.7 |

## Pré-requisitos

- [Ruby 3.4](https://www.ruby-lang.org/) (recomendado via [RubyInstaller](https://rubyinstaller.org/) no Windows, com DevKit)
- [Node.js](https://nodejs.org/) 18+
- SQLite3 (incluso no RubyInstaller)
- PostgreSQL (apenas para produção)
- Google Chrome (para system tests com Selenium)

## Configuração

```bash
# Clonar e entrar no projeto
cd CrypoWallet

# Instalar gems Ruby
bundle install

# Instalar dependências JavaScript e compilar assets
npm install
npm run build
npm run build:css

# Criar e migrar o banco de dados
bin/rails db:prepare
```

Ou use o script de setup completo:

```bash
bin/setup --skip-server
```

### Dados de exemplo (desenvolvimento)

```bash
bin/rails dev:setup
```

Esse comando recria o banco e popula tipos de mineração e moedas de exemplo.

## Executando

### Desenvolvimento

Inicia o servidor Rails e o watch de JavaScript/CSS:

```bash
bin/dev
```

A aplicação ficará disponível em [http://localhost:3000](http://localhost:3000).

### Produção

Configure a variável de ambiente `DATABASE_URL` com a connection string do PostgreSQL e execute:

```bash
npm run build && npm run build:css
RAILS_ENV=production bin/rails assets:precompile
RAILS_ENV=production bin/rails db:prepare
RAILS_ENV=production bin/rails server
```

## Testes

```bash
# Testes unitários e de controller
bin/rails test

# Testes de sistema (requer Chrome)
bin/rails test:system
```

## Segurança

O projeto inclui ferramentas de auditoria no grupo de desenvolvimento:

```bash
bundle exec bundler-audit update
bundle exec bundler-audit check
bundle exec brakeman -q
npm audit --audit-level=moderate
```

No GitHub Actions, o workflow `.github/workflows/security.yml` executa essas verificações automaticamente em push e pull requests.

### Medidas de hardening aplicadas

- Locale validado contra lista permitida (`pt-BR`, `en`)
- `force_ssl` habilitado em produção
- Content Security Policy (CSP) com nonces
- Active Storage desabilitado (não utilizado pela aplicação)
- Dependências atualizadas (Rails 8, Ruby 3.4, jQuery 3.7+, Bootstrap 5)

## Estrutura principal

```
app/
  controllers/   # CRUD de moedas e tipos de mineração
  models/        # Coin, MiningType
  views/         # Templates ERB
  javascript/    # Entrypoint esbuild (Turbo, Bootstrap, jQuery)
  assets/
    stylesheets/ # SCSS (Bootstrap + estilos customizados)
    builds/      # Assets compilados (gerados por npm)
config/
  locales/       # Traduções pt-BR e en
lib/tasks/
  dev.rake       # Tasks de seed para desenvolvimento
```

## Licença

MIT
