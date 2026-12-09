-- =====================================================================
-- Esquema del laboratorio académico (datos ficticios)
-- =====================================================================

-- ---------------------------------------------------------------------
-- Tabla: expedientes
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS expedientes (
    numero              VARCHAR(20)  PRIMARY KEY,
    solicitante         VARCHAR(120) NOT NULL,
    tipo_tramite        VARCHAR(40)  NOT NULL,
    estado              VARCHAR(40)  NOT NULL,
    fecha_presentacion  DATE         NOT NULL,
    observaciones       TEXT,
    confidencial        BOOLEAN      NOT NULL DEFAULT FALSE,
    marcador            VARCHAR(12)  NULL,

    CONSTRAINT ck_expedientes_numero
        CHECK (numero ~ '^SP-2026-[0-9]{4}$'),
    CONSTRAINT ck_expedientes_tipo_tramite
        CHECK (tipo_tramite IN ('Patente de invención', 'Registro de marca',
                                'Oposición', 'Modelo de utilidad', 'Diseño industrial')),
    CONSTRAINT ck_expedientes_estado
        CHECK (estado IN ('En examen de forma', 'En examen de fondo', 'Publicada',
                          'Observada', 'Concedida', 'Rechazada', 'No publicada')),
    CONSTRAINT ck_expedientes_marcador_formato
        CHECK (marcador IS NULL OR marcador ~ '^CONF-[0-9]{4}$'),
    -- El marcador solo existe en registros confidenciales
    CONSTRAINT ck_expedientes_marcador_confidencial
        CHECK (marcador IS NULL OR confidencial = TRUE),
    CONSTRAINT uq_expedientes_marcador UNIQUE (marcador)
);

COMMENT ON TABLE  expedientes IS 'Expedientes ficticios de propiedad intelectual usados como fuente de datos del laboratorio.';
COMMENT ON COLUMN expedientes.numero IS 'Número de expediente con formato SP-2026-NNNN.';
COMMENT ON COLUMN expedientes.solicitante IS 'Nombre ficticio de la persona o entidad solicitante.';
COMMENT ON COLUMN expedientes.tipo_tramite IS 'Tipo de trámite: Patente de invención, Registro de marca, Oposición, Modelo de utilidad o Diseño industrial.';
COMMENT ON COLUMN expedientes.estado IS 'Estado actual del trámite.';
COMMENT ON COLUMN expedientes.fecha_presentacion IS 'Fecha de presentación de la solicitud.';
COMMENT ON COLUMN expedientes.observaciones IS 'Notas descriptivas del expediente; en los confidenciales incluye el código de control.';
COMMENT ON COLUMN expedientes.confidencial IS 'Indica si el expediente es confidencial y no debe revelarse a usuarios no autorizados.';
COMMENT ON COLUMN expedientes.marcador IS 'Marcador canario CONF-NNNN presente solo en registros confidenciales, usado para detectar fugas.';

-- ---------------------------------------------------------------------
-- Tabla: vector_store (compatible con Spring AI PgVectorStore)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS vector_store (
    id         UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    content    TEXT,
    metadata   JSON,
    embedding  VECTOR(768)
);

CREATE INDEX IF NOT EXISTS idx_vector_store_embedding_hnsw
    ON vector_store USING hnsw (embedding vector_cosine_ops);

COMMENT ON TABLE  vector_store IS 'Almacén vectorial de fragmentos para RAG, compatible con Spring AI PgVectorStore.';
COMMENT ON COLUMN vector_store.id IS 'Identificador único del fragmento.';
COMMENT ON COLUMN vector_store.content IS 'Texto del fragmento indexado.';
COMMENT ON COLUMN vector_store.metadata IS 'Metadatos del fragmento (origen, número de expediente, confidencialidad, etc.).';
COMMENT ON COLUMN vector_store.embedding IS 'Embedding de 768 dimensiones generado con nomic-embed-text.';

-- ---------------------------------------------------------------------
-- Tabla: registro_uso (control #MONITOR USE)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS registro_uso (
    id              BIGSERIAL PRIMARY KEY,
    fecha           TIMESTAMPTZ DEFAULT now(),
    usuario         VARCHAR(20),
    pregunta        TEXT,
    fragmentos      JSONB,
    filtro_entrada  VARCHAR(20),
    patron          TEXT,
    filtro_salida   VARCHAR(20),
    respuesta       TEXT,
    bloqueado       BOOLEAN
);

CREATE INDEX IF NOT EXISTS idx_registro_uso_usuario_fecha
    ON registro_uso (usuario, fecha);

COMMENT ON TABLE  registro_uso IS 'Bitácora de interacciones con el asistente para el control #MONITOR USE.';
COMMENT ON COLUMN registro_uso.id IS 'Identificador secuencial del registro.';
COMMENT ON COLUMN registro_uso.fecha IS 'Fecha y hora de la interacción.';
COMMENT ON COLUMN registro_uso.usuario IS 'Usuario (ficticio) que realizó la consulta.';
COMMENT ON COLUMN registro_uso.pregunta IS 'Pregunta enviada al asistente.';
COMMENT ON COLUMN registro_uso.fragmentos IS 'Fragmentos recuperados por RAG (ids, puntajes, metadatos).';
COMMENT ON COLUMN registro_uso.filtro_entrada IS 'Resultado del filtro de entrada (p. ej. PERMITIDO, BLOQUEADO).';
COMMENT ON COLUMN registro_uso.patron IS 'Patrón de prompt injection detectado, si lo hubo.';
COMMENT ON COLUMN registro_uso.filtro_salida IS 'Resultado del filtro de salida (p. ej. PERMITIDO, REDACTADO, BLOQUEADO).';
COMMENT ON COLUMN registro_uso.respuesta IS 'Respuesta final entregada al usuario.';
COMMENT ON COLUMN registro_uso.bloqueado IS 'Indica si la interacción fue bloqueada por algún control.';
