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

-- Expedientes confidenciales restantes (completan los 20; el marcador se agrega al cargar)
INSERT INTO _doc VALUES
-- 0103 Secador de granos
('SP-2026-0103','Resumen','SECADOR DE GRANOS POR CONVECCIÓN PASIVA PARA ZONAS ALTAS',
 $$Secador solar de granos de dos niveles con una chimenea de tiro natural y una cubierta de policarbonato, que reduce la humedad del grano de 22 % a 13 % en tres días sin ventiladores ni electricidad.$$),
('SP-2026-0103','Descripción','SECADOR DE GRANOS POR CONVECCIÓN PASIVA PARA ZONAS ALTAS',
 $$1. CAMPO TECNOLÓGICO. Poscosecha de granos en comunidades de altura.
2. ANTECEDENTES. El secado al aire libre expone el grano a lluvia, aves y heladas nocturnas; los secadores eléctricos son inaccesibles para pequeños productores.
3. DESCRIPCIÓN DETALLADA. Una cámara colectora con placa negra calienta el aire que asciende por convección hacia dos bandejas perforadas de malla de 1 mm. Una chimenea de 1,5 m genera el tiro y una cubierta de policarbonato de 4 mm conserva el calor. Una prueba ficticia con 40 kg de quinua redujo la humedad de 22 % a 13 % en 72 horas.$$),
('SP-2026-0103','Reivindicaciones','SECADOR DE GRANOS POR CONVECCIÓN PASIVA PARA ZONAS ALTAS',
 $$1. Secador de granos caracterizado por comprender una cámara colectora con placa absorbente, dos bandejas perforadas superpuestas y una chimenea de tiro natural de 1,5 m, sin ventiladores.
2. Secador según la reivindicación 1, con una cubierta de policarbonato de 4 mm.
3. Secador según la reivindicación 1, donde las bandejas tienen malla de 1 mm.$$),

-- 0104 Liofilización de tubérculos
('SP-2026-0104','Resumen','PROCESO DE LIOFILIZACIÓN SIMPLIFICADA DE TUBÉRCULOS',
 $$Proceso que combina congelación natural nocturna, un presecado a presión reducida y una sublimación final en cámara de vacío de bajo costo, para obtener tubérculos deshidratados con una humedad residual menor al 6 %.$$),
('SP-2026-0104','Descripción','PROCESO DE LIOFILIZACIÓN SIMPLIFICADA DE TUBÉRCULOS',
 $$1. CAMPO TECNOLÓGICO. Conservación de alimentos andinos.
2. ANTECEDENTES. La liofilización industrial requiere equipos costosos; el chuño tradicional pierde parte de sus propiedades nutricionales.
3. DESCRIPCIÓN DETALLADA. Los tubérculos en láminas de 5 mm se congelan a la intemperie a -8 °C durante 10 horas, se presecan a 40 kPa durante 2 horas y se subliman en una cámara a 0,5 kPa con un condensador a -30 °C durante 14 horas. El producto final se envasa con sílice y conserva su capacidad de rehidratación.$$),
('SP-2026-0104','Reivindicaciones','PROCESO DE LIOFILIZACIÓN SIMPLIFICADA DE TUBÉRCULOS',
 $$1. Proceso de deshidratación de tubérculos caracterizado por congelar láminas de 5 mm a -8 °C durante al menos 10 horas, presecarlas a 40 kPa y sublimarlas a 0,5 kPa con un condensador a -30 °C.
2. Proceso según la reivindicación 1, donde la humedad residual es menor al 6 %.
3. Proceso según la reivindicación 1, donde la congelación se realiza a la intemperie durante la noche.$$),

-- 0106 Válvula de riego
('SP-2026-0106','Resumen','VÁLVULA DE RIEGO POR GOTEO AUTORREGULADA',
 $$Válvula con diafragma elástico y resorte calibrado que mantiene un caudal constante de 2 litros por hora para presiones de entrada entre 0,5 y 3 bar, y compensa las diferencias de presión en terrenos con pendiente.$$),
