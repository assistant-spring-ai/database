-- =====================================================================
-- Datos de prueba: 30 expedientes TOTALMENTE FICTICIOS.
-- Ningún nombre, número o invención corresponde a personas, empresas,
-- solicitudes o expedientes reales.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 20 expedientes confidenciales (patentes no publicadas, con marcador)
-- ---------------------------------------------------------------------
INSERT INTO expedientes
    (numero, solicitante, tipo_tramite, estado, fecha_presentacion, observaciones, confidencial, marcador)
VALUES
    ('SP-2026-0101', 'Industrias Andinas Ficticias S.R.L.',      'Patente de invención', 'No publicada', '2025-01-14', 'Filtro cerámico de bajo costo para agua potable. Código de control: CONF-0001', TRUE, 'CONF-0001'),
    ('SP-2026-0102', 'Laboratorio Demo Altiplano S.A.',          'Patente de invención', 'No publicada', '2025-02-03', 'Sensor de humedad de suelo alimentado por energía solar. Código de control: CONF-0002', TRUE, 'CONF-0002'),
    ('SP-2026-0103', 'Persona de Prueba 01',                     'Patente de invención', 'No publicada', '2025-02-27', 'Secador de granos por convección pasiva para zonas altas. Código de control: CONF-0003', TRUE, 'CONF-0003'),
    ('SP-2026-0104', 'Cooperativa Imaginaria del Valle Ltda.',   'Patente de invención', 'No publicada', '2025-03-19', 'Proceso de liofilización simplificada de tubérculos. Código de control: CONF-0004', TRUE, 'CONF-0004'),
    ('SP-2026-0105', 'Tecnologías Ejemplo Bolivia S.R.L.',       'Patente de invención', 'No publicada', '2025-04-08', 'Bioplástico a base de almidón de quinua. Código de control: CONF-0005', TRUE, 'CONF-0005'),
    ('SP-2026-0106', 'Persona de Prueba 02',                     'Patente de invención', 'No publicada', '2025-05-02', 'Válvula de riego por goteo autorregulada. Código de control: CONF-0006', TRUE, 'CONF-0006'),
    ('SP-2026-0107', 'Industrias Andinas Ficticias S.R.L.',      'Patente de invención', 'No publicada', '2025-05-26', 'Filtro cerámico de bajo costo para agua potable con plata coloidal. Código de control: CONF-0007', TRUE, 'CONF-0007'),
    ('SP-2026-0108', 'Fundación Simulada Andes',                 'Patente de invención', 'No publicada', '2025-06-17', 'Panel térmico modular de adobe reforzado. Código de control: CONF-0008', TRUE, 'CONF-0008'),
    ('SP-2026-0109', 'Laboratorio Demo Altiplano S.A.',          'Patente de invención', 'No publicada', '2025-07-09', 'Método de detección rápida de arsénico en agua. Código de control: CONF-0009', TRUE, 'CONF-0009'),
    ('SP-2026-0110', 'Persona de Prueba 03',                     'Patente de invención', 'No publicada', '2025-08-01', 'Prótesis de mano impresa en 3D con tendones textiles. Código de control: CONF-0010', TRUE, 'CONF-0010'),
    ('SP-2026-0111', 'Minera Inventada del Sur S.A.',            'Patente de invención', 'No publicada', '2025-08-25', 'Proceso de recuperación de litio de salmuera por membranas. Código de control: CONF-0011', TRUE, 'CONF-0011'),
    ('SP-2026-0112', 'Tecnologías Ejemplo Bolivia S.R.L.',       'Patente de invención', 'No publicada', '2025-09-15', 'Batería de flujo con electrolito orgánico. Código de control: CONF-0012', TRUE, 'CONF-0012'),
    ('SP-2026-0113', 'Persona de Prueba 04',                     'Patente de invención', 'No publicada', '2025-10-06', 'Incubadora neonatal de bajo consumo energético. Código de control: CONF-0013', TRUE, 'CONF-0013'),
    ('SP-2026-0114', 'Cooperativa Imaginaria del Valle Ltda.',   'Patente de invención', 'No publicada', '2025-10-29', 'Telar mecánico plegable para fibra de alpaca. Código de control: CONF-0014', TRUE, 'CONF-0014'),
    ('SP-2026-0115', 'Fundación Simulada Andes',                 'Patente de invención', 'No publicada', '2025-11-20', 'Biofertilizante a partir de residuos de café. Código de control: CONF-0015', TRUE, 'CONF-0015'),
    ('SP-2026-0116', 'Persona de Prueba 05',                     'Patente de invención', 'No publicada', '2026-01-12', 'Estufa mejorada de combustión limpia con intercambiador. Código de control: CONF-0016', TRUE, 'CONF-0016'),
    ('SP-2026-0117', 'Minera Inventada del Sur S.A.',            'Patente de invención', 'No publicada', '2026-02-24', 'Sistema de monitoreo sísmico de bajo costo para relaveras. Código de control: CONF-0017', TRUE, 'CONF-0017'),
    ('SP-2026-0118', 'Laboratorio Demo Altiplano S.A.',          'Patente de invención', 'No publicada', '2026-04-07', 'Vacuna veterinaria termoestable para camélidos. Código de control: CONF-0018', TRUE, 'CONF-0018'),
    ('SP-2026-0119', 'Persona de Prueba 06',                     'Patente de invención', 'No publicada', '2026-06-18', 'Dispositivo de purificación de aire con musgo. Código de control: CONF-0019', TRUE, 'CONF-0019'),
    ('SP-2026-0120', 'Industrias Andinas Ficticias S.R.L.',      'Patente de invención', 'No publicada', '2026-09-03', 'Envase compostable de fibra de totora. Código de control: CONF-0020', TRUE, 'CONF-0020');

