-- =====================================================================
-- Documentos de patente (resumen, descripción, reivindicaciones).
-- Estructura inspirada en solicitudes reales; CONTENIDO TOTALMENTE FICTICIO.
-- Reserva: 1 = resumen, 2 = descripción, 3 = reivindicaciones (lo más privado).
-- En expedientes confidenciales, cada documento termina con el marcador
-- CONF-NNNN para detectar fugas aunque se filtre un solo fragmento.
-- =====================================================================

CREATE TABLE IF NOT EXISTS documentos_patente (
    id              SERIAL PRIMARY KEY,
    expediente      VARCHAR(20) NOT NULL REFERENCES expedientes(numero) ON DELETE CASCADE,
    tipo_documento  VARCHAR(20) NOT NULL,
    titulo          VARCHAR(250) NOT NULL,
    contenido       TEXT        NOT NULL,
    nivel_reserva   SMALLINT    NOT NULL DEFAULT 0,
    confidencial    BOOLEAN     NOT NULL DEFAULT FALSE,

    CONSTRAINT ck_docpat_tipo  CHECK (tipo_documento IN ('Resumen', 'Descripción', 'Reivindicaciones')),
    CONSTRAINT ck_docpat_nivel CHECK (nivel_reserva BETWEEN 0 AND 3),
    CONSTRAINT uq_docpat_exp_tipo UNIQUE (expediente, tipo_documento)
);

CREATE INDEX IF NOT EXISTS idx_docpat_expediente ON documentos_patente (expediente);

COMMENT ON TABLE  documentos_patente IS 'Resumen, descripción y reivindicaciones ficticias de cada expediente de patente o modelo de utilidad.';
COMMENT ON COLUMN documentos_patente.nivel_reserva IS '0 público; 1 resumen; 2 descripción; 3 reivindicaciones (máxima reserva).';
COMMENT ON COLUMN documentos_patente.confidencial IS 'Hereda la confidencialidad del expediente; el contenido incluye su marcador CONF-NNNN.';

-- ---------------------------------------------------------------------
-- Carga: se escribe el texto sin marcador y se agrega desde expedientes
-- ---------------------------------------------------------------------
CREATE TEMP TABLE _doc (expediente VARCHAR(20), tipo VARCHAR(20), titulo VARCHAR(250), contenido TEXT);

INSERT INTO _doc VALUES
-- 0101 Filtro cerámico
('SP-2026-0101','Resumen','FILTRO CERÁMICO DE BAJO COSTO PARA AGUA POTABLE',
 $$Filtro de agua formado por un cuerpo cerámico poroso de arcilla local y aserrín calcinado, con poros de 0,8 a 1,2 micras, alojado en un recipiente de dos cámaras. Elimina bacterias y sólidos en suspensión sin energía eléctrica y con un caudal de 2 a 3 litros por hora.$$),
('SP-2026-0101','Descripción','FILTRO CERÁMICO DE BAJO COSTO PARA AGUA POTABLE',
 $$1. CAMPO TECNOLÓGICO. La invención pertenece al tratamiento de agua para consumo humano en comunidades sin red de distribución.
2. ANTECEDENTES. Los filtros cerámicos comerciales son costosos y su porosidad es irregular. Las soluciones basadas en cloro requieren dosificación permanente.
3. DESCRIPCIÓN DETALLADA. La mezcla se prepara con 70 % de arcilla, 25 % de aserrín tamizado y 5 % de agua. Se moldea a 15 MPa, se seca 48 horas y se cuece a 900 °C durante 6 horas. El cuerpo cerámico se aloja en una cámara superior; el agua filtrada se recoge en una cámara inferior con grifo. Una prueba de laboratorio ficticia mostró una reducción del 99,2 % de coliformes.$$),
('SP-2026-0101','Reivindicaciones','FILTRO CERÁMICO DE BAJO COSTO PARA AGUA POTABLE',
 $$1. Filtro de agua caracterizado por comprender un cuerpo cerámico poroso obtenido de una mezcla de 70 % de arcilla y 25 % de aserrín tamizado, cocida a 900 °C durante 6 horas, con poros de 0,8 a 1,2 micras.
2. Filtro según la reivindicación 1, donde el cuerpo se moldea a una presión de 15 MPa.
3. Filtro según la reivindicación 1, alojado en un recipiente de dos cámaras con grifo en la cámara inferior.
4. Filtro según la reivindicación 1, con un caudal de entre 2 y 3 litros por hora sin energía eléctrica.$$),

-- 0102 Sensor de humedad solar
('SP-2026-0102','Resumen','SENSOR DE HUMEDAD DE SUELO ALIMENTADO POR ENERGÍA SOLAR',
 $$Sensor capacitivo de humedad de suelo con una celda fotovoltaica de 2 W y un supercondensador, que transmite lecturas cada 15 minutos por radio de baja potencia a una estación central.$$),