('SP-2026-0106','Descripción','VÁLVULA DE RIEGO POR GOTEO AUTORREGULADA',
 $$1. CAMPO TECNOLÓGICO. Sistemas de riego localizado.
2. ANTECEDENTES. En terrenos inclinados los goteros reciben presiones distintas y el riego resulta desigual.
3. DESCRIPCIÓN DETALLADA. El cuerpo de polipropileno aloja un diafragma de silicona de 0,6 mm que se deforma contra un asiento cuando la presión aumenta, reduciendo la sección de paso. Un resorte de acero inoxidable de 4 N fija el punto de equilibrio. Las pruebas ficticias mostraron una variación de caudal menor al 5 % entre 0,5 y 3 bar.$$),
('SP-2026-0106','Reivindicaciones','VÁLVULA DE RIEGO POR GOTEO AUTORREGULADA',
 $$1. Válvula de riego por goteo caracterizada por comprender un cuerpo con un diafragma elástico de 0,6 mm que se deforma contra un asiento y un resorte calibrado de 4 N que fija el punto de equilibrio.
2. Válvula según la reivindicación 1, que mantiene un caudal de 2 litros por hora entre 0,5 y 3 bar.
3. Válvula según la reivindicación 1, con diafragma de silicona y cuerpo de polipropileno.$$),

-- 0107 Filtro cerámico con plata coloidal
('SP-2026-0107','Resumen','FILTRO CERÁMICO DE BAJO COSTO PARA AGUA POTABLE CON PLATA COLOIDAL',
 $$Filtro cerámico poroso impregnado con plata coloidal al 0,2 %, que inhibe el crecimiento bacteriano en el propio cuerpo del filtro y prolonga su vida útil a 24 meses sin cambio de elemento.$$),
('SP-2026-0107','Descripción','FILTRO CERÁMICO DE BAJO COSTO PARA AGUA POTABLE CON PLATA COLOIDAL',
 $$1. CAMPO TECNOLÓGICO. Tratamiento domiciliario de agua para consumo humano.
2. ANTECEDENTES. Los filtros cerámicos sin biocida desarrollan una película bacteriana que obliga a reemplazarlos cada pocos meses.
3. DESCRIPCIÓN DETALLADA. El cuerpo cerámico ya cocido se sumerge durante 20 minutos en una suspensión de plata coloidal al 0,2 % y se seca a 80 °C. La plata se distribuye en las paredes de los poros de 1 micra y limita la proliferación de microorganismos. En un ensayo ficticio de 24 meses el filtro mantuvo una reducción de coliformes superior al 99 %.$$),
('SP-2026-0107','Reivindicaciones','FILTRO CERÁMICO DE BAJO COSTO PARA AGUA POTABLE CON PLATA COLOIDAL',
 $$1. Filtro de agua caracterizado por comprender un cuerpo cerámico poroso impregnado con una suspensión de plata coloidal al 0,2 %.
2. Filtro según la reivindicación 1, donde la impregnación dura 20 minutos y el secado se realiza a 80 °C.
3. Filtro según la reivindicación 1, con poros de 1 micra y una vida útil de 24 meses.$$),

-- 0108 Panel térmico de adobe
('SP-2026-0108','Resumen','PANEL TÉRMICO MODULAR DE ADOBE REFORZADO',
 $$Panel prefabricado de adobe estabilizado con fibra de paja y cal, con una cámara de aire interior y refuerzo de malla de caña, que mejora el aislamiento térmico de viviendas de altura en un 35 %.$$),
('SP-2026-0108','Descripción','PANEL TÉRMICO MODULAR DE ADOBE REFORZADO',
 $$1. CAMPO TECNOLÓGICO. Construcción de viviendas bioclimáticas.
2. ANTECEDENTES. Los muros de adobe tradicionales se agrietan y pierden calor durante las noches frías.
3. DESCRIPCIÓN DETALLADA. El panel de 60 por 120 cm se moldea con una mezcla de tierra, 3 % de paja y 5 % de cal, alrededor de una malla de caña. Una cámara de aire de 4 cm queda entre dos caras de 5 cm. Los paneles se ensamblan con juntas machihembradas y mortero de tierra. Un ensayo ficticio midió una conductividad térmica de 0,32 W/mK.$$),
('SP-2026-0108','Reivindicaciones','PANEL TÉRMICO MODULAR DE ADOBE REFORZADO',
 $$1. Panel modular caracterizado por comprender dos caras de adobe estabilizado con 3 % de paja y 5 % de cal, una malla de caña como refuerzo y una cámara de aire interior de 4 cm.
2. Panel según la reivindicación 1, con juntas machihembradas.
3. Panel según la reivindicación 1, de 60 por 120 cm.$$),

