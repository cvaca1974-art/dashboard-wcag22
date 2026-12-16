"""
ETL v3.7: Carga Matriz Excel WCAG 2.2 (v3) hacia SQLite (accesibilidad_wcag22_v3.db)
Compatible con encabezados exactos del Excel ('Fecha de Captura', 'Observaciones / Redirección', etc.)
y trazabilidad multivista (SRI-V1, SRI-V2, SRI-V3 y futuras vistas/portales).
"""
import os
import re
import sqlite3
import pandas as pd

EXCEL_FILE = "Matriz_Criterios_WCAG22_Auditoria_v3.xlsx"
DB_FILE = "accesibilidad_wcag22_v3.db"
SCHEMA_FILE = "schema_sqlite_v3.sql"

INSTITUCIONES_BASE = [
    (1, "Servicio de Rentas Internas (SRI)", "Servicios Gestión de Trámites e Identidad", "https://www.sri.gob.ec", "Alta concurrencia nacional para declaraciones tributarias y trámites fiscales en línea."),
    (2, "Registro Civil, Identificación y Cedulación", "Servicios Gestión de Trámites e Identidad", "https://www.registrocivil.gob.ec", "Portal esencial de identidad ciudadana con servicios de agendamiento y certificados."),
    (3, "Instituto Ecuatoriano de Seguridad Social (IESS)", "Seguridad Social y Salud Pública", "https://www.iess.gob.ec", "Plataforma masiva de atención a afiliados, jubilados, fondos de reserva y gestiones médicas."),
    (4, "Ministerio de Salud Pública (MSP)", "Seguridad Social y Salud Pública", "https://www.salud.gob.ec", "Cartera rectora de salud con servicios de información epidemiológica y trámites sanitarios."),
    (5, "Ministerio de Educación (MINEDUC)", "Educación e Inclusión Social", "https://educacion.gob.ec", "Sistema de matriculación, asignación de instituciones y consulta de récord académico a nivel nacional."),
    (6, "Secretaría de Educación Superior, Ciencia, Tecnología e Innovación (SENESCYT)", "Educación e Inclusión Social", "https://www.educacionsuperior.gob.ec", "Gestión de títulos universitarios, registro nacional y postulación a becas públicas."),
    (7, "Ministerio de Inclusión Económica y Social (MIES)", "Educación e Inclusión Social", "https://www.inclusion.gob.ec", "Plataforma de bonos de desarrollo humano, protección social y servicios a grupos vulnerables."),
    (8, "Presidencia de la República del Ecuador", "Central y Control Ciudadano", "https://www.presidencia.gob.ec", "Máximo portal institucional del Ejecutivo, transparencia de políticas públicas y normativas."),
    (9, "Asamblea Nacional del Ecuador", "Central y Control Ciudadano", "https://www.asambleanacional.gob.ec", "Función Legislativa, repositorio masivo de leyes, proyectos y fiscalización ciudadana."),
    (10, "Consejo de Participación Ciudadana y Control Social (CPCCS)", "Central y Control Ciudadano", "https://www.cpccs.gob.ec", "Organismo de control social, rendición de cuentas y participación de veedurías ciudadanas."),
    (11, "Contraloría General del Estado", "Organismos de Control y Regulación", "https://www.contraloria.gob.ec", "Órgano técnico superior de control de los recursos públicos y declaraciones patrimoniales."),
    (12, "Gobierno Autónomo Descentralizado de la Provincia de Pichincha", "GADs Provinciales", "https://www.pichincha.gob.ec", "Representación de la gestión vial, productiva y de desarrollo territorial a nivel provincial."),
    (13, "Municipio del Distrito Metropolitano de Quito", "GADs Municipales", "https://www.quito.gob.ec", "Portal del cantón con mayor densidad poblacional y servicios de tributación urbana y catastro."),
    (14, "Municipio de Guayaquil", "GADs Municipales", "https://www.guayaquil.gob.ec", "Administración local de alta demanda transaccional, servicios municipales y trámites de ciudad."),
    (15, "Municipio de Cuenca", "GADs Municipales", "https://www.cuenca.gob.ec", "Gobierno local representativo de la región austral con servicios descentralizados en línea."),
]

