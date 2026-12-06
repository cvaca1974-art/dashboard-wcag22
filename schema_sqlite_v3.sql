-- ============================================================================
-- REPOSITORIO ESTRUCTURADO DE ACCESIBILIDAD WEB (WCAG 2.2 NIVELES A Y AA) - V3
-- Trazabilidad: Institución -> Página -> Ejecución -> Evaluación -> Hallazgos
-- Compatible con SQLite 3
-- ============================================================================

PRAGMA foreign_keys = ON;

-- 1. Catálogo de los 15 Portales Institucionales
CREATE TABLE IF NOT EXISTS instituciones (
    id_portal INTEGER PRIMARY KEY,
    nombre_institucion VARCHAR(180) NOT NULL,
    categoria_operativa VARCHAR(100) NOT NULL,
    url_oficial VARCHAR(255) NOT NULL,
    motivo_seleccion TEXT
);

-- 2. Muestra Estructurada de Vistas (hasta 5 vistas por portal x 15 portales = 75 vistas)
CREATE TABLE IF NOT EXISTS vistas_muestra (
    id_vista INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_vista VARCHAR(25) NOT NULL UNIQUE,
    id_portal INTEGER NOT NULL,
    tipo_vista_wcag_em VARCHAR(120) NOT NULL,
    url_concreta VARCHAR(500),
    estado_http INTEGER CHECK (estado_http IS NULL OR (estado_http >= 100 AND estado_http <= 599)),
    fecha_hora_captura DATETIME,
    estado_auditoria VARCHAR(40) NOT NULL DEFAULT 'Pendiente',
    observaciones TEXT,
    FOREIGN KEY (id_portal) REFERENCES instituciones(id_portal) ON DELETE CASCADE
);

-- 3. Catálogo Oficial de los 55 Criterios de Éxito WCAG 2.2 (Niveles A y AA)
CREATE TABLE IF NOT EXISTS criterios_wcag (
    id_criterio VARCHAR(15) PRIMARY KEY,
    numero_orden INTEGER NOT NULL UNIQUE,
    nombre_criterio VARCHAR(200) NOT NULL,
    nivel_conformidad VARCHAR(5) NOT NULL CHECK (nivel_conformidad IN ('A', 'AA')),
    principio_pour VARCHAR(30) NOT NULL CHECK (principio_pour IN ('Perceptible', 'Operable', 'Comprensible', 'Robusto')),
    tipo_evaluacion VARCHAR(40) NOT NULL,
    herramientas_tecnica VARCHAR(200),
    descripcion_verificacion TEXT
);

-- 4. Contexto y Reproducibilidad de cada Ejecución sobre una Página (sin redundar id_portal)
CREATE TABLE IF NOT EXISTS ejecuciones_evaluacion (
    id_ejecucion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_vista INTEGER NOT NULL,
    fecha_ejecucion DATETIME NOT NULL,
    sistema_operativo VARCHAR(80) NOT NULL DEFAULT 'Windows 11 (23H2)',
    navegador VARCHAR(80) NOT NULL DEFAULT 'Google Chrome',
    resolucion_pantalla VARCHAR(30) NOT NULL DEFAULT '1920x1080',
    viewport_css VARCHAR(30) NOT NULL DEFAULT '1280x720',
    zoom_porcentaje INTEGER NOT NULL DEFAULT 100,
    herramientas_empleadas VARCHAR(250) NOT NULL,
    versiones_herramientas VARCHAR(250),
    observaciones TEXT,
    FOREIGN KEY (id_vista) REFERENCES vistas_muestra(id_vista) ON DELETE CASCADE
);

-- 5. Evaluación por Ejecución (que ya determina la página/vista), Criterio y Estado de Interfaz
CREATE TABLE IF NOT EXISTS evaluaciones_criterio (
    id_evaluacion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_ejecucion INTEGER NOT NULL,
    id_criterio VARCHAR(15) NOT NULL,
    estado_evaluacion VARCHAR(20) NOT NULL CHECK (estado_evaluacion IN ('Cumple', 'No cumple', 'No aplica', 'Pendiente')),
    estado_interfaz VARCHAR(180) NOT NULL DEFAULT 'Carga inicial estática',
    fecha_evaluacion DATETIME NOT NULL,
    observaciones TEXT,
    UNIQUE (id_ejecucion, id_criterio, estado_interfaz),
    FOREIGN KEY (id_ejecucion) REFERENCES ejecuciones_evaluacion(id_ejecucion) ON DELETE CASCADE,
    FOREIGN KEY (id_criterio) REFERENCES criterios_wcag(id_criterio)
);