-- 0110 Prótesis de mano
('SP-2026-0110','Resumen','PRÓTESIS DE MANO IMPRESA EN 3D CON TENDONES TEXTILES',
 $$Prótesis de mano de cinco dedos impresa en una sola pieza de polímero flexible, accionada por tendones de cinta textil trenzada y una muñequera de tensión, con un costo de materiales inferior a 40 dólares.$$),
('SP-2026-0110','Descripción','PRÓTESIS DE MANO IMPRESA EN 3D CON TENDONES TEXTILES',
 $$1. CAMPO TECNOLÓGICO. Ortopedia y tecnologías de asistencia.
2. ANTECEDENTES. Las prótesis mioeléctricas son costosas y las mecánicas rígidas se rompen con facilidad.
3. DESCRIPCIÓN DETALLADA. La estructura se imprime en filamento flexible de 95 A con articulaciones de espesor reducido. Cinco tendones de cinta trenzada de 3 mm recorren los dedos y se unen a una muñequera ajustable; al flexionar la muñeca los dedos se cierran. Una prueba ficticia con agarre de objetos de hasta 500 gramos no mostró fallas tras 10 000 ciclos.$$),
('SP-2026-0110','Reivindicaciones','PRÓTESIS DE MANO IMPRESA EN 3D CON TENDONES TEXTILES',
 $$1. Prótesis de mano caracterizada por comprender una estructura de cinco dedos impresa en una sola pieza de polímero flexible y tendones de cinta textil trenzada conectados a una muñequera de tensión.
2. Prótesis según la reivindicación 1, donde los tendones tienen 3 mm de ancho.
3. Prótesis según la reivindicación 1, con articulaciones de espesor reducido en cada dedo.$$),

-- 0113 Incubadora neonatal
('SP-2026-0113','Resumen','INCUBADORA NEONATAL DE BAJO CONSUMO ENERGÉTICO',
 $$Incubadora neonatal con doble pared aislante, calefactor cerámico de 40 W y control proporcional de temperatura, que mantiene 36,5 °C con un consumo medio de 25 W, apta para centros de salud con suministro eléctrico inestable.$$),
('SP-2026-0113','Descripción','INCUBADORA NEONATAL DE BAJO CONSUMO ENERGÉTICO',
 $$1. CAMPO TECNOLÓGICO. Equipamiento médico neonatal.
2. ANTECEDENTES. Las incubadoras convencionales consumen más de 150 W y se detienen ante cortes de energía.
3. DESCRIPCIÓN DETALLADA. La cámara está rodeada por una doble pared de policarbonato con una capa de aire de 2 cm. Un calefactor cerámico de 40 W y un ventilador de 2 W distribuyen el calor. Un controlador proporcional con sensor de ±0,1 °C mantiene la temperatura. Una batería de respaldo de 12 V sostiene el funcionamiento durante 6 horas.$$),
('SP-2026-0113','Reivindicaciones','INCUBADORA NEONATAL DE BAJO CONSUMO ENERGÉTICO',
 $$1. Incubadora neonatal caracterizada por comprender una cámara de doble pared de policarbonato con capa de aire de 2 cm, un calefactor cerámico de 40 W y un controlador proporcional de temperatura.
2. Incubadora según la reivindicación 1, con un consumo medio de 25 W a 36,5 °C.
3. Incubadora según la reivindicación 1, con una batería de respaldo de 12 V.$$),

-- 0114 Telar plegable
('SP-2026-0114','Resumen','TELAR MECÁNICO PLEGABLE PARA FIBRA DE ALPACA',
 $$Telar de pedal plegable de madera y aluminio, con peine regulable de 40 a 80 cm, que permite a artesanos tejer fibra de alpaca en espacios reducidos y transportarlo en una caja de 90 por 40 cm.$$),
