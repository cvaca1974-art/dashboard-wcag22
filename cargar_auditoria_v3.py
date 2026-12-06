"""
ETL v3: Carga Matriz Excel WCAG 2.2 (v3) hacia SQLite (accesibilidad_wcag22_v3.db)
Trazabilidad: Institución -> Página -> Ejecución -> Evaluación -> Hallazgos
"""
import os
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

def _norm_dt(val):
    if pd.isna(val) or str(val).strip() == "":
        return None
    s = str(val).strip()
    if len(s) == 16:
        return s + ":00"
    return s

def _parse_http(val):
    if pd.isna(val):
        return None
    txt = str(val).strip()
    for token in txt.replace("/", " ").split():
        if token.isdigit() and 100 <= int(token) <= 599:
            return int(token)
    return None

def cargar_datos_v3(excel_path: str = EXCEL_FILE):
    if not os.path.exists(excel_path) and os.path.exists("Matriz_Criterios_WCAG22_Auditoria_Actualizada.xlsx"):
        excel_path = "Matriz_Criterios_WCAG22_Auditoria_Actualizada.xlsx"

    conn = sqlite3.connect(DB_FILE)
    cur = conn.cursor()
    with open(SCHEMA_FILE, "r", encoding="utf-8") as f:
        cur.executescript(f.read())

    cur.execute("DELETE FROM hallazgos;")
    cur.execute("DELETE FROM evaluaciones_criterio;")
    cur.execute("DELETE FROM ejecuciones_evaluacion;")
    cur.execute("DELETE FROM vistas_muestra;")
    cur.execute("DELETE FROM criterios_wcag;")
    cur.execute("DELETE FROM instituciones;")

    cur.executemany("INSERT INTO instituciones VALUES (?, ?, ?, ?, ?);", INSTITUCIONES_BASE)

    df_traz = pd.read_excel(excel_path, sheet_name="Trazabilidad de Muestra", header=3)
    df_traz = df_traz[df_traz["ID Vista"].notna()].copy()
    vista_map = {}
    for _, r in df_traz.iterrows():
        cod_v = str(r["ID Vista"]).strip()
        cur.execute(
            """INSERT INTO vistas_muestra
               (codigo_vista, id_portal, tipo_vista_wcag_em, url_concreta, estado_http, fecha_hora_captura, estado_auditoria, observaciones)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?);""",
            (
                cod_v,
                int(r["N° Portal"]),
                str(r["Tipo de Vista (WCAG-EM)"]).strip(),
                None if pd.isna(r["URL Concreta Auditada"]) else str(r["URL Concreta Auditada"]).strip(),
                _parse_http(r["Estado HTTPS / HTTP"]),
                _norm_dt(r["Fecha y Hora Captura"]),
                str(r["Estado de Auditoría"]).strip(),
                None if pd.isna(r["Observaciones / Redirección"]) else str(r["Observaciones / Redirección"]).strip(),
            )
        )
        vista_map[cod_v] = cur.lastrowid

    df_crit = pd.read_excel(excel_path, sheet_name="55 Criterios WCAG 2.2 (A-AA)", header=3)
    df_crit = df_crit[df_crit["N°"].notna()].copy()
    for _, r in df_crit.iterrows():
        cur.execute(
            "INSERT INTO criterios_wcag VALUES (?, ?, ?, ?, ?, ?, ?, ?);",
            (
                str(r["Criterio"]).strip(),
                int(r["N°"]),
                str(r["Nombre del Criterio de Éxito"]).strip(),
                str(r["Nivel"]).strip(),
                str(r["Principio WCAG"]).strip(),
                str(r["Tipo de Evaluación"]).strip(),
                str(r["Herramientas / Técnica"]).strip(),
                str(r["Qué verificar en el portal"]).strip(),
            )
        )

    id_vista_sri_v1 = vista_map["SRI-V1"]
    cur.execute(
        """INSERT INTO ejecuciones_evaluacion
           (id_vista, fecha_ejecucion, sistema_operativo, navegador, resolucion_pantalla, viewport_css, zoom_porcentaje, herramientas_empleadas, versiones_herramientas, observaciones)
           VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?);""",
        (
            id_vista_sri_v1,
            "2026-11-19 09:30:00",
            "Windows 11 (23H2)",
            "Google Chrome",
            "1920x1080",
            "1280x720",
            100,
            "Axe DevTools, WAVE, Lighthouse, Teclado, NVDA",
            "Lighthouse 13.5.0; NVDA 2024.1",
            "Ejecución piloto de SRI-V1 en entorno de escritorio."
        )
    )
    id_ejec_piloto = cur.lastrowid

    col_just = "Justificación / Evidencia / Motivo del Estado"
    has_just = col_just in df_crit.columns
    eval_id_by_criterio = {}
    for _, r in df_crit.iterrows():
        cod_c = str(r["Criterio"]).strip()
        estado = str(r["Estado de Evaluación"]).strip()
        obs_val = None
        if has_just and not pd.isna(r[col_just]) and str(r[col_just]).strip() != "":
            obs_val = str(r[col_just]).strip()

        cur.execute(
            """INSERT INTO evaluaciones_criterio
               (id_ejecucion, id_criterio, estado_evaluacion, estado_interfaz, fecha_evaluacion, observaciones)
               VALUES (?, ?, ?, ?, ?, ?);""",
            (
                id_ejec_piloto,
                cod_c,
                estado,
                "Carga inicial estática",
                "2026-11-24 00:12:00",
                obs_val
            )
        )
        eval_id_by_criterio[cod_c] = cur.lastrowid

    df_hall = pd.read_excel(excel_path, sheet_name="Registro de Hallazgos", header=2)
    df_hall = df_hall[df_hall["ID"].notna()].copy()
    df_hall = df_hall[~df_hall["ID"].astype(str).str.startswith("REV-")].copy()

    titulos_problema = {
        "PIL-001": "Contraste insuficiente en controles de navegación y elementos de interfaz (1.4.3)",
        "PIL-002": "Orden de tabulación afectado por tabindex > 0 y banner de cookies al final (2.4.3)",
        "PIL-003": "Banner fijo de cookies oculta enlace enfocado hacia la Presidencia (2.4.11)",
        "PIL-004": "Indicador de foco poco perceptible sin contorno visible en Catálogo/Servicios (2.4.7)",
        "PIL-005": "Botón '+' de accesibilidad anunciado sin nombre descriptivo en NVDA (4.1.2)",
        "PIL-006": "Gráficos de Gaceta Tributaria leídos como 'Ver 47 gráfico' en NVDA (1.1.1)",
    }
    elementos_afectados = {
        "PIL-001": "#opcion-6-tab a #opcion-9-tab / textos con contraste < 4.5:1",
        "PIL-002": "#opcion-6-tab a #opcion-9-tab (tabindex 12-18) y banner inferior de cookies",
        "PIL-003": "Banner fijo inferior de cookies y enlace a la Presidencia en pie de página",
        "PIL-004": "Bloque Catálogo / pestañas y enlaces de Servicios",
        "PIL-005": "Botón '+' en barra lateral de accesibilidad",
        "PIL-006": "Íconos/gráficos asociados a ítems de Gaceta Tributaria",
    }

    for _, r in df_hall.iterrows():
        cod_h = str(r["ID"]).strip()
        cod_c = str(r["Identificador de Regla (Criterio)"]).strip().split(" ")[0]
        id_eval = eval_id_by_criterio[cod_c]
        cur.execute(
            """INSERT INTO hallazgos
               (codigo_hallazgo, id_evaluacion, fecha_hora, titulo_problema, elemento_afectado, metodo_prueba, herramienta, ocurrencias, pasos_reproducibles, evidencia_vinculo, severidad, recomendacion_tecnica)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);""",
            (
                cod_h,
                id_eval,
                _norm_dt(r["Fecha y Hora"]),
                titulos_problema.get(cod_h, f"Incumplimiento del criterio {cod_c}"),
                elementos_afectados.get(cod_h, "Componente de interfaz en SRI-V1"),
                str(r["Método de Prueba"]).strip(),
                str(r["Herramienta"]).strip(),
                1,
                str(r["Pasos Reproducibles"]).strip(),
                None if pd.isna(r["Evidencia y Vínculo"]) else str(r["Evidencia y Vínculo"]).strip(),
                str(r["Severidad"]).strip(),
                None if pd.isna(r["Recomendación Técnica"]) else str(r["Recomendación Técnica"]).strip(),
            )
        )

    conn.commit()
    conn.close()
    print(f"Base de datos '{DB_FILE}' generada y poblada correctamente.")

if __name__ == "__main__":
    cargar_datos_v3()