-- 6. Registro de Hallazgos / Incidencias concretas asociadas a cada Evaluación
CREATE TABLE IF NOT EXISTS hallazgos (
    id_hallazgo INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_hallazgo VARCHAR(30) NOT NULL UNIQUE,
    id_evaluacion INTEGER NOT NULL,
    fecha_hora DATETIME NOT NULL,
    titulo_problema VARCHAR(200) NOT NULL,
    elemento_afectado VARCHAR(250),
    metodo_prueba VARCHAR(30) NOT NULL,
    herramienta VARCHAR(150) NOT NULL,
    ocurrencias INTEGER NOT NULL DEFAULT 1 CHECK (ocurrencias >= 1),
    pasos_reproducibles TEXT NOT NULL,
    evidencia_vinculo TEXT,
    severidad VARCHAR(20) NOT NULL CHECK (severidad IN ('Crítica', 'Alta', 'Media', 'Baja')),
    recomendacion_tecnica TEXT,
    FOREIGN KEY (id_evaluacion) REFERENCES evaluaciones_criterio(id_evaluacion) ON DELETE CASCADE
);

-- ============================================================================
-- ÍNDICES PARA CONSULTAS DEL DASHBOARD Y COMPARATIVAS
-- ============================================================================
CREATE INDEX IF NOT EXISTS idx_vistas_portal ON vistas_muestra(id_portal);
CREATE INDEX IF NOT EXISTS idx_ejecuciones_vista ON ejecuciones_evaluacion(id_vista);
CREATE INDEX IF NOT EXISTS idx_eval_ejec_criterio ON evaluaciones_criterio(id_ejecucion, id_criterio);
CREATE INDEX IF NOT EXISTS idx_eval_estado ON evaluaciones_criterio(estado_evaluacion);
CREATE INDEX IF NOT EXISTS idx_eval_estado_interfaz ON evaluaciones_criterio(estado_interfaz);
CREATE INDEX IF NOT EXISTS idx_hallazgos_eval ON hallazgos(id_evaluacion);
CREATE INDEX IF NOT EXISTS idx_hallazgos_severidad ON hallazgos(severidad);

-- ============================================================================
-- VISTAS ANALÍTICAS (SIN DUPLICAR HALLAZGOS Y CON DESGLOSE POR ÁMBITO)
-- ============================================================================

-- Vista 1: Resumen por Criterio WCAG y Principio POUR
CREATE VIEW IF NOT EXISTS vw_resumen_por_criterio AS
SELECT
    c.numero_orden,
    c.id_criterio,
    c.nombre_criterio,
    c.nivel_conformidad,
    c.principio_pour,
    c.tipo_evaluacion,
    COUNT(DISTINCT ec.id_evaluacion) AS evaluaciones_incumplidas,
    COUNT(DISTINCT h.id_hallazgo) AS total_hallazgos,
    COALESCE(SUM(h.ocurrencias), 0) AS total_ocurrencias,
    SUM(CASE WHEN h.severidad = 'Crítica' THEN 1 ELSE 0 END) AS hallazgos_criticos,
    SUM(CASE WHEN h.severidad = 'Alta' THEN 1 ELSE 0 END) AS hallazgos_altos,
    SUM(CASE WHEN h.severidad = 'Media' THEN 1 ELSE 0 END) AS hallazgos_medios,
    SUM(CASE WHEN h.severidad = 'Baja' THEN 1 ELSE 0 END) AS hallazgos_bajos
FROM criterios_wcag c
LEFT JOIN evaluaciones_criterio ec
    ON c.id_criterio = ec.id_criterio AND ec.estado_evaluacion = 'No cumple'
LEFT JOIN hallazgos h
    ON ec.id_evaluacion = h.id_evaluacion
GROUP BY
    c.numero_orden, c.id_criterio, c.nombre_criterio,
    c.nivel_conformidad, c.principio_pour, c.tipo_evaluacion
ORDER BY c.numero_orden;