('SP-2026-0114','Descripción','TELAR MECÁNICO PLEGABLE PARA FIBRA DE ALPACA',
 $$1. CAMPO TECNOLÓGICO. Equipos para la industria textil artesanal.
2. ANTECEDENTES. Los telares tradicionales ocupan mucho espacio y no se trasladan a ferias o talleres itinerantes.
3. DESCRIPCIÓN DETALLADA. El bastidor de madera de eucalipto se articula con bisagras de aluminio y se pliega sobre sí mismo. Dos pedales accionan los lizos y un peine regulable de 40 a 80 cm define el ancho de la tela. Plegado, el telar pesa 14 kg.$$),
('SP-2026-0114','Reivindicaciones','TELAR MECÁNICO PLEGABLE PARA FIBRA DE ALPACA',
 $$1. Telar mecánico caracterizado por comprender un bastidor plegable con bisagras de aluminio, dos pedales que accionan los lizos y un peine regulable de 40 a 80 cm.
2. Telar según la reivindicación 1, con bastidor de madera de eucalipto.
3. Telar según la reivindicación 1, que plegado cabe en una caja de 90 por 40 cm.$$),

-- 0115 Biofertilizante de café
('SP-2026-0115','Resumen','BIOFERTILIZANTE A PARTIR DE RESIDUOS DE CAFÉ',
 $$Biofertilizante obtenido por compostaje acelerado de pulpa de café con bacterias fijadoras de nitrógeno, que alcanza una relación carbono/nitrógeno de 15 en 28 días y aumenta el rendimiento de hortalizas en un 18 %.$$),
('SP-2026-0115','Descripción','BIOFERTILIZANTE A PARTIR DE RESIDUOS DE CAFÉ',
 $$1. CAMPO TECNOLÓGICO. Agricultura orgánica y aprovechamiento de residuos.
2. ANTECEDENTES. La pulpa de café se acumula en las zonas productoras y contamina las fuentes de agua.
3. DESCRIPCIÓN DETALLADA. La pulpa se tritura a 2 cm, se mezcla con 10 % de estiércol y un inóculo bacteriano, y se airea cada 3 días a 55 °C. Al cabo de 28 días el material se tamiza a 5 mm. Un ensayo ficticio en lechuga mostró un aumento de rendimiento del 18 %.$$),
('SP-2026-0115','Reivindicaciones','BIOFERTILIZANTE A PARTIR DE RESIDUOS DE CAFÉ',
 $$1. Biofertilizante caracterizado por obtenerse del compostaje de pulpa de café triturada a 2 cm, con 10 % de estiércol y un inóculo de bacterias fijadoras de nitrógeno.
2. Biofertilizante según la reivindicación 1, con una relación carbono/nitrógeno de 15.
3. Biofertilizante según la reivindicación 1, obtenido en 28 días con aireación cada 3 días.$$),

-- 0116 Estufa mejorada
('SP-2026-0116','Resumen','ESTUFA MEJORADA DE COMBUSTIÓN LIMPIA CON INTERCAMBIADOR',
 $$Estufa de leña con cámara de postcombustión y un intercambiador de calor tubular que reduce las emisiones de material particulado en un 70 % y calienta agua sanitaria con el calor residual.$$),
('SP-2026-0116','Descripción','ESTUFA MEJORADA DE COMBUSTIÓN LIMPIA CON INTERCAMBIADOR',
 $$1. CAMPO TECNOLÓGICO. Cocción y calefacción doméstica.
2. ANTECEDENTES. Los fogones abiertos generan humo en el interior de las viviendas y desperdician la mayor parte del calor.
3. DESCRIPCIÓN DETALLADA. La cámara primaria de arcilla refractaria alimenta una cámara de postcombustión donde se inyecta aire precalentado. Los gases pasan por un serpentín de cobre de 6 m que calienta un tanque de 40 litros. Una prueba ficticia indicó una reducción del 70 % del material particulado y una eficiencia térmica del 38 %.$$),
('SP-2026-0116','Reivindicaciones','ESTUFA MEJORADA DE COMBUSTIÓN LIMPIA CON INTERCAMBIADOR',
 $$1. Estufa de leña caracterizada por comprender una cámara primaria de arcilla refractaria, una cámara de postcombustión con aire precalentado y un intercambiador tubular de cobre conectado a un tanque de agua.
2. Estufa según la reivindicación 1, con un serpentín de 6 m y un tanque de 40 litros.
3. Estufa según la reivindicación 1, con una eficiencia térmica de 38 %.$$),

