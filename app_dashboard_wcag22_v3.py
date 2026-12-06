"""
Dashboard Interactivo de Accesibilidad Web WCAG 2.2 (Niveles A y AA) - V3
Proyecto de Titulación (2026)
Conecta con SQLite V3 (accesibilidad_wcag22_v3.db) y sincroniza desde Excel V3.
Trazabilidad: Institución -> Página -> Ejecución -> Evaluación -> Hallazgos
"""

import os
import sqlite3
import pandas as pd
import streamlit as st

st.set_page_config(
    page_title="Dashboard WCAG 2.2 — Portales Públicos Ecuador",
    page_icon="♿",
    layout="wide",
)

DB_FILE = "accesibilidad_wcag22_v3.db"
EXCEL_FILE = "Matriz_Criterios_WCAG22_Auditoria_v3.xlsx"


@st.cache_data(ttl=10)
def cargar_tablas(db_path: str):
    if not os.path.exists(db_path):
        return None
    conn = sqlite3.connect(db_path)
    try:
        inst = pd.read_sql_query("SELECT * FROM instituciones ORDER BY id_portal", conn)
        vistas = pd.read_sql_query("SELECT * FROM vistas_muestra ORDER BY id_portal, id_vista", conn)
        crit = pd.read_sql_query("SELECT * FROM criterios_wcag ORDER BY numero_orden", conn)
        ejec = pd.read_sql_query("SELECT * FROM ejecuciones_evaluacion ORDER BY fecha_ejecucion DESC", conn)
        ev = pd.read_sql_query("SELECT * FROM evaluaciones_criterio ORDER BY id_evaluacion", conn)
        hall = pd.read_sql_query("SELECT * FROM hallazgos ORDER BY fecha_hora DESC", conn)
        res_crit = pd.read_sql_query("SELECT * FROM vw_resumen_por_criterio ORDER BY numero_orden", conn)
        met_pag = pd.read_sql_query("SELECT * FROM vw_metricas_por_pagina ORDER BY id_portal, id_vista", conn)
        met_portal = pd.read_sql_query("SELECT * FROM vw_metricas_por_portal ORDER BY id_portal", conn)
    finally:
        conn.close()

    return {
        "instituciones": inst,
        "vistas": vistas,
        "criterios": crit,
        "ejecuciones": ejec,
        "evaluaciones": ev,
        "hallazgos": hall,
        "resumen_criterio": res_crit,
        "metricas_pagina": met_pag,
        "metricas_portal": met_portal,
    }