SCHEMA_SQL_EMBEDDED = """
PRAGMA foreign_keys = OFF;

DROP VIEW IF EXISTS vw_metricas_por_portal;
DROP VIEW IF EXISTS vw_metricas_por_pagina;
DROP VIEW IF EXISTS vw_resumen_por_criterio;

DROP TABLE IF EXISTS hallazgos;
DROP TABLE IF EXISTS evaluaciones_criterio;
DROP TABLE IF EXISTS ejecuciones_evaluacion;
DROP TABLE IF EXISTS vistas_muestra;
DROP TABLE IF EXISTS criterios_wcag;
DROP TABLE IF EXISTS instituciones;

CREATE TABLE instituciones (
    id_portal INTEGER PRIMARY KEY,
    nombre_institucion VARCHAR(180) NOT NULL,
    categoria_operativa VARCHAR(100) NOT NULL,
    url_oficial VARCHAR(255) NOT NULL,
    motivo_seleccion TEXT
);

CREATE TABLE criterios_wcag (
    id_criterio VARCHAR(15) PRIMARY KEY,
    numero_orden INTEGER NOT NULL UNIQUE,
    nombre_criterio VARCHAR(200) NOT NULL,
    nivel_conformidad VARCHAR(5) NOT NULL CHECK (nivel_conformidad IN ('A', 'AA')),
    principio_pour VARCHAR(30) NOT NULL CHECK (principio_pour IN ('Perceptible', 'Operable', 'Comprensible', 'Robusto')),
    tipo_evaluacion VARCHAR(40) NOT NULL,
    herramientas_tecnica VARCHAR(200),
    descripcion_verificacion TEXT
);

CREATE TABLE vistas_muestra (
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

CREATE TABLE ejecuciones_evaluacion (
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

CREATE TABLE evaluaciones_criterio (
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

CREATE TABLE hallazgos (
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

CREATE INDEX idx_vistas_portal ON vistas_muestra(id_portal);
CREATE INDEX idx_ejecuciones_vista ON ejecuciones_evaluacion(id_vista);
CREATE INDEX idx_eval_ejec_criterio ON evaluaciones_criterio(id_ejecucion, id_criterio);
CREATE INDEX idx_eval_estado ON evaluaciones_criterio(estado_evaluacion);
CREATE INDEX idx_eval_estado_interfaz ON evaluaciones_criterio(estado_interfaz);
CREATE INDEX idx_hallazgos_eval ON hallazgos(id_evaluacion);
CREATE INDEX idx_hallazgos_severidad ON hallazgos(severidad);

CREATE VIEW vw_resumen_por_criterio AS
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

CREATE VIEW vw_metricas_por_pagina AS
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

CREATE VIEW vw_metricas_por_portal AS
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

PRAGMA foreign_keys = ON;
"""

EXEC_METADATA = {
    "SRI-V1": (
        "2026-11-19 09:30:00",
        "Axe DevTools, WAVE, Lighthouse, Teclado, NVDA",
        "Lighthouse 13.5.0; NVDA 2024.1",
        "Ejecución piloto de SRI-V1 (Home) en entorno de escritorio (1280x720, zoom 100%).",
    ),
    "SRI-V2": (
        "2026-12-07 09:32:00",
        "Axe DevTools, WAVE, Lighthouse, Teclado, NVDA",
        "axe-core 4.13.0; WAVE; Lighthouse (Desktop); NVDA 2024.1",
        "Ejecución piloto de SRI-V2 (Servicios y Trámites) en entorno de escritorio (1280x720, zoom 100%).",
    ),
    "SRI-V3": (
        "2026-12-14 12:55:44",
        "Axe DevTools, WAVE, Lighthouse, Teclado, NVDA",
        "axe-core 4.13.0; WAVE; Lighthouse 13.5.0 (Desktop); NVDA 2024.1",
        "Ejecución piloto de SRI-V3 (Transparencia) en entorno de escritorio (incluye zoom 200% y reflujo 320x582 px CSS).",
    ),
}