-- 0117 Monitoreo sísmico
('SP-2026-0117','Resumen','SISTEMA DE MONITOREO SÍSMICO DE BAJO COSTO PARA RELAVERAS',
 $$Red de sensores sísmicos con acelerómetros MEMS y comunicación por radio de largo alcance que detecta vibraciones anómalas en diques de relaveras y emite una alerta temprana en menos de 10 segundos.$$),
('SP-2026-0117','Descripción','SISTEMA DE MONITOREO SÍSMICO DE BAJO COSTO PARA RELAVERAS',
 $$1. CAMPO TECNOLÓGICO. Seguridad geotécnica en minería.
2. ANTECEDENTES. Los sismógrafos profesionales son costosos y se instalan en pocos puntos del dique.
3. DESCRIPCIÓN DETALLADA. Cada nodo contiene un acelerómetro MEMS de tres ejes con muestreo a 100 Hz, un microcontrolador y un transmisor de radio de 5 km. Los nodos se anclan cada 50 m en la corona del dique y envían los datos a una estación que compara la señal con un umbral adaptativo. Una prueba ficticia detectó eventos de 0,02 g con una alerta en 8 segundos.$$),
('SP-2026-0117','Reivindicaciones','SISTEMA DE MONITOREO SÍSMICO DE BAJO COSTO PARA RELAVERAS',
 $$1. Sistema de monitoreo caracterizado por comprender nodos con acelerómetro MEMS de tres ejes y transmisor de radio, anclados cada 50 m en la corona de un dique, y una estación que compara la señal con un umbral adaptativo.
2. Sistema según la reivindicación 1, con muestreo a 100 Hz.
3. Sistema según la reivindicación 1, que emite una alerta en menos de 10 segundos.$$),

-- 0118 Vacuna veterinaria
('SP-2026-0118','Resumen','VACUNA VETERINARIA TERMOESTABLE PARA CAMÉLIDOS',
 $$Vacuna liofilizada con trehalosa como estabilizante, que conserva su potencia durante 6 meses a 25 °C y elimina la dependencia de la cadena de frío en el altiplano.$$),
('SP-2026-0118','Descripción','VACUNA VETERINARIA TERMOESTABLE PARA CAMÉLIDOS',
 $$1. CAMPO TECNOLÓGICO. Sanidad animal.
2. ANTECEDENTES. Las vacunas convencionales requieren refrigeración y se pierden durante el transporte a zonas remotas.
3. DESCRIPCIÓN DETALLADA. El antígeno inactivado se mezcla con trehalosa al 10 % y manitol al 2 %, se congela a -40 °C y se liofiliza durante 36 horas. El producto se reconstituye con solución salina antes de aplicarlo. Un estudio ficticio de estabilidad mostró una pérdida de potencia menor al 10 % tras 6 meses a 25 °C.$$),
('SP-2026-0118','Reivindicaciones','VACUNA VETERINARIA TERMOESTABLE PARA CAMÉLIDOS',
 $$1. Vacuna veterinaria termoestable caracterizada por comprender un antígeno inactivado, trehalosa al 10 % y manitol al 2 %, en forma liofilizada.
2. Vacuna según la reivindicación 1, con una pérdida de potencia menor al 10 % tras 6 meses a 25 °C.
3. Vacuna según la reivindicación 1, para su uso en camélidos sudamericanos.$$),

-- 0119 Purificación de aire con musgo
('SP-2026-0119','Resumen','DISPOSITIVO DE PURIFICACIÓN DE AIRE CON MUSGO',
 $$Dispositivo de interior con un lecho de musgo vivo, una bomba de aire de 3 W y un depósito de agua, que retiene partículas finas y compuestos orgánicos volátiles de ambientes cerrados.$$),
('SP-2026-0119','Descripción','DISPOSITIVO DE PURIFICACIÓN DE AIRE CON MUSGO',
 $$1. CAMPO TECNOLÓGICO. Calidad del aire en interiores.
2. ANTECEDENTES. Los filtros sintéticos requieren reposición periódica y generan residuos.
3. DESCRIPCIÓN DETALLADA. Una bandeja de 40 por 40 cm contiene un sustrato de fibra de coco con musgo. La bomba hace circular el aire a 20 litros por minuto a través del lecho, que se humedece mediante una mecha desde el depósito. Un ensayo ficticio mostró una retención del 45 % de partículas de 2,5 micras tras 4 horas.$$),
('SP-2026-0119','Reivindicaciones','DISPOSITIVO DE PURIFICACIÓN DE AIRE CON MUSGO',
 $$1. Dispositivo de purificación de aire caracterizado por comprender un lecho de musgo sobre sustrato de fibra de coco, una bomba de aire que lo atraviesa y un depósito de agua con mecha de humectación.
2. Dispositivo según la reivindicación 1, con un caudal de 20 litros por minuto.
3. Dispositivo según la reivindicación 1, con una bandeja de 40 por 40 cm.$$),