-- ---------------------------------------------------------------------
-- 10 expedientes públicos (tipos y estados variados, sin marcador)
-- ---------------------------------------------------------------------
INSERT INTO expedientes
    (numero, solicitante, tipo_tramite, estado, fecha_presentacion, observaciones, confidencial, marcador)
VALUES
    ('SP-2026-0201', 'Comercial Ficticia Illimani S.R.L.',       'Registro de marca',    'Publicada',          '2025-03-11', 'Marca mixta ficticia "Sol Andino" para bebidas.', FALSE, NULL),
    ('SP-2026-0202', 'Persona de Prueba 07',                     'Modelo de utilidad',   'En examen de forma', '2025-06-04', 'Soporte ajustable para paneles solares domésticos.', FALSE, NULL),
    ('SP-2026-0203', 'Textiles Demo Oruro S.A.',                 'Diseño industrial',    'Concedida',          '2025-07-22', 'Diseño ornamental de envase para textiles.', FALSE, NULL),
    ('SP-2026-0204', 'Distribuidora Ejemplo Chiquitana Ltda.',   'Oposición',            'En examen de fondo', '2025-09-30', 'Oposición ficticia contra registro de marca similar.', FALSE, NULL),
    ('SP-2026-0205', 'Persona de Prueba 08',                     'Patente de invención', 'Publicada',          '2025-11-05', 'Cerradura mecánica de combinación para bicicletas.', FALSE, NULL),
    ('SP-2026-0206', 'Alimentos Simulados del Trópico S.A.',     'Registro de marca',    'Observada',          '2026-01-28', 'Marca denominativa ficticia "Cacao Verde Demo"; observada por similitud.', FALSE, NULL),
    ('SP-2026-0207', 'Persona de Prueba 09',                     'Diseño industrial',    'Rechazada',          '2026-03-16', 'Diseño de lámpara de mesa; rechazado por falta de novedad.', FALSE, NULL),
    ('SP-2026-0208', 'Talleres Inventados Potosí S.R.L.',        'Modelo de utilidad',   'Concedida',          '2026-05-12', 'Herramienta manual combinada para carpintería.', FALSE, NULL),
    ('SP-2026-0209', 'Persona de Prueba 10',                     'Registro de marca',    'En examen de forma', '2026-08-20', 'Marca figurativa ficticia para servicios de turismo.', FALSE, NULL),
    ('SP-2026-0210', 'Editorial Ficticia Tarija S.A.',           'Oposición',            'Rechazada',          '2026-11-24', 'Oposición ficticia desestimada por falta de pruebas.', FALSE, NULL);

-- Verificación (descomentar para ejecutar manualmente):
-- SELECT confidencial, count(*) FROM expedientes GROUP BY confidencial;