def main():
    st.title("Evaluación de Accesibilidad Web — WCAG 2.2 (Niveles A y AA)")
    st.caption(
        "Repositorio estructurado V3 y tablero analítico con trazabilidad: "
        "Institución → Página → Ejecución → Evaluación → Hallazgos"
    )

    if not os.path.exists(DB_FILE):
        st.warning(
            f"No se encontró '{DB_FILE}' en la carpeta del proyecto. "
            "Haz clic en el botón de abajo o ejecuta 'python cargar_auditoria_v3.py'."
        )
        if os.path.exists("cargar_auditoria_v3.py") and st.button("Generar base de datos V3 ahora"):
            import cargar_auditoria_v3
            cargar_auditoria_v3.cargar_datos_v3()
            st.cache_data.clear()
            st.rerun()
        return

    data = cargar_tablas(DB_FILE)
    inst = data["instituciones"]
    vistas = data["vistas"]
    crit = data["criterios"]
    ejec = data["ejecuciones"]
    ev = data["evaluaciones"]
    hall = data["hallazgos"]
    met_pag = data["metricas_pagina"]
    met_portal = data["metricas_portal"]

    # --- Barra lateral de filtros ---
    st.sidebar.header("Filtros de análisis")

    categorias = ["Todas"] + sorted(inst["categoria_operativa"].dropna().unique().tolist())
    cat_sel = st.sidebar.selectbox("Categoría operativa", categorias)

    inst_filtradas = inst if cat_sel == "Todas" else inst[inst["categoria_operativa"] == cat_sel]
    opciones_portal = ["Todos"] + [
        f"{r.id_portal} - {r.nombre_institucion}" for _, r in inst_filtradas.iterrows()
    ]
    portal_sel = st.sidebar.selectbox("Institución / Portal", opciones_portal)

    portales_activos = (
        inst_filtradas["id_portal"].tolist()
        if portal_sel == "Todos"
        else [int(portal_sel.split(" - ")[0])]
    )

    vistas_port = vistas[vistas["id_portal"].isin(portales_activos)]
    opciones_vista = ["Todas"] + (
        [f"{r.codigo_vista} ({r.tipo_vista_wcag_em})" for _, r in vistas_port.iterrows()]
        if not vistas_port.empty
        else []
    )
    vista_sel = st.sidebar.selectbox("Página / Vista (WCAG-EM)", opciones_vista)

    niveles = ["Todos", "A", "AA"]
    nivel_sel = st.sidebar.selectbox("Nivel WCAG", niveles)

    principios = ["Todos", "Perceptible", "Operable", "Comprensible", "Robusto"]
    principio_sel = st.sidebar.selectbox("Principio POUR", principios)

    severidades = ["Todas", "Crítica", "Alta", "Media", "Baja"]
    sev_sel = st.sidebar.selectbox("Severidad del hallazgo", severidades)

    if st.sidebar.button("Actualizar datos desde SQLite"):
        st.cache_data.clear()
        st.rerun()

    if os.path.exists("cargar_auditoria_v3.py") and os.path.exists(EXCEL_FILE):
        if st.sidebar.button("Sincronizar Excel V3 → SQLite V3"):
            import cargar_auditoria_v3
            cargar_auditoria_v3.cargar_datos_v3(EXCEL_FILE)
            st.cache_data.clear()
            st.rerun()

    # --- Joins respetando Modelo V3: Evaluación -> Ejecución -> Vista -> Institución ---
    ev_join = (
        ev.merge(ejec[["id_ejecucion", "id_vista", "fecha_ejecucion", "navegador", "viewport_css"]], on="id_ejecucion", how="left")
        .merge(vistas, on="id_vista", how="left", suffixes=("", "_vista"))
        .merge(inst, on="id_portal", how="left", suffixes=("", "_inst"))
        .merge(crit, on="id_criterio", how="left", suffixes=("", "_crit"))
    )
    ev_join = ev_join[ev_join["id_portal"].isin(portales_activos)]

    cod_v_filtro = None
    if vista_sel != "Todas" and "codigo_vista" in ev_join.columns:
        cod_v_filtro = vista_sel.split(" (")[0]
        ev_join = ev_join[ev_join["codigo_vista"] == cod_v_filtro]
    if nivel_sel != "Todos":
        ev_join = ev_join[ev_join["nivel_conformidad"] == nivel_sel]
    if principio_sel != "Todos":
        ev_join = ev_join[ev_join["principio_pour"] == principio_sel]

    hall_join = hall.merge(
        ev_join[["id_evaluacion", "id_portal", "nombre_institucion", "categoria_operativa",
                 "codigo_vista", "url_concreta", "id_criterio", "nombre_criterio",
                 "nivel_conformidad", "principio_pour", "estado_evaluacion", "estado_interfaz"]],
        on="id_evaluacion",
        how="inner",
    )
    if sev_sel != "Todas":
        hall_join = hall_join[hall_join["severidad"] == sev_sel]

    # --- KPIs diferenciados (cumplimiento, cobertura, hallazgos y ocurrencias) ---
    st.subheader("Indicadores clave del alcance seleccionado")

    total_evals = len(ev_join)
    n_cumple = int((ev_join["estado_evaluacion"] == "Cumple").sum()) if total_evals else 0
    n_nocumple = int((ev_join["estado_evaluacion"] == "No cumple").sum()) if total_evals else 0
    n_noaplica = int((ev_join["estado_evaluacion"] == "No aplica").sum()) if total_evals else 0
    n_pend = int((ev_join["estado_evaluacion"] == "Pendiente").sum()) if total_evals else 0

    denominador_pcd = n_cumple + n_nocumple
    pcd_calc = round((n_cumple / denominador_pcd) * 100, 2) if denominador_pcd > 0 else 0.0
    cobertura_calc = round(((n_cumple + n_nocumple + n_noaplica) / total_evals) * 100, 2) if total_evals > 0 else 0.0

    total_hallazgos = int(hall_join["id_hallazgo"].nunique()) if not hall_join.empty else 0
    total_ocurrencias = int(hall_join.drop_duplicates("id_hallazgo")["ocurrencias"].sum()) if not hall_join.empty else 0

    c1, c2, c3, c4, c5, c6 = st.columns(6)
    c1.metric("PCD descriptivo (%)", f"{pcd_calc:.2f}%")
    c2.metric("Cobertura eval. (%)", f"{cobertura_calc:.2f}%")
    c3.metric("Eval. Cumple", n_cumple)
    c4.metric("Eval. No cumple", n_nocumple)
    c5.metric("Pendientes / N.A.", f"{n_pend} / {n_noaplica}")
    c6.metric("Hallazgos (Ocurrencias)", f"{total_hallazgos} ({total_ocurrencias})")

    st.divider()

    # --- Gráficos comparativos y de distribución ---
    col_izq, col_der = st.columns(2)

    with col_izq:
        st.markdown("### Evaluaciones por Principio POUR y Estado")
        if not ev_join.empty:
            tabla_pour = (
                ev_join.groupby(["principio_pour", "estado_evaluacion"])["id_evaluacion"]
                .nunique()
                .unstack(fill_value=0)
            )
            st.bar_chart(tabla_pour)
        else:
            st.info("Sin evaluaciones para los filtros seleccionados.")

    with col_der:
        st.markdown("### Hallazgos únicos por Severidad")
        if not hall_join.empty:
            tabla_sev = hall_join.drop_duplicates("id_hallazgo").groupby("severidad")["id_hallazgo"].count()
            st.bar_chart(tabla_sev)
        else:
            st.info("Sin hallazgos registrados para los filtros seleccionados.")

    st.divider()

    # --- Comparativa por Portal y por Página ---
    col_m1, col_m2 = st.tabs(["Comparativa por Institución", "Comparativa por Página (Vista)"])
    with col_m1:
        met_filt = met_portal[met_portal["id_portal"].isin(portales_activos)]
        st.dataframe(met_filt, use_container_width=True, hide_index=True)
    with col_m2:
        pag_filt = met_pag[met_pag["id_portal"].isin(portales_activos)]
        if cod_v_filtro:
            pag_filt = pag_filt[pag_filt["codigo_vista"] == cod_v_filtro]
        st.dataframe(pag_filt, use_container_width=True, hide_index=True)

    # --- Pestañas de trazabilidad: Hallazgos, Evaluaciones y Ejecuciones ---
    tab1, tab2, tab3 = st.tabs(["Hallazgos detallados", "Evaluaciones (Página × Criterio)", "Contexto de ejecuciones"])

    with tab1:
        st.markdown("### Registro de incidencias y recomendaciones técnicas")
        if not hall_join.empty:
            hall_unique = hall_join.drop_duplicates("id_hallazgo")
            cols_hall = [
                "codigo_hallazgo", "nombre_institucion", "codigo_vista", "id_criterio",
                "nombre_criterio", "principio_pour", "severidad", "titulo_problema",
                "elemento_afectado", "metodo_prueba", "herramienta", "ocurrencias",
                "recomendacion_tecnica"
            ]
            cols_existentes = [c for c in cols_hall if c in hall_unique.columns]
            st.dataframe(hall_unique[cols_existentes], use_container_width=True, hide_index=True)

            csv_hall = hall_unique.to_csv(index=False).encode("utf-8-sig")
            st.download_button(
                "Descargar hallazgos filtrados (CSV)",
                data=csv_hall,
                file_name="hallazgos_wcag22_filtrados.csv",
                mime="text/csv",
            )
        else:
            st.info("No hay hallazgos que coincidan con los filtros actuales.")

    with tab2:
        st.markdown("### Matriz de evaluaciones por página, criterio y estado de interfaz")
        if not ev_join.empty:
            cols_ev = [
                "id_evaluacion", "nombre_institucion", "codigo_vista", "id_criterio",
                "nombre_criterio", "nivel_conformidad", "principio_pour",
                "estado_evaluacion", "estado_interfaz", "observaciones", "fecha_evaluacion"
            ]
            cols_ev_ok = [c for c in cols_ev if c in ev_join.columns]
            st.dataframe(ev_join[cols_ev_ok], use_container_width=True, hide_index=True)
        else:
            st.info("No hay evaluaciones para mostrar.")

    with tab3:
        st.markdown("### Entorno y reproducibilidad de pruebas ejecutadas")
        ejec_join = ejec.merge(vistas[["id_vista", "codigo_vista", "id_portal"]], on="id_vista", how="left")
        ejec_filt = ejec_join[ejec_join["id_portal"].isin(portales_activos)]
        if cod_v_filtro:
            ejec_filt = ejec_filt[ejec_filt["codigo_vista"] == cod_v_filtro]
        if not ejec_filt.empty:
            st.dataframe(ejec_filt, use_container_width=True, hide_index=True)
        else:
            st.info("No hay ejecuciones registradas para el filtro actual.")


if __name__ == "__main__":
    main()