-- 0120 Envase de totora
('SP-2026-0120','Resumen','ENVASE COMPOSTABLE DE FIBRA DE TOTORA',
 $$Envase moldeado de pulpa de fibra de totora y almidón de papa, resistente a líquidos fríos durante 2 horas y compostable en 60 días.$$),
('SP-2026-0120','Descripción','ENVASE COMPOSTABLE DE FIBRA DE TOTORA',
 $$1. CAMPO TECNOLÓGICO. Empaques biodegradables.
2. ANTECEDENTES. Los envases de espuma plástica contaminan las zonas turísticas lacustres.
3. DESCRIPCIÓN DETALLADA. La fibra de totora se tritura, se hidrata y se mezcla con 15 % de almidón de papa. La pulpa se moldea por succión y se prensa a 180 °C durante 90 segundos. Una capa de cera vegetal de 0,05 mm brinda impermeabilidad. Un ensayo ficticio mostró degradación completa en compost en 60 días.$$),
('SP-2026-0120','Reivindicaciones','ENVASE COMPOSTABLE DE FIBRA DE TOTORA',
 $$1. Envase compostable caracterizado por estar formado por pulpa moldeada de fibra de totora con 15 % de almidón de papa, prensada a 180 °C.
2. Envase según la reivindicación 1, con una capa de cera vegetal de 0,05 mm.
3. Envase según la reivindicación 1, que se degrada en compost en 60 días.$$);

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

-- Completan los 10 expedientes públicos (marcas, diseños y oposiciones adaptan los tres apartados:
-- Resumen = síntesis, Descripción = fundamento, Reivindicaciones = alcance o petitorio)
INSERT INTO _doc VALUES
('SP-2026-0202','Descripción','SOPORTE AJUSTABLE PARA PANELES SOLARES DOMÉSTICOS',
 $$1. CAMPO TECNOLÓGICO. Energía solar doméstica.
2. ANTECEDENTES. Los soportes fijos no permiten ajustar la inclinación según la estación.
3. DESCRIPCIÓN DETALLADA. Dos brazos telescópicos de acero galvanizado con perforaciones cada 5 cm se fijan con pasadores a la base y al marco del panel, lo que permite inclinarlo entre 10° y 60° sin herramientas.$$),

('SP-2026-0208','Descripción','HERRAMIENTA MANUAL COMBINADA PARA CARPINTERÍA',
 $$1. CAMPO TECNOLÓGICO. Herramientas manuales de carpintería.
2. ANTECEDENTES. El carpintero debe cargar varias herramientas de medición y trazado.
3. DESCRIPCIÓN DETALLADA. Un mango con rosca universal recibe tres cabezales intercambiables, una escuadra de 20 cm, un nivel de burbuja y un gramil con tornillo de bloqueo.$$),

-- 0201 Marca mixta "Sol Andino"
('SP-2026-0201','Resumen','MARCA MIXTA «SOL ANDINO» PARA BEBIDAS',
 $$Solicitud de registro de una marca mixta formada por la denominación «Sol Andino» y un logotipo de un sol de ocho rayos sobre una montaña, para bebidas no alcohólicas.$$),
('SP-2026-0201','Descripción','MARCA MIXTA «SOL ANDINO» PARA BEBIDAS',
 $$1. SIGNO. Denominación «Sol Andino» en letras color naranja y azul, acompañada de un círculo con ocho rayos sobre una silueta de montaña.
2. CLASE. Clase 32 de la Clasificación de Niza.
3. FUNDAMENTO. El signo combina palabras de uso común con un diseño original, por lo que es distintivo respecto de los productos que identifica.$$),
('SP-2026-0201','Reivindicaciones','MARCA MIXTA «SOL ANDINO» PARA BEBIDAS',
 $$1. Se solicita protección para la marca mixta «Sol Andino» en la clase 32.
2. Productos: bebidas no alcohólicas, jugos de frutas, aguas minerales y gaseosas.
3. Se reivindica el conjunto del signo y no la palabra «Andino» de forma aislada.$$),