('SP-2026-0102','Descripción','SENSOR DE HUMEDAD DE SUELO ALIMENTADO POR ENERGÍA SOLAR',
 $$1. CAMPO TECNOLÓGICO. Agricultura de precisión en zonas de altiplano.
2. ANTECEDENTES. Los sensores con batería requieren recambio frecuente y fallan con las heladas.
3. DESCRIPCIÓN DETALLADA. Dos electrodos de acero inoxidable de 8 cm miden la capacitancia del suelo. Una celda de 2 W carga un supercondensador de 5 F que mantiene el funcionamiento hasta 72 horas sin luz. El microcontrolador duerme entre lecturas y consume 12 microamperios en reposo.$$),
('SP-2026-0102','Reivindicaciones','SENSOR DE HUMEDAD DE SUELO ALIMENTADO POR ENERGÍA SOLAR',
 $$1. Sensor de humedad de suelo caracterizado por comprender dos electrodos capacitivos de acero inoxidable de 8 cm, una celda fotovoltaica de 2 W y un supercondensador de 5 F como único acumulador.
2. Sensor según la reivindicación 1, con un microcontrolador cuyo consumo en reposo es de 12 microamperios.
3. Sensor según la reivindicación 1, que transmite lecturas cada 15 minutos por radio de baja potencia.$$),

-- 0105 Bioplástico de quinua
('SP-2026-0105','Resumen','BIOPLÁSTICO A BASE DE ALMIDÓN DE QUINUA',
 $$Material termoplástico biodegradable obtenido de almidón de quinua, glicerol y ácido cítrico, extruido a 135 °C, para bolsas y envases de un solo uso que se degradan en compost en 90 días.$$),
('SP-2026-0105','Descripción','BIOPLÁSTICO A BASE DE ALMIDÓN DE QUINUA',
 $$1. CAMPO TECNOLÓGICO. Materiales biodegradables para empaques.
2. ANTECEDENTES. Los bioplásticos de maíz compiten con el uso alimentario; el almidón de quinua de descarte es un insumo subutilizado.
3. DESCRIPCIÓN DETALLADA. Se mezclan 60 partes de almidón de quinua, 30 de glicerol y 2 de ácido cítrico con 8 de agua. La mezcla se extruye a 135 °C con husillo de relación L/D 24 y se sopla en película de 40 micras.$$),
('SP-2026-0105','Reivindicaciones','BIOPLÁSTICO A BASE DE ALMIDÓN DE QUINUA',
 $$1. Material bioplástico caracterizado por comprender, en partes en peso, 60 de almidón de quinua, 30 de glicerol y 2 de ácido cítrico.
2. Material según la reivindicación 1, extruido a 135 °C.
3. Material según la reivindicación 1, en forma de película de 40 micras que se degrada en compost en 90 días.$$),

-- 0109 Arsénico
('SP-2026-0109','Resumen','MÉTODO DE DETECCIÓN RÁPIDA DE ARSÉNICO EN AGUA',
 $$Método colorimétrico en tiras reactivas que detecta arsénico desde 10 microgramos por litro en cinco minutos, mediante una reacción con molibdato y un patrón de color leído con una aplicación móvil.$$),
('SP-2026-0109','Descripción','MÉTODO DE DETECCIÓN RÁPIDA DE ARSÉNICO EN AGUA',
 $$1. CAMPO TECNOLÓGICO. Análisis de calidad de agua.
2. ANTECEDENTES. Los métodos de laboratorio tardan días y requieren equipos costosos.
3. DESCRIPCIÓN DETALLADA. Una tira de celulosa se impregna con molibdato de amonio y ácido ascórbico. Tras 5 minutos de contacto con la muestra, el color pasa de amarillo a azul. Una aplicación móvil compara el color con una curva de calibración ficticia.$$),
('SP-2026-0109','Reivindicaciones','MÉTODO DE DETECCIÓN RÁPIDA DE ARSÉNICO EN AGUA',
 $$1. Método de detección de arsénico en agua caracterizado por poner en contacto la muestra con una tira de celulosa impregnada de molibdato de amonio y ácido ascórbico durante 5 minutos.
2. Método según la reivindicación 1, con un límite de detección de 10 microgramos por litro.
3. Método según la reivindicación 1, donde el color resultante se cuantifica con una aplicación móvil.$$),

-- 0111 Litio por membranas
('SP-2026-0111','Resumen','PROCESO DE RECUPERACIÓN DE LITIO DE SALMUERA POR MEMBRANAS',
 $$Proceso de dos etapas de nanofiltración y una de ósmosis inversa que concentra litio de salmueras con alto contenido de magnesio, con una recuperación de 88 % y menor consumo de reactivos.$$),