TITULOS_PROBLEMA = {
    "PIL-001": "Contraste insuficiente en controles de navegación y elementos de interfaz (1.4.3)",
    "PIL-002": "Orden de tabulación afectado por tabindex > 0 y banner de cookies al final (2.4.3)",
    "PIL-003": "Banner fijo de cookies oculta enlace enfocado hacia la Presidencia (2.4.11)",
    "PIL-004": "Indicador de foco poco perceptible sin contorno visible en Catálogo/Servicios (2.4.7)",
    "PIL-005": "Botón '+' de accesibilidad anunciado sin nombre descriptivo en NVDA (4.1.2)",
    "PIL-006": "Gráficos de Gaceta Tributaria leídos como 'Ver 47 gráfico' en NVDA (1.1.1)",
    "PIL-007": "Contraste insuficiente en migas de pan y textos ocultos sr-only de cabecera (1.4.3)",
    "PIL-008": "Orden de tabulación afectado por atributos tabindex positivos en cabecera (2.4.3)",
    "PIL-009": "Ausencia de indicador visual de foco en banners enlace inferiores de trámites (2.4.7)",
    "PIL-010": "Controles con glifos Unicode sin aria-hidden y botón de menú sin nombre ni estado en NVDA (4.1.2)",
    "PIL-011": "Contraste insuficiente en encabezados de acordeón de transparencia (1.4.3)",
    "PIL-012": "Imágenes funcionales sin atributo alt descriptivo en guías y enlaces (1.1.1)",
    "PIL-013": "Orden de tabulación alterado por 110 elementos con tabindex > 0 (2.4.3)",
    "PIL-014": "Glifos Unicode sin aria-hidden, botones sin nombre y menú/acordeones sin estado (4.1.2)",
}

ELEMENTOS_AFECTADOS = {
    "PIL-001": "#opcion-6-tab a #opcion-9-tab / textos con contraste < 4.5:1",
    "PIL-002": "#opcion-6-tab a #opcion-9-tab (tabindex 12-18) y banner inferior de cookies",
    "PIL-003": "Banner fijo inferior de cookies y enlace a la Presidencia en pie de página",
    "PIL-004": "Bloque Catálogo / pestañas y enlaces de Servicios",
    "PIL-005": "Botón '+' en barra lateral de accesibilidad",
    "PIL-006": "Íconos/gráficos asociados a ítems de Gaceta Tributaria",
    "PIL-007": "ul.breadcrumbs > li > span > a ('Servicios y Trámites') y 4 elementos .sr-only en cabecera",
    "PIL-008": "Enlaces sociales superiores con atributo tabindex='5' (ej. canal de YouTube)",
    "PIL-009": "Banners enlace 'Ingreso de trámites virtuales' e 'Información de trámites electrónicos' (destino gob.ec)",
    "PIL-010": "Barra lateral de accesibilidad, íconos de cabecera y enlace del menú principal (#mainmenu)",
    "PIL-011": "#ui-accordion-1-header-0 > strong, #ui-accordion-151-header-0 y 18 instancias de contraste < 4.5:1",
    "PIL-012": "3 imágenes funcionales sin alt (ej. a[title='Descargar Guía - Ciudadanía'] > img)",
    "PIL-013": "110 elementos interactivos con atributos tabindex positivos (tabindex > 0)",
    "PIL-014": "Barra lateral de accesibilidad ('botón +'), glifos Unicode en cabecera, botón de menú principal y acordeones con roles de pestaña",
}

OCURRENCIAS_CONOCIDAS = {
    "PIL-001": 1,
    "PIL-002": 1,
    "PIL-003": 1,
    "PIL-004": 1,
    "PIL-005": 1,
    "PIL-006": 1,
    "PIL-007": 5,
    "PIL-008": 1,
    "PIL-009": 1,
    "PIL-010": 1,
    "PIL-011": 18,
    "PIL-012": 3,
    "PIL-013": 110,
    "PIL-014": 22,
}


def _get_col(row, candidates, default=None):
    """Obtiene el valor de la primera columna coincidente (tolerante a variaciones de encabezado)."""
    for col in candidates:
        if col in row.index:
            return row[col]
    return default


def _norm_dt(val):
    if val is None or pd.isna(val) or str(val).strip() == "":
        return None
    s = str(val).strip()
    if len(s) == 10:
        return s + " 00:00:00"
    if len(s) == 16:
        return s + ":00"
    return s


def _parse_http(val):
    if val is None or pd.isna(val):
        return None
    txt = str(val).strip()
    for token in txt.replace("/", " ").split():
        if token.isdigit() and 100 <= int(token) <= 599:
            return int(token)
    return None


def _extract_vista_code(pagina_estado: str, default: str = "SRI-V1") -> str:
    if not pagina_estado:
        return default
    m = re.search(r"\(([A-Z0-9]+-V\d+)\)", str(pagina_estado), flags=re.IGNORECASE)
    if m:
        return m.group(1).upper()
    m2 = re.search(r"\b([A-Z0-9]+-V\d+)\b", str(pagina_estado), flags=re.IGNORECASE)
    if m2:
        return m2.group(1).upper()
    return default


