# 📚 Biblioteca Personal - PostgreSQL

## 🧠 Descripción del proyecto

Este proyecto consiste en el diseño e implementación de una base de datos para una biblioteca personal utilizando PostgreSQL.

El objetivo es almacenar información sobre autores y libros, aplicando conceptos fundamentales de bases de datos relacionales como:

* Entidades
* Atributos
* Relaciones
* Primary Keys
* Foreign Keys
* Constraints
* Usuarios y permisos

---

# 🧩 Análisis del problema

La consigna solicitaba crear un sistema capaz de registrar:

* Libros
* Autores
* Información relacionada entre ambos

## 📌 Entidades identificadas

### ✍️ Autores

Representa a las personas que escribieron libros.

### 📖 Libros

Representa cada libro de la colección.

---

# 🔗 Relación entre entidades

La relación identificada fue:

## Uno a muchos (1:N)

* Un autor puede tener muchos libros.
* Un libro pertenece a un solo autor.

Por ese motivo, la tabla `libros` contiene una foreign key llamada `autor_id`.

---

# 🗂️ Schema del proyecto

## ✍️ Tabla: autores

| Columna         | Tipo         | Restricciones |
| --------------- | ------------ | ------------- |
| id              | SERIAL       | PRIMARY KEY   |
| nombre_completo | VARCHAR(100) | NOT NULL      |
| pais            | VARCHAR(100) | NOT NULL      |
| biografia       | TEXT         |               |

---

## 📖 Tabla: libros

| Columna          | Tipo         | Restricciones         |
| ---------------- | ------------ | --------------------- |
| id               | SERIAL       | PRIMARY KEY           |
| titulo           | VARCHAR(255) | NOT NULL              |
| anio_publicacion | INTEGER      |                       |
| isbn             | VARCHAR(20)  | UNIQUE, NOT NULL      |
| paginas          | INTEGER      |                       |
| autor_id         | INTEGER      | NOT NULL, FOREIGN KEY |

---

# 💻 Archivo schema.sql

```sql
CREATE TABLE autores (
  id SERIAL PRIMARY KEY,
  nombre_completo VARCHAR(100) NOT NULL,
  pais VARCHAR(100) NOT NULL,
  biografia TEXT
);

CREATE TABLE libros (
  id SERIAL PRIMARY KEY,
  titulo VARCHAR(255) NOT NULL,
  anio_publicacion INTEGER,
  isbn VARCHAR(20) UNIQUE NOT NULL,
  paginas INTEGER,
  autor_id INTEGER NOT NULL,
  FOREIGN KEY (autor_id) REFERENCES autores(id)
);
```

---

# ⚙️ Instrucciones de setup

## 1. Abrir PostgreSQL

```bash
psql -U postgres
```

---

## 2. Crear base de datos

```sql
CREATE DATABASE biblioteca_personal;
```

---

## 3. Conectarse a la base

```bash
\c biblioteca_personal
```

---

## 4. Crear usuario

```sql
CREATE USER biblioteca_user WITH PASSWORD 'tu_password';
```

---

## 5. Otorgar permisos

```sql
GRANT ALL PRIVILEGES ON DATABASE biblioteca_personal TO biblioteca_user;
```

```sql
GRANT ALL PRIVILEGES ON SCHEMA public TO biblioteca_user;
```

```sql
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL ON TABLES TO biblioteca_user;
```

```sql
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL ON SEQUENCES TO biblioteca_user;
```

---

## 6. Ejecutar schema.sql

```bash
\i 'C:/Users/natal/Desktop/biblioteca-personal/schema.sql'
```

---

## 7. Verificar tablas

```bash
\dt
```

---

## 8. Ver estructura de tablas

```bash
\d autores
```

```bash
\d libros
```

---

# 🧪 Datos de prueba

## Insertar autor

```sql
INSERT INTO autores (nombre_completo, pais, biografia)
VALUES (
  'Gabriel García Márquez',
  'Colombia',
  'Novelista colombiano y premio Nobel.'
);
```

---

## Ver autores

```sql
SELECT * FROM autores;
```

---

## Insertar libro

```sql
INSERT INTO libros (
  titulo,
  anio_publicacion,
  isbn,
  paginas,
  autor_id
)
VALUES (
  'Cien años de soledad',
  1967,
  '978-0060883287',
  417,
  1
);
```

---

## Ver libros

```sql
SELECT * FROM libros;
```

---

# 🧠 Decisiones de diseño

## ¿Por qué usar VARCHAR?

Se utilizó `VARCHAR` para nombres, países y títulos porque son textos cortos y estructurados.

---

## ¿Por qué usar TEXT en biografía?

Porque una biografía puede variar mucho en longitud y no requiere un límite fijo.

---

## ¿Por qué usar UNIQUE en ISBN?

El ISBN identifica de manera única a un libro, por lo tanto no debería repetirse.

---

## ¿Por qué usar NOT NULL?

Se utilizó en campos importantes y obligatorios como:

* nombre_completo
* pais
* titulo
* isbn
* autor_id

Esto evita guardar registros incompletos.

---

## ¿Por qué usar FOREIGN KEY?

La foreign key permite conectar libros con autores y asegura integridad referencial.

De esta manera, no se puede insertar un libro con un autor inexistente.

---

# 🎯 Conceptos aprendidos

Durante esta práctica se trabajó con:

* PostgreSQL
* psql
* SQL
* CREATE TABLE
* INSERT
* SELECT
* Relaciones 1:N
* Constraints
* Primary Keys
* Foreign Keys
* Usuarios y permisos
* Schema design

---

# 🚀 Resultado final

Se logró implementar correctamente una base de datos relacional funcional para gestionar una biblioteca personal utilizando PostgreSQL y SQL real.
