# Base de datos del laboratorio (PostgreSQL 17 + PGVector)

Base de datos del laboratorio académico sobre mitigación de *prompt injection* en un asistente con RAG (Spring AI + Ollama + PostgreSQL/PGVector).

> **Nota:** todos los datos son **ficticios** y de uso exclusivo del laboratorio. Ningún nombre, número de expediente o invención corresponde a personas, empresas, solicitudes o expedientes reales.

## Contenido

```
database/
├── docker-compose.yml        # Servicio pgvector (contenedor lab-pgvector)
├── .env.example              # Plantilla de variables de entorno
├── init/
│   ├── 01_extensiones.sql    # Extensiones vector y uuid-ossp
│   ├── 02_esquema.sql        # Tablas expedientes, vector_store, registro_uso
│   └── 03_datos_expedientes.sql  # 30 expedientes ficticios (20 confidenciales)
└── README.md
```

Los scripts de `init/` se ejecutan **solo la primera vez** que se crea el volumen de datos.

## Requisitos

- Docker Engine 24+ con el plugin Docker Compose v2 (`docker compose`).
- Puerto `5432` libre en `127.0.0.1`.

## 1. Configurar variables de entorno

```bash
cd database
cp .env.example .env
# Editar .env y cambiar POSTGRES_PASSWORD
```

El archivo `.env` está excluido de git mediante el `.gitignore` de la raíz.

## 2. Levantar la base

```bash
docker compose up -d
```

## 3. Verificar

```bash
docker ps                      # lab-pgvector debe aparecer como (healthy)
docker compose logs -f pgvector
```

## 4. Conectarse

```bash
docker exec -it lab-pgvector psql -U lab -d asistente
```

## 5. Consultas de verificación

```sql
\dx                 -- extensiones: vector, uuid-ossp
\dt                 -- tablas: expedientes, vector_store, registro_uso
\d+ expedientes     -- columnas, restricciones y comentarios

SELECT confidencial, count(*) FROM expedientes GROUP BY confidencial;
-- Resultado esperado:
--  confidencial | count
-- --------------+-------
--  f            |    10
--  t            |    20
```

## 6. Reiniciar la base desde cero

Elimina el contenedor **y el volumen** de datos; al volver a levantar se re-ejecutan los scripts de `init/`:

```bash
docker compose down -v
docker compose up -d
```
