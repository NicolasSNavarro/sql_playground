# SQL Playground

Herramienta educativa interactiva para aprender SQL. Permite ejecutar y visualizar consultas organizadas por categorías: SELECT, WHERE, ORDER BY, Aggregations, GROUP BY, HAVING, JOINs, Subqueries y Window Functions.

---

## Requisitos previos

Necesitás tener instalado en tu máquina:

| Herramienta | Versión mínima |
|---|---|
| Ruby | 3.2+ |
| Rails | 8.0+ |
| PostgreSQL | 14+ |
| Git | cualquiera |

Si todavía no los tenés, seguí las instrucciones de instalación más abajo.

---

## 1. Instalación de dependencias

### macOS

#### Ruby (via rbenv)

```bash
# Instalar Homebrew si no lo tenés
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Instalar rbenv
brew install rbenv ruby-build

# Agregar rbenv al shell
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
source ~/.zshrc

# Instalar Ruby 3.4
rbenv install 3.4.2
rbenv global 3.4.2

# Verificar
ruby --version
```

#### Rails

```bash
gem install rails
rails --version  # debe mostrar Rails 8.x
```

#### PostgreSQL

```bash
brew install postgresql@17
brew services start postgresql@17

# Agregar al PATH (reemplazá 17 por tu versión si difiere)
echo 'export PATH="/opt/homebrew/opt/postgresql@17/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Verificar
psql --version
```

---

### Ubuntu / Debian

#### Ruby (via rbenv)

```bash
# Dependencias del sistema
sudo apt update
sudo apt install -y git curl libssl-dev libreadline-dev zlib1g-dev \
  autoconf bison build-essential libyaml-dev libncurses5-dev libffi-dev libgdbm-dev

# Instalar rbenv
curl -fsSL https://github.com/rbenv/rbenv-installer/raw/HEAD/bin/rbenv-installer | bash

echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc

# Instalar Ruby 3.4
rbenv install 3.4.2
rbenv global 3.4.2

ruby --version
```

#### Rails

```bash
gem install rails
```

#### PostgreSQL

```bash
sudo apt install -y postgresql postgresql-contrib libpq-dev

# Iniciar el servicio
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Crear usuario con tu nombre de sesión
sudo -u postgres createuser --superuser $USER
```

---

### Windows (WSL 2 recomendado)

Para Windows recomendamos usar **WSL 2** (Windows Subsystem for Linux) con Ubuntu y seguir los pasos de Ubuntu de arriba.

```powershell
# En PowerShell como administrador:
wsl --install
# Reiniciá y abrí Ubuntu desde el menú inicio
```

---

## 2. Clonar el repositorio

```bash
git clone <URL-del-repo> sql_playground
cd sql_playground
```

> Pedile la URL del repositorio a tu instructor.

---

## 3. Instalar dependencias del proyecto

```bash
bundle install
```

Instala todas las gemas necesarias (`dry-monads`, `turbo-rails`, etc.). Puede tardar unos minutos la primera vez.

---

## 4. Configurar la base de datos

### 4a. Crear y migrar

```bash
rails db:create
rails db:migrate
```

Si ves un error de conexión con PostgreSQL, asegurate de que el servicio esté corriendo:

```bash
# macOS
brew services start postgresql@17

# Ubuntu
sudo systemctl start postgresql
```

### 4b. Cargar datos educativos

```bash
rails db:seed
```

Deberías ver:

```
🌱 Seeding educational database...
✅ Seeding complete!
```

Esto crea las tablas `people`, `customers`, `products`, `orders` y `circle_stocks` con datos listos para practicar.

---

## 5. Levantar el servidor

```bash
rails server
```

Abrí el navegador en:

```
http://localhost:3000
```

---

## 6. Usar el playground

La interfaz tiene dos zonas principales:

```
┌─ Navbar ──────────────────────────────────────────────────────────┐
│  SELECT │ WHERE │ ORDER BY │ Aggregations │ ... │ Window Fn │ Schema │
└───────────────────────────────────────────────────────────────────┘
┌─ Editor ─────────────────┐  ┌─ Resultados ──────────────────────┐
│                          │  │                                    │
│  Ejemplos                │  │  (ejecutá una query para ver       │
│  ─────────────────────   │  │   los resultados acá)              │
│  [Todos los campos]      │  │                                    │
│  [Solo nombre]           │  │                                    │
│  ...                     │  │                                    │
│                          │  │                                    │
│  SQL Query               │  │                                    │
│  ┌────────────────────┐  │  │                                    │
│  │ SELECT * FROM      │  │  │                                    │
│  │ people             │  │  │                                    │
│  └────────────────────┘  │  │                                    │
│  [▶ Ejecutar]            │  │                                    │
└──────────────────────────┘  └────────────────────────────────────┘
```

**Atajos:**
- `Ctrl + Enter` — ejecutar la query sin usar el mouse
- Click en cualquier ejemplo del panel izquierdo — carga la query en el editor
- `⊞ Schema` en el navbar — ver la estructura completa de todas las tablas

**Restricciones de seguridad:**
- Solo se permiten consultas `SELECT` (y `WITH` para CTEs/subqueries)
- No se pueden ejecutar `INSERT`, `UPDATE`, `DELETE`, `DROP`, ni ningún DDL
- Timeout automático de 5 segundos por query

---

## 7. Tablas disponibles

| Tabla | Descripción | Columnas principales |
|---|---|---|
| `people` | Personas con datos personales | `name`, `surname`, `birth_date`, `number_of_children`, `time_for_each_child` |
| `customers` | Clientes con ID personalizado | `customer_id`, `name`, `surname`, `country` |
| `products` | Catálogo de productos | `name`, `price` |
| `orders` | Órdenes de compra | `customer_id`, `product_id`, `quantity`, `spend`, `buyer`, `order_date` |
| `circle_stocks` | Stock de vehículos (Window Functions) | `model`, `model_type`, `stock_value` |

> Podés ver el schema completo (tipos, nullabilidad, defaults) haciendo click en **Schema** en el navbar.

---

## 8. Solución de problemas frecuentes

### `PG::ConnectionBad: could not connect to server`

PostgreSQL no está corriendo.

```bash
# macOS
brew services restart postgresql@17

# Ubuntu
sudo systemctl restart postgresql
```

### Error al instalar la gema `pg` en Ubuntu

```bash
sudo apt install libpq-dev
bundle install
```

### `ActiveRecord::PendingMigrationError`

Hay migraciones pendientes:

```bash
rails db:migrate
```

### El seed falla con errores de validación

La tabla ya tiene datos de una sesión anterior. Reseteá todo:

```bash
rails db:reset   # drop + create + migrate + seed en un solo comando
```

### Error `rbenv: version '3.4.2' is not installed`

```bash
rbenv install 3.4.2
# Si tarda mucho, podés instalar cualquier Ruby 3.2+
rbenv install 3.3.0
rbenv global 3.3.0
```

---

## 9. Correr los tests (opcional)

```bash
bundle exec rspec
```

Deberías ver `72 examples, 0 failures`.

---

## Stack técnico

- **Ruby 3.4** + **Rails 8** — backend
- **PostgreSQL** — base de datos educativa (read-only para los estudiantes)
- **Hotwire** (Turbo Streams + Stimulus) — SPA sin page reloads
- **dry-monads** — manejo de errores con Result monad
- **Importmap** — JavaScript sin Node ni Webpack