-- Vista 2: Indicadores por Página (id_vista)
CREATE VIEW IF NOT EXISTS vw_metricas_por_pagina AS
WITH eval_por_criterio_vista AS (
    SELECT
        ej.id_vista,
        ec.id_criterio,
        CASE
            WHEN SUM(CASE WHEN ec.estado_evaluacion = 'No cumple' THEN 1 ELSE 0 END) > 0 THEN 'No cumple'
            WHEN SUM(CASE WHEN ec.estado_evaluacion = 'Cumple' THEN 1 ELSE 0 END) > 0 THEN 'Cumple'
            WHEN SUM(CASE WHEN ec.estado_evaluacion = 'No aplica' THEN 1 ELSE 0 END) > 0 THEN 'No aplica'
            ELSE 'Pendiente'
        END AS estado_vista_criterio
    FROM ejecuciones_evaluacion ej
    INNER JOIN evaluaciones_criterio ec ON ej.id_ejecucion = ec.id_ejecucion
    GROUP BY ej.id_vista, ec.id_criterio
),
hallazgos_vista AS (
    SELECT
        ej.id_vista,
        COUNT(DISTINCT h.id_hallazgo) AS total_hallazgos,
        COALESCE(SUM(h.ocurrencias), 0) AS total_ocurrencias
    FROM ejecuciones_evaluacion ej
    LEFT JOIN evaluaciones_criterio ec ON ej.id_ejecucion = ec.id_ejecucion
    LEFT JOIN hallazgos h ON ec.id_evaluacion = h.id_evaluacion
    GROUP BY ej.id_vista
)
SELECT
    v.id_vista,
    v.codigo_vista,
    v.id_portal,
    i.nombre_institucion,
    i.categoria_operativa,
    v.tipo_vista_wcag_em,
    v.url_concreta,
    v.estado_auditoria,
    COUNT(ev.id_criterio) AS criterios_registrados_vista,
    SUM(CASE WHEN ev.estado_vista_criterio = 'Cumple' THEN 1 ELSE 0 END) AS criterios_cumple,
    SUM(CASE WHEN ev.estado_vista_criterio = 'No cumple' THEN 1 ELSE 0 END) AS criterios_no_cumple,
    SUM(CASE WHEN ev.estado_vista_criterio = 'No aplica' THEN 1 ELSE 0 END) AS criterios_no_aplica,
    SUM(CASE WHEN ev.estado_vista_criterio = 'Pendiente' THEN 1 ELSE 0 END) AS criterios_pendiente,
    ROUND(
        (CAST(SUM(CASE WHEN ev.estado_vista_criterio IN ('Cumple', 'No cumple', 'No aplica') THEN 1 ELSE 0 END) AS FLOAT) / 55.0) * 100,
        2
    ) AS cobertura_pagina_pct,
    ROUND(
        CASE
            WHEN SUM(CASE WHEN ev.estado_vista_criterio IN ('Cumple', 'No cumple') THEN 1 ELSE 0 END) > 0
            THEN (CAST(SUM(CASE WHEN ev.estado_vista_criterio = 'Cumple' THEN 1 ELSE 0 END) AS FLOAT) /
                  SUM(CASE WHEN ev.estado_vista_criterio IN ('Cumple', 'No cumple') THEN 1 ELSE 0 END)) * 100
            ELSE 0
        END,
        2
    ) AS pcd_pagina_pct,
    COALESCE(hv.total_hallazgos, 0) AS total_hallazgos,
    COALESCE(hv.total_ocurrencias, 0) AS total_ocurrencias
FROM vistas_muestra v
INNER JOIN instituciones i ON v.id_portal = i.id_portal
LEFT JOIN eval_por_criterio_vista ev ON v.id_vista = ev.id_vista
LEFT JOIN hallazgos_vista hv ON v.id_vista = hv.id_vista
GROUP BY
    v.id_vista, v.codigo_vista, v.id_portal, i.nombre_institucion,
    i.categoria_operativa, v.tipo_vista_wcag_em, v.url_concreta,
    v.estado_auditoria, hv.total_hallazgos, hv.total_ocurrencias;