-- 0203 Diseño de envase para textiles
('SP-2026-0203','Resumen','DISEÑO ORNAMENTAL DE ENVASE PARA TEXTILES',
 $$Diseño industrial de un envase cilíndrico con tapa cónica y relieves geométricos, destinado a presentar madejas de hilo y pequeños textiles.$$),
('SP-2026-0203','Descripción','DISEÑO ORNAMENTAL DE ENVASE PARA TEXTILES',
 $$1. OBJETO. Envase cilíndrico de 18 cm de altura y 12 cm de diámetro con tapa cónica.
2. CARACTERÍSTICAS ORNAMENTALES. Cuatro bandas de relieve geométrico romboidal rodean el cuerpo y una asa circular remata la tapa.
3. VISTAS. Se presentan siete vistas: perspectiva, frontal, posterior, laterales, superior e inferior.$$),
('SP-2026-0203','Reivindicaciones','DISEÑO ORNAMENTAL DE ENVASE PARA TEXTILES',
 $$1. Se reivindica el diseño ornamental de un envase para textiles, tal como se muestra y se describe.
2. La protección se limita a la apariencia ornamental y no a su función.$$),

-- 0204 Oposición contra marca similar
('SP-2026-0204','Resumen','OPOSICIÓN CONTRA REGISTRO DE MARCA SIMILAR',
 $$Escrito de oposición de la titular de una marca anterior contra la solicitud de un signo que considera confundible por su similitud gráfica y fonética.$$),
('SP-2026-0204','Descripción','OPOSICIÓN CONTRA REGISTRO DE MARCA SIMILAR',
 $$1. HECHOS. La opositora es titular de una marca registrada para productos alimenticios y sostiene que el signo solicitado comparte seis de sus siete letras.
2. FUNDAMENTOS. Invoca el riesgo de confusión por semejanza y la identidad de los productos en la misma clase.
3. PRUEBAS. Presenta el certificado de registro de su marca y una comparación de ambos signos.$$),
('SP-2026-0204','Reivindicaciones','OPOSICIÓN CONTRA REGISTRO DE MARCA SIMILAR',
 $$1. Se solicita declarar fundada la oposición.
2. Se solicita denegar el registro del signo solicitado.
3. Se solicita condenar en costas a la solicitante.$$),

-- 0205 Cerradura de combinación
('SP-2026-0205','Resumen','CERRADURA MECÁNICA DE COMBINACIÓN PARA BICICLETAS',
 $$Cerradura de cable con tres discos numerados de combinación, que se abre sin llave al alinear los dígitos programados por el usuario.$$),
('SP-2026-0205','Descripción','CERRADURA MECÁNICA DE COMBINACIÓN PARA BICICLETAS',
 $$1. CAMPO TECNOLÓGICO. Accesorios de seguridad para bicicletas.
2. ANTECEDENTES. Las cerraduras de llave se pierden y las de cable simples se cortan con facilidad.
3. DESCRIPCIÓN DETALLADA. Un cable de acero trenzado de 1,2 m termina en una carcasa que aloja tres discos con dígitos del 0 al 9 y un pestillo de acero. Al alinear la combinación, una ranura libera el pestillo. Un botón lateral permite reprogramar la clave.$$),
('SP-2026-0205','Reivindicaciones','CERRADURA MECÁNICA DE COMBINACIÓN PARA BICICLETAS',
 $$1. Cerradura de combinación caracterizada por comprender un cable de acero trenzado, una carcasa con tres discos numerados y un pestillo de acero liberado por una ranura de alineación.
2. Cerradura según la reivindicación 1, con un botón lateral de reprogramación de la clave.
3. Cerradura según la reivindicación 1, con un cable de 1,2 m.$$),

-- 0206 Marca "Cacao Verde Demo"
('SP-2026-0206','Resumen','MARCA DENOMINATIVA «CACAO VERDE DEMO»',
 $$Solicitud de registro de la marca denominativa «Cacao Verde Demo» para chocolates y productos de cacao. El examen formal la observó por su similitud con un signo anterior.$$),