def _extract_ocurrencias(cod_h: str, pasos: str, evidencia: str) -> int:
    if cod_h in OCURRENCIAS_CONOCIDAS:
        return OCURRENCIAS_CONOCIDAS[cod_h]
    combined = f"{pasos or ''} {evidencia or ''}"
    for pat in [
        r"\b(\d+)\s+(?:ocurrencias|incidencias|instancias|imágenes funcionales)\b",
        r"WAVE\s*\(\s*(\d+)\s+Errors",
        r"Consolidar las\s+(\d+)\s+incidencias",
    ]:
        m = re.search(pat, combined, flags=re.IGNORECASE)
        if m:
            val = int(m.group(1))
            if val >= 1:
                return val
    return 1


def _infer_view_state(vista_code: str, crit_code: str, consolidated_state: str, just_text: str, hall_fails: set) -> str:
    if (vista_code, crit_code) in hall_fails:
        return "No cumple"
    if consolidated_state == "No aplica":
        return "No aplica"
    if consolidated_state == "Pendiente":
        return "Pendiente"

    # Criterios consolidados transversalmente a partir de SRI-V2/SRI-V3 que permanecieron Pendiente en SRI-V1
    if vista_code == "SRI-V1" and crit_code in {"1.4.13", "2.4.5", "3.2.3", "3.2.4", "3.2.6"}:
        return "Pendiente"

    txt = just_text or ""
    if re.search(rf"Hallazgo\s+[A-Z0-9-]+\s*\({re.escape(vista_code)}[:\)]", txt, flags=re.IGNORECASE):
        return "No cumple"
    if re.search(rf",\s*[A-Z0-9-]+\s*\({re.escape(vista_code)}[:\)]", txt, flags=re.IGNORECASE):
        return "No cumple"
    if re.search(rf"pendiente[^.;(\n]*\b{re.escape(vista_code)}\b", txt, flags=re.IGNORECASE):
        return "Pendiente"
    if re.search(rf"\b{re.escape(vista_code)}\b", txt):
        return "Cumple"
    return "Pendiente"