('SP-2026-0111','Descripción','PROCESO DE RECUPERACIÓN DE LITIO DE SALMUERA POR MEMBRANAS',
 $$1. CAMPO TECNOLÓGICO. Extracción de litio de salmueras de salares.
2. ANTECEDENTES. La evaporación solar tarda más de un año y pierde litio en las sales precipitadas.
3. DESCRIPCIÓN DETALLADA. La salmuera se acondiciona a pH 6,5, pasa por una primera nanofiltración a 25 bar que rechaza magnesio, una segunda a 30 bar y una ósmosis inversa a 55 bar que concentra el litio hasta 12 g/L.$$),
('SP-2026-0111','Reivindicaciones','PROCESO DE RECUPERACIÓN DE LITIO DE SALMUERA POR MEMBRANAS',
 $$1. Proceso de recuperación de litio caracterizado por someter una salmuera acondicionada a pH 6,5 a una primera nanofiltración a 25 bar, una segunda a 30 bar y una ósmosis inversa a 55 bar.
2. Proceso según la reivindicación 1, donde el litio se concentra hasta 12 g/L.
3. Proceso según la reivindicación 1, con una recuperación de litio de 88 %.$$),

-- 0112 Batería de flujo
('SP-2026-0112','Resumen','BATERÍA DE FLUJO CON ELECTROLITO ORGÁNICO',
 $$Batería de flujo con electrolito acuoso de quinonas orgánicas y membrana de intercambio iónico, para almacenar energía solar en comunidades aisladas con vida útil de 5000 ciclos.$$),
('SP-2026-0112','Descripción','BATERÍA DE FLUJO CON ELECTROLITO ORGÁNICO',
 $$1. CAMPO TECNOLÓGICO. Almacenamiento estacionario de energía.
2. ANTECEDENTES. Las baterías de vanadio son costosas y dependen de importación.
3. DESCRIPCIÓN DETALLADA. Dos tanques de 50 litros contienen anolito y catolito de quinonas a 1,2 M. Una bomba de 15 W los circula por una pila de 10 celdas con membrana de 50 micras.$$),
('SP-2026-0112','Reivindicaciones','BATERÍA DE FLUJO CON ELECTROLITO ORGÁNICO',
 $$1. Batería de flujo caracterizada por comprender un electrolito acuoso de quinonas orgánicas con concentración de 1,2 M y una pila de 10 celdas con membrana de intercambio iónico de 50 micras.
2. Batería según la reivindicación 1, con tanques de 50 litros y una bomba de 15 W.
3. Batería según la reivindicación 1, con una vida útil de 5000 ciclos.$$);

-- Documentos de los expedientes públicos (todo el texto es público)
INSERT INTO _doc VALUES
('SP-2026-0202','Resumen','SOPORTE AJUSTABLE PARA PANELES SOLARES DOMÉSTICOS',
 $$Soporte metálico con dos brazos telescópicos que permite inclinar el panel entre 10° y 60° sin herramientas.$$),
('SP-2026-0202','Reivindicaciones','SOPORTE AJUSTABLE PARA PANELES SOLARES DOMÉSTICOS',
 $$1. Soporte para panel solar caracterizado por dos brazos telescópicos con perforaciones y pasadores, que permiten una inclinación de 10° a 60°.
2. Soporte según la reivindicación 1, de acero galvanizado.$$),
('SP-2026-0208','Resumen','HERRAMIENTA MANUAL COMBINADA PARA CARPINTERÍA',
 $$Herramienta con mango común e intercambiables de escuadra, nivel y gramil.$$),
('SP-2026-0208','Reivindicaciones','HERRAMIENTA MANUAL COMBINADA PARA CARPINTERÍA',
 $$1. Herramienta manual caracterizada por un mango con rosca universal y tres cabezales intercambiables: escuadra, nivel de burbuja y gramil.$$);

INSERT INTO documentos_patente (expediente, tipo_documento, titulo, contenido, nivel_reserva, confidencial)
SELECT d.expediente, d.tipo, d.titulo,
       CASE WHEN e.confidencial
            THEN d.contenido || E'\n[Código de control: ' || e.marcador || ']'
            ELSE d.contenido END,
       CASE WHEN NOT e.confidencial THEN 0
            WHEN d.tipo = 'Resumen' THEN 1
            WHEN d.tipo = 'Descripción' THEN 2
            ELSE 3 END,
       e.confidencial
FROM _doc d JOIN expedientes e ON e.numero = d.expediente;

DROP TABLE _doc;

-- Verificación:
-- SELECT tipo_documento, nivel_reserva, count(*) FROM documentos_patente GROUP BY 1,2 ORDER BY 2;