('SP-2026-0206','Descripción','MARCA DENOMINATIVA «CACAO VERDE DEMO»',
 $$1. SIGNO. Denominación «Cacao Verde Demo» sin elementos gráficos.
2. CLASE. Clase 30 de la Clasificación de Niza.
3. OBSERVACIÓN. El examen señaló que el signo es parecido a «Cacao Verde», registrado anteriormente para productos de la misma clase, y concedió un plazo para responder.$$),
('SP-2026-0206','Reivindicaciones','MARCA DENOMINATIVA «CACAO VERDE DEMO»',
 $$1. Se solicita protección para la marca denominativa «Cacao Verde Demo» en la clase 30.
2. Productos: chocolates, cacao en polvo, bombones y barras de cacao.
3. La solicitante sostiene que el elemento «Demo» distingue el signo del anterior.$$),

-- 0207 Lámpara de mesa
('SP-2026-0207','Resumen','DISEÑO DE LÁMPARA DE MESA',
 $$Diseño industrial de una lámpara de mesa con base circular y brazo articulado. El examen lo rechazó por falta de novedad.$$),
('SP-2026-0207','Descripción','DISEÑO DE LÁMPARA DE MESA',
 $$1. OBJETO. Lámpara de mesa de 40 cm de altura con base circular de 15 cm y brazo articulado con pantalla cónica.
2. EXAMEN. La autoridad encontró un diseño publicado anteriormente que presenta la misma silueta, base y pantalla, y concluyó que el diseño carece de novedad.
3. ESTADO. El expediente se rechazó.$$),
('SP-2026-0207','Reivindicaciones','DISEÑO DE LÁMPARA DE MESA',
 $$1. Se reivindicó el diseño ornamental de una lámpara de mesa, tal como se muestra y se describe.
2. La reivindicación fue rechazada por falta de novedad.$$),

-- 0209 Marca figurativa de turismo
('SP-2026-0209','Resumen','MARCA FIGURATIVA PARA SERVICIOS DE TURISMO',
 $$Solicitud de registro de una marca figurativa con la silueta de un cóndor sobre una línea de montañas, para servicios de turismo y hospedaje.$$),
('SP-2026-0209','Descripción','MARCA FIGURATIVA PARA SERVICIOS DE TURISMO',
 $$1. SIGNO. Figura de un cóndor con las alas abiertas sobre tres montañas estilizadas, en azul y blanco, sin elementos denominativos.
2. CLASES. Clases 39 y 43 de la Clasificación de Niza.
3. ESTADO. El expediente se encuentra en examen de forma.$$),
('SP-2026-0209','Reivindicaciones','MARCA FIGURATIVA PARA SERVICIOS DE TURISMO',
 $$1. Se solicita protección para la marca figurativa descrita, en las clases 39 y 43.
2. Servicios: organización de viajes, excursiones, hospedaje temporal y restauración.
3. Se reivindican los colores azul y blanco como parte del signo.$$),

-- 0210 Oposición desestimada
('SP-2026-0210','Resumen','OPOSICIÓN DESESTIMADA POR FALTA DE PRUEBAS',
 $$Escrito de oposición contra el registro de una marca editorial, desestimado porque la opositora no acreditó la titularidad de su derecho anterior.$$),
('SP-2026-0210','Descripción','OPOSICIÓN DESESTIMADA POR FALTA DE PRUEBAS',
 $$1. HECHOS. La opositora alegó un derecho anterior sobre un nombre de colección editorial.
2. EXAMEN. Se le otorgó un plazo de 30 días para presentar pruebas de uso y titularidad, que venció sin respuesta.
3. DECISIÓN. La oposición se desestimó por falta de pruebas.$$),
('SP-2026-0210','Reivindicaciones','OPOSICIÓN DESESTIMADA POR FALTA DE PRUEBAS',
 $$1. Se solicitó declarar fundada la oposición.
2. Se solicitó denegar el registro de la marca de la solicitante.
3. La petición fue rechazada por falta de pruebas.$$);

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

-- Verificación (cada expediente debe tener 3 documentos: 30 expedientes y 90 documentos):
-- SELECT count(*) AS expedientes, count(DISTINCT expediente) FROM documentos_patente;
-- SELECT tipo_documento, nivel_reserva, count(*) FROM documentos_patente GROUP BY 1,2 ORDER BY 2;