def cargar_datos_v3(excel_path: str = EXCEL_FILE, db_path: str = DB_FILE):
    if not os.path.exists(excel_path):
        for candidate in [
            "Matriz_Criterios_WCAG22_Auditoria_v3.xlsx",
            "Matriz_Criterios_WCAG22_Auditoria_v3_SRI-V3_actualizada-v5.xlsx",
            "Matriz_Criterios_WCAG22_Auditoria_Actualizada.xlsx",
        ]:
            if os.path.exists(candidate):
                excel_path = candidate
                break

    conn = sqlite3.connect(db_path)
    cur = conn.cursor()

    if os.path.exists(SCHEMA_FILE):
        with open(SCHEMA_FILE, "r", encoding="utf-8") as f:
            schema_sql = f.read()
        cur.executescript("""
            PRAGMA foreign_keys = OFF;
            DROP VIEW IF EXISTS vw_metricas_por_portal;
            DROP VIEW IF EXISTS vw_metricas_por_pagina;
            DROP VIEW IF EXISTS vw_resumen_por_criterio;
            DROP TABLE IF EXISTS hallazgos;
            DROP TABLE IF EXISTS evaluaciones_criterio;
            DROP TABLE IF EXISTS ejecuciones_evaluacion;
            DROP TABLE IF EXISTS vistas_muestra;
            DROP TABLE IF EXISTS criterios_wcag;
            DROP TABLE IF EXISTS instituciones;
        """)
        cur.executescript(schema_sql)
    else:
        cur.executescript(SCHEMA_SQL_EMBEDDED)

    cur.executemany("INSERT INTO instituciones VALUES (?, ?, ?, ?, ?);", INSTITUCIONES_BASE)

    # 1. Cargar Trazabilidad de Muestra
    df_traz = pd.read_excel(excel_path, sheet_name="Trazabilidad de Muestra", header=3)
    df_traz = df_traz[df_traz["ID Vista"].notna()].copy()
    vista_map = {}
    vista_meta = {}
    for _, r in df_traz.iterrows():
        cod_v = str(r["ID Vista"]).strip()
        estado_aud = str(r["Estado de Auditoría"]).strip()
        raw_fecha = _get_col(r, ["Fecha de Captura", "Fecha y Hora Captura"])
        fecha_cap = _norm_dt(raw_fecha)
        raw_obs = _get_col(r, ["Observaciones / Redirección", "Observaciones"])
        obs_v = None if raw_obs is None or pd.isna(raw_obs) else str(raw_obs).strip()
        raw_url = _get_col(r, ["URL Concreta Auditada", "URL Concreta"])
        url_v = None if raw_url is None or pd.isna(raw_url) else str(raw_url).strip()
        raw_http = _get_col(r, ["Estado HTTPS / HTTP", "Estado HTTP"])

        cur.execute(
            """INSERT INTO vistas_muestra
               (codigo_vista, id_portal, tipo_vista_wcag_em, url_concreta, estado_http, fecha_hora_captura, estado_auditoria, observaciones)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?);""",
            (
                cod_v,
                int(r["N° Portal"]),
                str(r["Tipo de Vista (WCAG-EM)"]).strip(),
                url_v,
                _parse_http(raw_http),
                fecha_cap,
                estado_aud,
                obs_v,
            )
        )
        vista_map[cod_v] = cur.lastrowid
        vista_meta[cod_v] = {
            "estado_auditoria": estado_aud,
            "fecha_captura": fecha_cap,
            "observaciones": obs_v,
        }

    # 2. Cargar 55 Criterios WCAG 2.2 (filtrando filas de resumen inferiores)
    df_crit = pd.read_excel(excel_path, sheet_name="55 Criterios WCAG 2.2 (A-AA)", header=3)
    df_crit = df_crit[
        pd.to_numeric(df_crit["N°"], errors="coerce").notna() & df_crit["Criterio"].notna()
    ].copy()

    for _, r in df_crit.iterrows():
        cur.execute(
            "INSERT INTO criterios_wcag VALUES (?, ?, ?, ?, ?, ?, ?, ?);",
            (
                str(r["Criterio"]).strip(),
                int(float(r["N°"])),
                str(r["Nombre del Criterio de Éxito"]).strip(),
                str(r["Nivel"]).strip(),
                str(r["Principio WCAG"]).strip(),
                str(r["Tipo de Evaluación"]).strip(),
                str(r["Herramientas / Técnica"]).strip(),
                str(r["Qué verificar en el portal"]).strip(),
            )
        )

    # 3. Leer Hallazgos para detectar vistas con incidencias y pares (vista, criterio) incumplidos
    df_hall = pd.read_excel(excel_path, sheet_name="Registro de Hallazgos", header=2)
    df_hall = df_hall[df_hall["ID"].notna()].copy()
    df_hall = df_hall[~df_hall["ID"].astype(str).str.startswith("REV-")].copy()

    hall_fails = set()
    vistas_con_hallazgos = []
    for _, r in df_hall.iterrows():
        cod_v = _extract_vista_code(str(r["Página y Estado de la Interfaz"]))
        cod_c = str(r["Identificador de Regla (Criterio)"]).strip().split(" ")[0]
        hall_fails.add((cod_v, cod_c))
        if cod_v not in vistas_con_hallazgos:
            vistas_con_hallazgos.append(cod_v)

    vistas_auditadas = []
    for cod_v, meta in vista_meta.items():
        if meta["estado_auditoria"].lower().startswith("auditada") or cod_v in vistas_con_hallazgos:
            vistas_auditadas.append(cod_v)
    if not vistas_auditadas and "SRI-V1" in vista_map:
        vistas_auditadas = ["SRI-V1"]

    # 4. Crear ejecuciones y evaluaciones por cada vista auditada
    eval_id_by_vista_criterio = {}
    ejec_id_by_vista = {}

    for cod_v in vistas_auditadas:
        if cod_v not in vista_map:
            continue
        id_vista = vista_map[cod_v]
        if cod_v in EXEC_METADATA:
            fecha_ej, herr_ej, vers_ej, obs_ej = EXEC_METADATA[cod_v]
        else:
            fecha_ej = vista_meta[cod_v]["fecha_captura"] or "2026-12-14 12:00:00"
            herr_ej = "Axe DevTools, WAVE, Lighthouse, Teclado, NVDA"
            vers_ej = "axe-core 4.13.0; WAVE; Lighthouse 13.5.0; NVDA 2024.1"
            obs_ej = f"Ejecución de auditoría de {cod_v} en entorno de escritorio."

        cur.execute(
            """INSERT INTO ejecuciones_evaluacion
               (id_vista, fecha_ejecucion, sistema_operativo, navegador, resolucion_pantalla, viewport_css, zoom_porcentaje, herramientas_empleadas, versiones_herramientas, observaciones)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?);""",
            (
                id_vista,
                fecha_ej,
                "Windows 11 (23H2)",
                "Google Chrome",
                "1920x1080",
                "1280x720",
                100,
                herr_ej,
                vers_ej,
                obs_ej,
            )
        )
        id_ejec = cur.lastrowid
        ejec_id_by_vista[cod_v] = id_ejec

        for _, r in df_crit.iterrows():
            cod_c = str(r["Criterio"]).strip()
            estado_cons = str(r["Estado de Evaluación"]).strip()
            raw_just = _get_col(r, ["Justificación / Evidencia / Motivo del Estado", "Justificación"])
            just_val = None if raw_just is None or pd.isna(raw_just) or str(raw_just).strip() == "" else str(raw_just).strip()

            estado_vista = _infer_view_state(cod_v, cod_c, estado_cons, just_val, hall_fails)
            cur.execute(
                """INSERT INTO evaluaciones_criterio
                   (id_ejecucion, id_criterio, estado_evaluacion, estado_interfaz, fecha_evaluacion, observaciones)
                   VALUES (?, ?, ?, ?, ?, ?);""",
                (
                    id_ejec,
                    cod_c,
                    estado_vista,
                    "Carga inicial estática",
                    fecha_ej,
                    just_val,
                )
            )
            eval_id_by_vista_criterio[(cod_v, cod_c)] = cur.lastrowid

    # 5. Insertar Hallazgos vinculados a su (vista, criterio) exacto
    for _, r in df_hall.iterrows():
        cod_h = str(r["ID"]).strip()
        pag_estado = str(r["Página y Estado de la Interfaz"]).strip()
        cod_v = _extract_vista_code(pag_estado)
        cod_c = str(r["Identificador de Regla (Criterio)"]).strip().split(" ")[0]

        if (cod_v, cod_c) not in eval_id_by_vista_criterio and cod_v in ejec_id_by_vista:
            fecha_fallback = _norm_dt(r["Fecha y Hora"]) or "2026-12-14 12:00:00"
            cur.execute(
                """INSERT INTO evaluaciones_criterio
                   (id_ejecucion, id_criterio, estado_evaluacion, estado_interfaz, fecha_evaluacion, observaciones)
                   VALUES (?, ?, ?, ?, ?, ?);""",
                (
                    ejec_id_by_vista[cod_v],
                    cod_c,
                    "No cumple",
                    "Carga inicial estática",
                    fecha_fallback,
                    f"Incumplimiento registrado mediante hallazgo {cod_h}.",
                )
            )
            eval_id_by_vista_criterio[(cod_v, cod_c)] = cur.lastrowid

        id_eval = eval_id_by_vista_criterio[(cod_v, cod_c)]
        pasos_txt = str(r["Pasos Reproducibles"]).strip()
        raw_ev = _get_col(r, ["Evidencia y Vínculo", "Evidencia"])
        evid_txt = None if raw_ev is None or pd.isna(raw_ev) else str(raw_ev).strip()
        raw_rec = _get_col(r, ["Recomendación Técnica", "Recomendación"])
        rec_txt = None if raw_rec is None or pd.isna(raw_rec) else str(raw_rec).strip()
        ocurr = _extract_ocurrencias(cod_h, pasos_txt, evid_txt)

        cur.execute(
            """INSERT INTO hallazgos
               (codigo_hallazgo, id_evaluacion, fecha_hora, titulo_problema, elemento_afectado, metodo_prueba, herramienta, ocurrencias, pasos_reproducibles, evidencia_vinculo, severidad, recomendacion_tecnica)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);""",
            (
                cod_h,
                id_eval,
                _norm_dt(r["Fecha y Hora"]),
                TITULOS_PROBLEMA.get(cod_h, f"Incumplimiento del criterio {cod_c} en {cod_v}"),
                ELEMENTOS_AFECTADOS.get(cod_h, f"Componente de interfaz en {cod_v}"),
                str(r["Método de Prueba"]).strip(),
                str(r["Herramienta"]).strip(),
                ocurr,
                pasos_txt,
                evid_txt,
                str(r["Severidad"]).strip(),
                rec_txt,
            )
        )

    conn.commit()
    conn.close()
    print(f"Base de datos '{db_path}' generada y poblada correctamente desde '{excel_path}'.")


if __name__ == "__main__":
    cargar_datos_v3()