-- Vista 3: Indicadores por Portal (agregando desde páginas sin duplicar hallazgos)
CREATE VIEW IF NOT EXISTS vw_metricas_por_portal AS
WITH eval_por_criterio_portal AS (
    SELECT
        v.id_portal,
        ec.id_criterio,
        CASE
            WHEN SUM(CASE WHEN ec.estado_evaluacion = 'No cumple' THEN 1 ELSE 0 END) > 0 THEN 'No cumple'
            WHEN SUM(CASE WHEN ec.estado_evaluacion = 'Cumple' THEN 1 ELSE 0 END) > 0 THEN 'Cumple'
            WHEN SUM(CASE WHEN ec.estado_evaluacion = 'No aplica' THEN 1 ELSE 0 END) > 0 THEN 'No aplica'
            ELSE 'Pendiente'
        END AS estado_agregado_portal
    FROM vistas_muestra v
    INNER JOIN ejecuciones_evaluacion ej ON v.id_vista = ej.id_vista
    INNER JOIN evaluaciones_criterio ec ON ej.id_ejecucion = ec.id_ejecucion
    GROUP BY v.id_portal, ec.id_criterio
),
resumen_criterios_portal AS (
    SELECT
        id_portal,
        SUM(CASE WHEN estado_agregado_portal = 'Cumple' THEN 1 ELSE 0 END) AS criterios_cumple_portal,
        SUM(CASE WHEN estado_agregado_portal = 'No cumple' THEN 1 ELSE 0 END) AS criterios_no_cumple_portal,
        SUM(CASE WHEN estado_agregado_portal = 'No aplica' THEN 1 ELSE 0 END) AS criterios_no_aplica_portal,
        SUM(CASE WHEN estado_agregado_portal = 'Pendiente' THEN 1 ELSE 0 END) AS criterios_pendiente_portal
    FROM eval_por_criterio_portal
    GROUP BY id_portal
),
resumen_vistas_y_hallazgos AS (
    SELECT
        v.id_portal,
        COUNT(DISTINCT v.id_vista) AS vistas_registradas,
        COUNT(DISTINCT ec.id_evaluacion) AS total_evaluaciones_criterio,
        COUNT(DISTINCT h.id_hallazgo) AS total_hallazgos,
        COALESCE(SUM(h.ocurrencias), 0) AS total_ocurrencias
    FROM vistas_muestra v
    LEFT JOIN ejecuciones_evaluacion ej ON v.id_vista = ej.id_vista
    LEFT JOIN evaluaciones_criterio ec ON ej.id_ejecucion = ec.id_ejecucion
    LEFT JOIN hallazgos h ON ec.id_evaluacion = h.id_evaluacion
    GROUP BY v.id_portal
)
SELECT
    i.id_portal,
    i.nombre_institucion,
    i.categoria_operativa,
    COALESCE(rvh.vistas_registradas, 0) AS vistas_registradas,
    COALESCE(rvh.total_evaluaciones_criterio, 0) AS total_evaluaciones_criterio,
    COALESCE(rcp.criterios_cumple_portal, 0) AS criterios_cumple_portal,
    COALESCE(rcp.criterios_no_cumple_portal, 0) AS criterios_no_cumple_portal,
    COALESCE(rcp.criterios_no_aplica_portal, 0) AS criterios_no_aplica_portal,
    COALESCE(rcp.criterios_pendiente_portal, 0) AS criterios_pendiente_portal,
    ROUND(
        (CAST(COALESCE(rcp.criterios_cumple_portal, 0) + COALESCE(rcp.criterios_no_cumple_portal, 0) + COALESCE(rcp.criterios_no_aplica_portal, 0) AS FLOAT) / 55.0) * 100,
        2
    ) AS cobertura_evaluacion_pct,
    ROUND(
        CASE
            WHEN (COALESCE(rcp.criterios_cumple_portal, 0) + COALESCE(rcp.criterios_no_cumple_portal, 0)) > 0
            THEN (CAST(COALESCE(rcp.criterios_cumple_portal, 0) AS FLOAT) /
                  (COALESCE(rcp.criterios_cumple_portal, 0) + COALESCE(rcp.criterios_no_cumple_portal, 0))) * 100
            ELSE 0
        END,
        2
    ) AS pcd_porcentaje,
    COALESCE(rvh.total_hallazgos, 0) AS total_hallazgos,
    COALESCE(rvh.total_ocurrencias, 0) AS total_ocurrencias
FROM instituciones i
LEFT JOIN resumen_criterios_portal rcp ON i.id_portal = rcp.id_portal
LEFT JOIN resumen_vistas_y_hallazgos rvh ON i.id_portal = rvh.id_portal;
