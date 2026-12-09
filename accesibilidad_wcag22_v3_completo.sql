BEGIN TRANSACTION;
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
INSERT INTO "criterios_wcag" VALUES('1.1.1',1,'Contenido no textual','A','Perceptible','Automática / Manual','Axe / WAVE + Revisión manual de alt','Todas las imágenes, íconos y botones gráficos tienen atributo alt descriptivo o alt="" si son decorativos.');
INSERT INTO "criterios_wcag" VALUES('1.2.1',2,'Solo audio y solo video (pregrabado)','A','Perceptible','Manual','Inspección manual / NVDA','Contenido de solo audio o solo video pregrabado cuenta con alternativa textual o pista equivalente.');
INSERT INTO "criterios_wcag" VALUES('1.2.2',3,'Subtítulos (pregrabado)','A','Perceptible','Manual','Inspección manual','Los videos pregrabados con audio disponen de subtítulos sincronizados.');
INSERT INTO "criterios_wcag" VALUES('1.2.3',4,'Audiodescripción o alternativa multimedia (pregrabado)','A','Perceptible','Manual','Inspección manual','Existe audiodescripción o transcripción textual para video pregrabado.');
INSERT INTO "criterios_wcag" VALUES('1.2.4',5,'Subtítulos (en directo)','AA','Perceptible','Manual','Inspección manual','Las transmisiones multimedia en vivo incluyen subtítulos en tiempo real.');
INSERT INTO "criterios_wcag" VALUES('1.2.5',6,'Audiodescripción (pregrabado)','AA','Perceptible','Manual','Inspección manual','Se proporciona audiodescripción para todo el contenido de video pregrabado.');
INSERT INTO "criterios_wcag" VALUES('1.3.1',7,'Información y relaciones','A','Perceptible','Automática / Manual','Axe / WAVE / Inspector DOM / NVDA','Encabezados (h1-h6), listas, tablas y etiquetas de formulario mantienen estructura semántica.');
INSERT INTO "criterios_wcag" VALUES('1.3.2',8,'Secuencia significativa','A','Perceptible','Manual','Teclado / Inspector DOM / NVDA','El orden de lectura del DOM coincide con la secuencia lógica visual.');
INSERT INTO "criterios_wcag" VALUES('1.3.3',9,'Características sensoriales','A','Perceptible','Manual','Inspección manual','Las instrucciones no dependen únicamente de forma, color, tamaño o ubicación visual.');
INSERT INTO "criterios_wcag" VALUES('1.3.4',10,'Orientación','AA','Perceptible','Manual','Inspector DevTools (Viewport)','El contenido no restringe su visualización a una sola orientación (vertical u horizontal).');
INSERT INTO "criterios_wcag" VALUES('1.3.5',11,'Identificar el propósito de la entrada','AA','Perceptible','Automática / Manual','Axe / Inspector DOM','Los campos de datos personales incluyen atributos autocomplete apropiados.');
INSERT INTO "criterios_wcag" VALUES('1.4.1',12,'Uso del color','A','Perceptible','Manual / Automática','WAVE / Inspección visual','El color no es el único medio visual para transmitir información, errores o enlaces.');
INSERT INTO "criterios_wcag" VALUES('1.4.2',13,'Control del audio','A','Perceptible','Manual','Inspección manual / NVDA','Cualquier audio que se reproduzca automáticamente por más de 3 segundos puede pausarse o silenciarse.');
INSERT INTO "criterios_wcag" VALUES('1.4.3',14,'Contraste (Mínimo)','AA','Perceptible','Automática / Manual','Axe / WAVE / Inspector CSS','El texto normal tiene relación de contraste mínima de 4.5:1 (y 3:1 para texto grande).');
INSERT INTO "criterios_wcag" VALUES('1.4.4',15,'Cambio de tamaño del texto','AA','Perceptible','Manual','Zoom navegador 200%','Al ampliar el zoom al 200%, el texto es legible sin pérdida de contenido ni funcionalidad.');
INSERT INTO "criterios_wcag" VALUES('1.4.5',16,'Imágenes de texto','AA','Perceptible','Manual','Inspección visual / DOM','Se utiliza texto real en lugar de imágenes de texto, salvo logotipos o casos esenciales.');
INSERT INTO "criterios_wcag" VALUES('1.4.10',17,'Reflujo (Reflow)','AA','Perceptible','Manual','Viewport CSS 320 px','A 320 px de ancho CSS el contenido se reordena sin scroll horizontal bidimensional.');
INSERT INTO "criterios_wcag" VALUES('1.4.11',18,'Contraste no textual','AA','Perceptible','Manual / Automática','Inspector CSS / WAVE','Componentes de interfaz, bordes de inputs, estados de foco e íconos tienen contraste mínimo de 3:1.');
INSERT INTO "criterios_wcag" VALUES('1.4.12',19,'Espaciado del texto','AA','Perceptible','Manual','Inyección CSS / Bookmarklet','Al aumentar interlineado y espaciado de párrafos/letras/palabras no se corta ni superpone texto.');
INSERT INTO "criterios_wcag" VALUES('1.4.13',20,'Contenido al pasar el puntero o recibir el foco','AA','Perceptible','Manual','Teclado / Ratón','Tooltips o submenús que aparecen con hover/focus son descartables, desplazables y persistentes.');
INSERT INTO "criterios_wcag" VALUES('2.1.1',21,'Teclado','A','Operable','Manual','Teclado (Tab, Enter, Espacio, Flechas)','Toda funcionalidad es operable mediante teclado sin requerir ratón.');
INSERT INTO "criterios_wcag" VALUES('2.1.2',22,'Sin trampa para el foco del teclado','A','Operable','Manual','Teclado (Tab / Shift+Tab / Esc)','El foco puede entrar y salir libremente de cualquier componente o modal usando solo teclado.');
INSERT INTO "criterios_wcag" VALUES('2.1.4',23,'Atajos de teclas de un solo carácter','A','Operable','Manual','Teclado','Si existen atajos de una sola letra/símbolo, pueden desactivarse, reasignarse o solo aplican con foco.');
INSERT INTO "criterios_wcag" VALUES('2.2.1',24,'Tiempo ajustable','A','Operable','Manual','Inspección manual','Los límites de tiempo de sesión o formularios permiten desactivarse, ajustarse o extenderse.');
INSERT INTO "criterios_wcag" VALUES('2.2.2',25,'Pausar, detener, ocultar','A','Operable','Manual','Inspección manual / Teclado','Carruseles, animaciones o contenido en movimiento automático de >5s pueden pausarse o detenerse.');
INSERT INTO "criterios_wcag" VALUES('2.3.1',26,'Tres destellos o por debajo del umbral','A','Operable','Manual','Inspección visual','No existen elementos que parpadeen más de 3 veces por segundo.');
INSERT INTO "criterios_wcag" VALUES('2.4.1',27,'Evitar bloques','A','Operable','Automática / Manual','Axe / Teclado / NVDA','Existe enlace ''Saltar al contenido principal'' o estructura de landmarks ARIA para omitir menús repetitivos.');
INSERT INTO "criterios_wcag" VALUES('2.4.2',28,'Titulado de páginas','A','Operable','Automática / Manual','Lighthouse / Axe / Inspector DOM','Cada página tiene una etiqueta <title> única y descriptiva de su propósito.');
INSERT INTO "criterios_wcag" VALUES('2.4.3',29,'Orden del foco','A','Operable','Manual','Teclado (Tab / Shift+Tab)','La navegación secuencial con teclado sigue un orden lógico que preserva el significado.');
INSERT INTO "criterios_wcag" VALUES('2.4.4',30,'Propósito de los enlaces (en contexto)','A','Operable','Automática / Manual','Axe / WAVE / NVDA','El texto del enlace (o su contexto inmediato) permite comprender su destino sin ambigüedad.');
INSERT INTO "criterios_wcag" VALUES('2.4.5',31,'Múltiples vías','AA','Operable','Manual','Inspección funcional','Existen al menos dos formas de localizar una página (menú, buscador, mapa del sitio), salvo pasos de proceso.');
INSERT INTO "criterios_wcag" VALUES('2.4.6',32,'Encabezados y etiquetas','AA','Operable','Manual / Automática','WAVE / Inspección manual','Los encabezados y etiquetas de formulario describen claramente el tema o propósito.');
INSERT INTO "criterios_wcag" VALUES('2.4.7',33,'Foco visible','AA','Operable','Manual','Teclado (Tab)','Cualquier elemento operable muestra un indicador visual claro al recibir el foco del teclado.');
INSERT INTO "criterios_wcag" VALUES('2.4.11',34,'Foco no oculto (Mínimo) [WCAG 2.2]','AA','Operable','Manual','Teclado / Inspector visual','Cuando un componente recibe foco del teclado, no queda completamente oculto por cabeceras fijas, banners o modales.');
INSERT INTO "criterios_wcag" VALUES('2.5.1',35,'Gestos del puntero','A','Operable','Manual','Ratón / Inspección funcional','Las funciones que usan gestos multipunto o basados en trayectoria pueden operarse con un solo clic/toque.');
INSERT INTO "criterios_wcag" VALUES('2.5.2',36,'Cancelación del puntero','A','Operable','Manual','Ratón','La acción se ejecuta al soltar el clic (up-event) o puede cancelarse antes de completarse.');
INSERT INTO "criterios_wcag" VALUES('2.5.3',37,'Etiqueta en el nombre','A','Operable','Automática / Manual','Axe / Inspector ARIA / NVDA','En controles con etiqueta visible de texto, el nombre accesible contiene el texto mostrado visualmente.');
INSERT INTO "criterios_wcag" VALUES('2.5.4',38,'Actuación por movimiento','A','Operable','Manual','Inspección funcional','Funciones activadas por movimiento del dispositivo tienen alternativa en interfaz y pueden desactivarse.');
INSERT INTO "criterios_wcag" VALUES('2.5.7',39,'Movimientos de arrastre [WCAG 2.2]','AA','Operable','Manual','Ratón / Teclado','Cualquier funcionalidad que use arrastrar y soltar (drag & drop) dispone de alternativa de un solo puntero sin arrastre.');
INSERT INTO "criterios_wcag" VALUES('2.5.8',40,'Tamaño del objetivo (Mínimo) [WCAG 2.2]','AA','Operable','Manual','Inspector CSS (DevTools)','Los objetivos interactivos tienen al menos 24 x 24 píxeles CSS o espaciado suficiente (salvo excepciones).');
INSERT INTO "criterios_wcag" VALUES('3.1.1',41,'Idioma de la página','A','Comprensible','Automática / Manual','Lighthouse / Axe / Inspector DOM','La etiqueta <html> declara el idioma principal válido (ej. lang="es").');
INSERT INTO "criterios_wcag" VALUES('3.1.2',42,'Idioma de las partes','AA','Comprensible','Manual','Inspector DOM / NVDA','Los fragmentos de texto en otro idioma distinto al principal llevan su propio atributo lang.');
INSERT INTO "criterios_wcag" VALUES('3.2.1',43,'Al recibir el foco','A','Comprensible','Manual','Teclado (Tab)','Recibir el foco en un componente no provoca automáticamente cambios de contexto inesperados.');
INSERT INTO "criterios_wcag" VALUES('3.2.2',44,'Al recibir entradas','A','Comprensible','Manual','Teclado / Formularios','Cambiar el valor de un control de formulario no envía ni cambia la página sin previo aviso.');
INSERT INTO "criterios_wcag" VALUES('3.2.3',45,'Navegación coherente','AA','Comprensible','Manual','Comparación entre vistas','Los menús y bloques de navegación repetidos mantienen el mismo orden relativo en todas las páginas.');
INSERT INTO "criterios_wcag" VALUES('3.2.4',46,'Identificación coherente','AA','Comprensible','Manual','Comparación entre vistas / NVDA','Componentes con la misma funcionalidad (ej. íconos de búsqueda o descarga) se identifican de forma consistente.');
INSERT INTO "criterios_wcag" VALUES('3.2.6',47,'Ayuda coherente [WCAG 2.2]','A','Comprensible','Manual','Comparación entre vistas','Si existen mecanismos de ayuda (chat, teléfono, correo, FAQ), aparecen en la misma ubicación relativa en las vistas.');
INSERT INTO "criterios_wcag" VALUES('3.3.1',48,'Identificación de errores','A','Comprensible','Manual','Formularios / NVDA','Al detectar un error de entrada automático, se identifica el campo erróneo y se describe el error en texto.');
INSERT INTO "criterios_wcag" VALUES('3.3.2',49,'Etiquetas o instrucciones','A','Comprensible','Automática / Manual','Axe / WAVE / Inspector DOM','Los campos de entrada cuentan con etiquetas (<label>) o instrucciones visibles cuando requieren datos.');
INSERT INTO "criterios_wcag" VALUES('3.3.3',50,'Sugerencias ante errores','AA','Comprensible','Manual','Formularios','Si se detecta un error de entrada y se conocen sugerencias de corrección, se muestran al usuario.');
INSERT INTO "criterios_wcag" VALUES('3.3.4',51,'Prevención de errores (legales, financieros, datos)','AA','Comprensible','Manual','Flujos de trámites / Formularios','En envíos con consecuencias legales o modificación de datos, las acciones son reversibles, verificables o confirmables.');
INSERT INTO "criterios_wcag" VALUES('3.3.7',52,'Autenticación accesible [WCAG 2.2]','A','Comprensible','Manual','Flujos de inicio de sesión','El inicio de sesión no exige pruebas de función cognitiva (como recordar contraseñas sin permitir pegar o gestores).');
INSERT INTO "criterios_wcag" VALUES('3.3.8',53,'Autenticación accesible (Sin excepciones) [WCAG 2.2]','AA','Comprensible','Manual','Flujos de inicio de sesión','La autenticación no impone pruebas cognitivas ni siquiera para reconocimiento de objetos o contenido propio.');
INSERT INTO "criterios_wcag" VALUES('4.1.2',54,'Nombre, función, valor','A','Robusto','Automática / Manual','Axe / Inspector ARIA / NVDA','Todos los componentes de interfaz (botones, pestañas, modales, controles) exponen nombre, rol y estado accesibles.');
INSERT INTO "criterios_wcag" VALUES('4.1.3',55,'Mensajes de estado','AA','Robusto','Manual','Inspector ARIA / NVDA','Los mensajes de estado (alertas, carga, resultados) usan roles ARIA (status/alert) para anunciarse sin mover el foco.');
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
INSERT INTO "ejecuciones_evaluacion" VALUES(1,1,'2026-11-19 09:30:00','Windows 11 (23H2)','Google Chrome','1920x1080','1280x720',100,'Axe DevTools, WAVE, Lighthouse, Teclado, NVDA','Lighthouse 13.5.0; NVDA 2024.1','Ejecución piloto de SRI-V1 en entorno de escritorio.');
INSERT INTO "ejecuciones_evaluacion" VALUES(2,2,'2026-12-07 09:32:00','Windows 11 (23H2)','Google Chrome','1920x1080','1280x720',100,'Axe DevTools, WAVE, Lighthouse, Teclado, NVDA','axe-core 4.13.0; WAVE; Lighthouse (Desktop); NVDA 2024.1','Ejecución piloto de SRI-V2 (Servicios y Trámites) en entorno de escritorio.');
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
INSERT INTO "evaluaciones_criterio" VALUES(1,1,'1.1.1','No cumple','Carga inicial estática','2026-11-24 00:12:00','No cumple — Hallazgo PIL-006 (SRI-V1): NVDA verbaliza identificadores internos no descriptivos (''Ver 47 gráfico'' a ''Ver 50 gráfico'') en los ítems de Gaceta Tributaria.');
INSERT INTO "evaluaciones_criterio" VALUES(2,1,'1.2.1','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Requiere inspeccionar contenidos exclusivos de audio o video pregrabado en el portal o en las vistas restantes (SRI-V2 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(3,1,'1.2.2','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Queda pendiente verificar la presencia de subtítulos sincronizados en los videos institucionales incrustados en el portal.');
INSERT INTO "evaluaciones_criterio" VALUES(4,1,'1.2.3','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Requiere verificar si los videos pregrabados del portal disponen de audiodescripción o alternativa textual equivalente.');
INSERT INTO "evaluaciones_criterio" VALUES(5,1,'1.2.4','No aplica','Carga inicial estática','2026-11-24 00:12:00','No aplica — En SRI-V1 no existen transmisiones multimedia en directo (streaming en vivo) que requieran subtítulos en tiempo real.');
INSERT INTO "evaluaciones_criterio" VALUES(6,1,'1.2.5','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Requiere revisar los videos pregrabados institucionales para comprobar la disponibilidad de pista de audiodescripción (Nivel AA).');
INSERT INTO "evaluaciones_criterio" VALUES(7,1,'1.3.1','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 mediante Axe DevTools (0 errores estructurales) y NVDA: jerarquía de encabezados y regiones ARIA (navegación, principal, complementario) correctamente definidas.');
INSERT INTO "evaluaciones_criterio" VALUES(8,1,'1.3.2','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 con lectura secuencial de NVDA y tabulación por teclado: el orden de lectura del DOM coincide con la secuencia visual de la interfaz.');
INSERT INTO "evaluaciones_criterio" VALUES(9,1,'1.3.3','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de revisión manual sobre instrucciones en formularios y trámites interactivos (vistas SRI-V2 y SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(10,1,'1.3.4','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de comprobación de bloqueo de orientación de pantalla en vistas dinámicas (SRI-V2 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(11,1,'1.3.5','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — No aplicable en la carga estática inicial de SRI-V1 (sin campos de datos personales); pendiente de evaluar en formularios de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(12,1,'1.4.1','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de revisión manual detallada de enlaces en bloques de texto y estados de validación de formularios en SRI-V2 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(13,1,'1.4.2','No aplica','Carga inicial estática','2026-11-24 00:12:00','No aplica — En SRI-V1 no existe reproducción automática de audio superior a 3 segundos al cargar la página.');
INSERT INTO "evaluaciones_criterio" VALUES(14,1,'1.4.3','No cumple','Carga inicial estática','2026-11-24 00:12:00','No cumple — Hallazgo PIL-001 (SRI-V1): Axe (19 ocurrencias), WAVE (24 errores de contraste) y Lighthouse reportan contraste insuficiente (ej. ratio 4.46:1 < 4.5:1 en #opcion-6-tab a #opcion-9-tab).');
INSERT INTO "evaluaciones_criterio" VALUES(15,1,'1.4.4','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Comprobado en SRI-V1 mediante zoom del navegador al 200 %: los textos principales y opciones del Catálogo escalan de forma legible sin pérdida de contenido.');
INSERT INTO "evaluaciones_criterio" VALUES(16,1,'1.4.5','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de inspección visual/DOM de banners promocionales y piezas gráficas en SRI-V1 y SRI-V2 para descartar texto incrustado en imagen.');
INSERT INTO "evaluaciones_criterio" VALUES(17,1,'1.4.10','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Comprobado en SRI-V1 ajustando el viewport CSS a 320 px: el diseño se reordena en una columna vertical sin desplazamiento horizontal a nivel de página.');
INSERT INTO "evaluaciones_criterio" VALUES(18,1,'1.4.11','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de medir contraste ≥ 3:1 en bordes de campos de formulario, iconos interactivos y estados activos en SRI-V2 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(19,1,'1.4.12','No aplica','Carga inicial estática','2026-11-24 00:12:00','No aplica — Excluido del protocolo fijo de auditoría de escritorio al 100 % de zoom según la delimitación operativa definida en la tesis.');
INSERT INTO "evaluaciones_criterio" VALUES(20,1,'1.4.13','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar el comportamiento al pasar el puntero o enfocar menús desplegables y tooltips en SRI-V1 y SRI-V2.');
INSERT INTO "evaluaciones_criterio" VALUES(21,1,'2.1.1','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 operando exclusivamente con teclado (Tab, Shift+Tab, Enter, Espacio y flechas): los controles principales son accesibles sin ratón.');
INSERT INTO "evaluaciones_criterio" VALUES(22,1,'2.1.2','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 durante el recorrido completo con Tab y Shift+Tab: el foco avanza y retrocede sin quedar atrapado en ningún componente.');
INSERT INTO "evaluaciones_criterio" VALUES(23,1,'2.1.4','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de verificar si el portal o el reproductor multimedia implementa atajos de teclado de un solo carácter.');
INSERT INTO "evaluaciones_criterio" VALUES(24,1,'2.2.1','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — No se observaron límites de tiempo activos en la página inicial SRI-V1; pendiente de evaluar en sesiones o consultas de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(25,1,'2.2.2','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de comprobar controles de pausa/detención en carruseles o banners animados de SRI-V1 y SRI-V2.');
INSERT INTO "evaluaciones_criterio" VALUES(26,1,'2.3.1','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de verificación visual en elementos animados y contenido multimedia de las vistas del portal.');
INSERT INTO "evaluaciones_criterio" VALUES(27,1,'2.4.1','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 con NVDA: la página estructura regiones ARIA navegables (navegación, principal, complementario, información de contenido) que permiten saltar bloques.');
INSERT INTO "evaluaciones_criterio" VALUES(28,1,'2.4.2','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 mediante Lighthouse/DOM y NVDA: la página posee título descriptivo (''Portal - intersri - Servicio de Rentas Internas'').');
INSERT INTO "evaluaciones_criterio" VALUES(29,1,'2.4.3','No cumple','Carga inicial estática','2026-11-24 00:12:00','No cumple — Hallazgo PIL-002 (SRI-V1): Lighthouse detecta atributos tabindex > 0 (12 a 18) en pestañas y el aviso de cookies recibe el foco recién al final de toda la tabulación.');
INSERT INTO "evaluaciones_criterio" VALUES(30,1,'2.4.4','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 con el listado de enlaces de NVDA: los enlaces principales describen claramente su destino o propósito.');
INSERT INTO "evaluaciones_criterio" VALUES(31,1,'2.4.5','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de comprobar mecanismos alternativos de localización (buscador, mapa del sitio, menús) en conjunto con SRI-V2 y SRI-V3.');
INSERT INTO "evaluaciones_criterio" VALUES(32,1,'2.4.6','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 con NVDA: los encabezados y etiquetas de sección identifican adecuadamente cada bloque temático del portal.');
INSERT INTO "evaluaciones_criterio" VALUES(33,1,'2.4.7','No cumple','Carga inicial estática','2026-11-24 00:12:00','No cumple — Hallazgo PIL-004 (SRI-V1): al tabular sobre enlaces del bloque Catálogo/Servicios solo ocurre un cambio sutil de azul a negro sin contorno visible de foco.');
INSERT INTO "evaluaciones_criterio" VALUES(34,1,'2.4.11','No cumple','Carga inicial estática','2026-11-24 00:12:00','No cumple — Hallazgo PIL-003 (SRI-V1): durante la navegación con Tab hacia el pie de página, el banner fijo de cookies oculta por completo el enlace hacia la Presidencia.');
INSERT INTO "evaluaciones_criterio" VALUES(35,1,'2.5.1','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de verificar si existen controles o carruseles que exijan gestos multipunto o basados en trayectoria.');
INSERT INTO "evaluaciones_criterio" VALUES(36,1,'2.5.2','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar la cancelación de eventos de puntero (clic/activación) en controles interactivos y formularios (SRI-V2 y SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(37,1,'2.5.3','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de contrastar texto visible vs. nombre accesible (aria-label) en controles con etiquetas visibles en SRI-V1 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(38,1,'2.5.4','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de verificar ausencia de funciones activadas por movimiento del dispositivo.');
INSERT INTO "evaluaciones_criterio" VALUES(39,1,'2.5.7','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de verificar si existen controles de arrastre (sliders, ordenamiento o mapas) en vistas dinámicas (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(40,1,'2.5.8','No aplica','Carga inicial estática','2026-11-24 00:12:00','No aplica — Tamaño mínimo de objetivo táctil (24×24 px) fuera del alcance estricto de escritorio definido en la delimitación de la tesis.');
INSERT INTO "evaluaciones_criterio" VALUES(41,1,'3.1.1','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Verificado en SRI-V1 por Axe/Lighthouse y sintetizador en español de NVDA: el documento declara correctamente el idioma principal (lang=''es'').');
INSERT INTO "evaluaciones_criterio" VALUES(42,1,'3.1.2','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de revisar fragmentos de texto en idioma extranjero dentro del contenido editorial o enlaces de SRI-V1 a SRI-V5.');
INSERT INTO "evaluaciones_criterio" VALUES(43,1,'3.2.1','Cumple','Carga inicial estática','2026-11-24 00:12:00','Cumple — Comprobado en SRI-V1 al recorrer todos los enlaces y pestañas con Tab: recibir el foco no dispara cambios inesperados de contexto ni redirecciones automáticas.');
INSERT INTO "evaluaciones_criterio" VALUES(44,1,'3.2.2','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar en controles de selección y campos de entrada de SRI-V2 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(45,1,'3.2.3','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Requiere comparar la coherencia de los menús y bloques de navegación entre múltiples vistas del SRI (SRI-V1 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(46,1,'3.2.4','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Requiere comparar la identificación consistente de componentes funcionales repetidos a través de las vistas SRI-V1 a SRI-V5.');
INSERT INTO "evaluaciones_criterio" VALUES(47,1,'3.2.6','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Requiere comparar la ubicación homogénea de los mecanismos de ayuda y contacto a lo largo de las vistas SRI-V1 a SRI-V5.');
INSERT INTO "evaluaciones_criterio" VALUES(48,1,'3.3.1','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — No aplicable en SRI-V1 por ausencia de formularios transaccionales; pendiente de evaluar en el flujo de consulta de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(49,1,'3.3.2','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar etiquetas e instrucciones programáticas en campos de entrada de SRI-V2 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(50,1,'3.3.3','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar mensajes de sugerencia ante errores de validación en los formularios de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(51,1,'3.3.4','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar confirmaciones o revisión previa de datos en trámites o consultas de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(52,1,'3.3.7','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar en el flujo de acceso/autenticación de SRI en Línea (SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(53,1,'3.3.8','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar ausencia de pruebas cognitivas complejas en el inicio de sesión de SRI en Línea (SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(54,1,'4.1.2','No cumple','Carga inicial estática','2026-11-24 00:12:00','No cumple — Hallazgo PIL-005 (SRI-V1): NVDA anuncia únicamente ''botón +'' sin nombre accesible descriptivo junto a ''botón Reducir párrafos'' en la barra de accesibilidad.');
INSERT INTO "evaluaciones_criterio" VALUES(55,1,'4.1.3','Pendiente','Carga inicial estática','2026-11-24 00:12:00','Pendiente — Pendiente de evaluar mensajes dinámicos de estado (ARIA live regions) tras búsquedas o envíos en SRI-V2 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(56,2,'1.1.1','No cumple','Carga inicial estática','2026-12-07 21:25:00','No cumple — Hallazgo PIL-010 (SRI-V2): NVDA expone glifos Unicode privados de FontAwesome sin aria-hidden=''true'' en accesibilidad y cabecera, aunque los 12 gráficos de categorías y banners de trámites sí tienen alt descriptivo.');
INSERT INTO "evaluaciones_criterio" VALUES(57,2,'1.2.1','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Requiere inspeccionar contenidos exclusivos de audio o video pregrabado en las vistas restantes (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(58,2,'1.2.2','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — No se detectaron videos pregrabados incrustados en SRI-V2; pendiente de verificar en vistas restantes (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(59,2,'1.2.3','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — No se detectaron videos pregrabados incrustados en SRI-V2; pendiente de verificar en vistas restantes (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(60,2,'1.2.4','No aplica','Carga inicial estática','2026-12-07 21:25:00','No aplica — En SRI-V2 no existen transmisiones multimedia en directo (streaming en vivo) que requieran subtítulos en tiempo real.');
INSERT INTO "evaluaciones_criterio" VALUES(61,2,'1.2.5','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — No se detectaron videos pregrabados en SRI-V2; pendiente de verificar en vistas restantes (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(62,2,'1.3.1','Cumple','Carga inicial estática','2026-12-07 21:25:00','Cumple — Verificado en SRI-V2 mediante Axe/WAVE (0 errores estructurales, 26 elementos estructurales, 22 ARIA) y NVDA: jerarquía de encabezados (H1 institucional, H2 sección/pie, H3 en 12 categorías) y regiones ARIA correctamente definidas.');
INSERT INTO "evaluaciones_criterio" VALUES(63,2,'1.3.2','Cumple','Carga inicial estática','2026-12-07 21:25:00','Cumple — Verificado en SRI-V2 con lectura secuencial de NVDA y tabulación por teclado: el orden de lectura del DOM coincide con la secuencia visual de la interfaz.');
INSERT INTO "evaluaciones_criterio" VALUES(64,2,'1.3.3','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de revisión manual sobre instrucciones en formularios y trámites interactivos (SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(65,2,'1.3.4','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de comprobación de bloqueo de orientación de pantalla en vistas dinámicas (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(66,2,'1.3.5','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — No aplicable en la carga estática inicial de SRI-V2 (sin campos de datos personales); pendiente de evaluar en formularios de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(67,2,'1.4.1','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de revisión manual detallada de enlaces en bloques de texto y estados de validación de formularios en SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(68,2,'1.4.2','No aplica','Carga inicial estática','2026-12-07 21:25:00','No aplica — En SRI-V2 no existe reproducción automática de audio superior a 3 segundos al cargar la página.');
INSERT INTO "evaluaciones_criterio" VALUES(69,2,'1.4.3','No cumple','Carga inicial estática','2026-12-07 09:32:00','No cumple — Hallazgo PIL-007 (SRI-V2): Axe reporta ratio 4.21:1 < 4.5:1 en migas de pan (''Servicios y Trámites'' con #4077ba sobre #f5f5f5); WAVE detecta 5 Contrast Errors (incluyendo 4 textos sr-only 1:1 en cabecera); Lighthouse 92/100.');
INSERT INTO "evaluaciones_criterio" VALUES(70,2,'1.4.4','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Verificado previamente en plantilla base SRI-V1 al 200 %; pendiente de confirmación específica en tarjetas de SRI-V2.');
INSERT INTO "evaluaciones_criterio" VALUES(71,2,'1.4.5','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Se observaron banners gráficos con texto (''Ingreso de trámites virtuales'' e ''Información de trámites electrónicos'') en SRI-V2; pendiente de inspección CSS/DOM.');
INSERT INTO "evaluaciones_criterio" VALUES(72,2,'1.4.10','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Verificado previamente en plantilla base SRI-V1 a 320 px; pendiente de confirmación específica en SRI-V2.');
INSERT INTO "evaluaciones_criterio" VALUES(73,2,'1.4.11','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de medir contraste >= 3:1 en bordes de campos de entrada, iconos interactivos y estados activos en SRI-V2 y SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(74,2,'1.4.12','No aplica','Carga inicial estática','2026-12-07 21:25:00','No aplica — Excluido del protocolo fijo de auditoría de escritorio al 100 % de zoom según la delimitación operativa definida en la tesis.');
INSERT INTO "evaluaciones_criterio" VALUES(75,2,'1.4.13','Cumple','Carga inicial estática','2026-12-07 21:08:00','Cumple — Verificado en SRI-V2 con ratón y teclado: los submenús principales no se despliegan automáticamente al pasar el puntero (hover) ni al recibir el foco, sino únicamente tras clic o Enter; tooltip nativo (''Abrir menú principal'') controlado por el navegador.');
INSERT INTO "evaluaciones_criterio" VALUES(76,2,'2.1.1','Cumple','Carga inicial estática','2026-12-07 21:03:00','Cumple — Verificado en SRI-V2 operando exclusivamente con teclado (Tab, Shift+Tab, Enter): menú principal, submenús anidados y tarjetas son operables sin ratón.');
INSERT INTO "evaluaciones_criterio" VALUES(77,2,'2.1.2','Cumple','Carga inicial estática','2026-12-07 21:03:00','Cumple — Verificado en SRI-V2 durante el recorrido con Tab y Shift+Tab: el foco entra y sale libremente de los submenús desplegados sin quedar atrapado.');
INSERT INTO "evaluaciones_criterio" VALUES(78,2,'2.1.4','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de verificar si el portal implementa atajos de teclado de un solo carácter.');
INSERT INTO "evaluaciones_criterio" VALUES(79,2,'2.2.1','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Sin límites de tiempo activos en la vista estática SRI-V2; pendiente de evaluar en sesiones de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(80,2,'2.2.2','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Sin carruseles animados automáticos activos en SRI-V2; pendiente de verificar en vistas restantes.');
INSERT INTO "evaluaciones_criterio" VALUES(81,2,'2.3.1','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Sin elementos parpadeantes observados en SRI-V2; pendiente de cierre global en el portal.');
INSERT INTO "evaluaciones_criterio" VALUES(82,2,'2.4.1','Cumple','Carga inicial estática','2026-12-07 21:25:00','Cumple — Verificado en SRI-V2 con NVDA: estructura regiones ARIA navegables (navegación, principal, información de contenido) que permiten saltar bloques repetitivos.');
INSERT INTO "evaluaciones_criterio" VALUES(83,2,'2.4.2','Cumple','Carga inicial estática','2026-12-07 20:18:00','Cumple — Verificado mediante Lighthouse/DOM y NVDA: etiqueta <title> única y descriptiva (''Trámites y Servicios - intersri - Servicio de Rentas Internas'').');
INSERT INTO "evaluaciones_criterio" VALUES(84,2,'2.4.3','No cumple','Carga inicial estática','2026-12-07 20:10:00','No cumple — Hallazgo PIL-008 (SRI-V2): Lighthouse y WAVE detectan atributos tabindex=''5'' positivos en enlaces sociales de cabecera que alteran la secuencia natural del DOM.');
INSERT INTO "evaluaciones_criterio" VALUES(85,2,'2.4.4','Cumple','Carga inicial estática','2026-12-07 21:25:00','Cumple — Verificado en SRI-V2 con listado de enlaces y lectura lineal de NVDA: los enlaces describen su destino; observación de usabilidad en 12 tarjetas con texto repetido ''Acceda al espacio web''.');
INSERT INTO "evaluaciones_criterio" VALUES(86,2,'2.4.5','Cumple','Carga inicial estática','2026-12-07 21:25:00','Cumple — Verificado en SRI-V2: ofrece múltiples mecanismos independientes para localizar trámites (menú principal jerárquico, buscador y catálogo temático de 12 categorías).');
INSERT INTO "evaluaciones_criterio" VALUES(87,2,'2.4.6','Cumple','Carga inicial estática','2026-12-07 21:25:00','Cumple — Verificado en SRI-V2 con NVDA: encabezados (H2 y H3 en 12 categorías de trámites) y etiquetas identifican claramente cada bloque temático.');
INSERT INTO "evaluaciones_criterio" VALUES(88,2,'2.4.7','No cumple','Carga inicial estática','2026-12-07 21:03:00','No cumple — Hallazgo PIL-009 (SRI-V2): ausencia total de contorno o indicador visual de foco al tabular sobre los banners enlace inferiores hacia gob.ec.');
INSERT INTO "evaluaciones_criterio" VALUES(89,2,'2.4.11','Cumple','Carga inicial estática','2026-12-07 21:15:00','Cumple — Verificado en SRI-V2 al tabular hasta el pie de página: el banner de cookies no se desplegó por persistencia de consentimiento de sesión y ningún elemento fijo ocultó enlaces enfocados.');
INSERT INTO "evaluaciones_criterio" VALUES(90,2,'2.5.1','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de verificar si existen controles que exijan gestos multipunto o basados en trayectoria.');
INSERT INTO "evaluaciones_criterio" VALUES(91,2,'2.5.2','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar la cancelación de eventos de puntero en controles interactivos y formularios (SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(92,2,'2.5.3','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de contrastar texto visible vs. nombre accesible (aria-label) en controles con etiquetas visibles en SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(93,2,'2.5.4','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de verificar ausencia de funciones activadas por movimiento del dispositivo.');
INSERT INTO "evaluaciones_criterio" VALUES(94,2,'2.5.7','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de verificar controles de arrastre en vistas dinámicas (SRI-V3 a SRI-V5).');
INSERT INTO "evaluaciones_criterio" VALUES(95,2,'2.5.8','No aplica','Carga inicial estática','2026-12-07 21:25:00','No aplica — Tamaño mínimo de objetivo táctil (24×24 px) fuera del alcance estricto de escritorio definido en la delimitación de la tesis.');
INSERT INTO "evaluaciones_criterio" VALUES(96,2,'3.1.1','Cumple','Carga inicial estática','2026-12-07 19:58:00','Cumple — Verificado en SRI-V2 por WAVE (atributo de idioma ''es-ES''), Lighthouse y sintetizador en español de NVDA.');
INSERT INTO "evaluaciones_criterio" VALUES(97,2,'3.1.2','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de revisar fragmentos de texto en idioma extranjero en el portal.');
INSERT INTO "evaluaciones_criterio" VALUES(98,2,'3.2.1','Cumple','Carga inicial estática','2026-12-07 21:03:00','Cumple — Comprobado en SRI-V2 al recorrer enlaces, menús y tarjetas con Tab: recibir el foco no dispara cambios inesperados de contexto ni redirecciones automáticas.');
INSERT INTO "evaluaciones_criterio" VALUES(99,2,'3.2.2','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar en controles de selección y campos de entrada de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(100,2,'3.2.3','Cumple','Carga inicial estática','2026-12-07 21:15:00','Cumple — Comparación verificada entre SRI-V1 y SRI-V2: cabecera, botón MENÚ, enlaces sociales, buscador, barra de accesibilidad y navegación del pie mantienen el mismo orden relativo.');
INSERT INTO "evaluaciones_criterio" VALUES(101,2,'3.2.4','Cumple','Carga inicial estática','2026-12-07 21:15:00','Cumple — Comparación verificada entre SRI-V1 y SRI-V2 con inspección visual y NVDA: componentes con igual funcionalidad conservan la misma identificación y estructura.');
INSERT INTO "evaluaciones_criterio" VALUES(102,2,'3.2.6','Cumple','Carga inicial estática','2026-12-07 21:15:00','Cumple — Comparación verificada entre SRI-V1 y SRI-V2: mecanismos de ayuda y contacto institucional (teléfono 593-2 393-6300, dirección y ''Contacto Ciudadano'') mantienen la misma ubicación relativa.');
INSERT INTO "evaluaciones_criterio" VALUES(103,2,'3.3.1','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Sin formularios transaccionales en SRI-V2; pendiente de evaluar en SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(104,2,'3.3.2','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar etiquetas e instrucciones programáticas en campos de entrada de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(105,2,'3.3.3','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar mensajes de sugerencia ante errores de validación en formularios de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(106,2,'3.3.4','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar confirmaciones o revisión previa de datos en trámites de SRI-V4.');
INSERT INTO "evaluaciones_criterio" VALUES(107,2,'3.3.7','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar en el flujo de inicio de sesión de SRI en Línea (SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(108,2,'3.3.8','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar ausencia de pruebas cognitivas complejas en el inicio de sesión de SRI en Línea (SRI-V4).');
INSERT INTO "evaluaciones_criterio" VALUES(109,2,'4.1.2','No cumple','Carga inicial estática','2026-12-07 21:25:00','No cumple — Hallazgo PIL-010 (SRI-V2): NVDA verbaliza botones/enlaces duplicados con glifos Unicode sin aria-hidden=''true'' (''botón '', ''botón +'') y anuncia el menú principal como ''misma página enlace '' sin estado aria-expanded.');
INSERT INTO "evaluaciones_criterio" VALUES(110,2,'4.1.3','Pendiente','Carga inicial estática','2026-12-07 21:25:00','Pendiente — Pendiente de evaluar mensajes dinámicos de estado (ARIA live regions) tras búsquedas o envíos en SRI-V4.');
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
INSERT INTO "hallazgos" VALUES(1,'PIL-001',14,'2026-11-19 10:16:00','Contraste insuficiente en controles de navegación y elementos de interfaz (1.4.3)','#opcion-6-tab a #opcion-9-tab / textos con contraste < 4.5:1','Automática','Axe DevTools / Lighthouse 13.5.0 / WAVE',1,'1. Abrir https://www.sri.gob.ec/web/intersri/home en perfil limpio de Chrome (viewport 1280x720, zoom 100%). 2. Ejecutar Lighthouse (Desktop), Axe DevTools (''Scan ALL of my page'', 19 ocurrencias) y WAVE (24 Contrast Errors, 0 Errors, 163 Alerts, AIM Score 5.2/10). 3. Consolidar contraste insuficiente bajo 1.4.3 (ej. #opcion-6-tab a #opcion-9-tab con ratio 4.46 vs 4.5:1 en #737373 sobre #f8f8f8).','PIL-001_SRI-V1_1.4.3_Axe_2026-11-19.png | Selector: #opcion-6-tab | Contraste 4.46 vs. 4.5:1 | PIL-001_SRI-V1_1.4.3_WAVE_2026-11-22.png (24 Contrast Errors, 0 Errors, 163 Alerts, AIM Score 5.2/10) | PIL-001_PIL-002_SRI-V1_Lighthouse_2026-11-22.png (Score 93/100, Contrast)','Alta','Ajustar color de primer plano (#737373, ej. a #717171 o más oscuro) o fondo (#f8f8f8) para lograr contraste >= 4.5:1 en los tabs de navegación (#opcion-6-tab a #opcion-9-tab). Revisar además atributos tabindex="12", "14", "16" y "18" bajo el criterio 2.4.3.');
INSERT INTO "hallazgos" VALUES(2,'PIL-002',29,'2026-11-19 09:53:00','Orden de tabulación afectado por tabindex > 0 y banner de cookies al final (2.4.3)','#opcion-6-tab a #opcion-9-tab (tabindex 12-18) y banner inferior de cookies','Híbrida','Lighthouse 13.5.0 (Desktop) / Inspección manual con teclado',1,'1. Cargar https://www.sri.gob.ec/web/intersri/home en viewport 1280x720, zoom 100%. 2. Revisar elementos con tabindex > 0 (#opcion-6-tab a #opcion-9-tab con tabindex 12, 14, 16 y 18). 3. Navegar con tecla Tab desde la carga inicial: el banner fijo de cookies no recibe el foco al inicio, sino casi al final de toda la secuencia de tabulación. 4. En el grupo de pestañas (#opcion-6-tab a #opcion-9-tab, tabindex 12-18), el recorrido con Tab sigue el flujo visual.','PIL-001_PIL-002_SRI-V1_Lighthouse_2026-11-22.png (Score 93/100, [tabindex] > 0) + PIL-002_PIL-003_SRI-V1_2.4.3-2.4.11_cookies_2026-11-22.png | Nodos #opcion-6-tab a #opcion-9-tab (tabindex 12-18) y banner de cookies al final del orden Tab. Validación manual con Tab (22/11/2026): flujo visual respetado en las pestañas; banner de cookies al final del orden.','Media','Evitar valores de tabindex > 0 y ordenar los elementos interactivos en el flujo natural del DOM o usar tabindex="0".');
INSERT INTO "hallazgos" VALUES(3,'PIL-003',34,'2026-11-22 18:32:00','Banner fijo de cookies oculta enlace enfocado hacia la Presidencia (2.4.11)','Banner fijo inferior de cookies y enlace a la Presidencia en pie de página','Manual','Inspección manual con teclado',1,'1. Cargar https://www.sri.gob.ec/web/intersri/home en viewport 1280x720, zoom 100% sin cerrar el aviso inferior de cookies. 2. Avanzar con la tecla Tab hasta la sección inferior / pie de página. 3. Verificar que el banner fijo de cookies tapa por completo el enlace hacia la página de la Presidencia cuando este recibe el foco.','PIL-002_PIL-003_SRI-V1_2.4.3-2.4.11_cookies_2026-11-22.png | Banner fijo inferior de cookies oculta el enlace hacia la Presidencia durante la navegación con Tab.','Alta','Gestionar el aviso de cookies como diálogo modal inicial con foco al cargar o reservar espacio en el flujo del documento (scroll-padding-bottom) para evitar que cubra elementos enfocados.');
INSERT INTO "hallazgos" VALUES(4,'PIL-004',33,'2026-11-22 22:19:00','Indicador de foco poco perceptible sin contorno visible en Catálogo/Servicios (2.4.7)','Bloque Catálogo / pestañas y enlaces de Servicios','Manual','Inspección manual con teclado',1,'1. Cargar https://www.sri.gob.ec/web/intersri/home en viewport 1280x720, zoom 100% y cerrar el banner de cookies. 2. Navegar con la tecla Tab hasta el bloque Catálogo / pestañas (Servicios y opciones de pestañas). 3. Observar el indicador visual de foco: en Servicios solo cambia el color del texto de azul a negro sin contorno claro ni resalte notorio.','Observación manual de teclado (22/11/2026) en Catálogo / Servicios de SRI-V1: cambio sutil de azul a negro sin outline evidente; Enter navega al destino, Espacio y flechas arriba/abajo desplazan el scroll sin mover el foco del teclado, y flechas izq/der no cambian de pestaña.','Media','Definir un indicador :focus-visible claro y de alto contraste (ej. contorno de al menos 2px) en los controles del Catálogo/pestañas, y soportar navegación con flechas o activación estándar según el rol semántico.');
INSERT INTO "hallazgos" VALUES(5,'PIL-005',54,'2026-11-24 00:12:00','Botón ''+'' de accesibilidad anunciado sin nombre descriptivo en NVDA (4.1.2)','Botón ''+'' en barra lateral de accesibilidad','Manual','Lector de pantalla NVDA (Visor de voz)',1,'1. Cargar https://www.sri.gob.ec/web/intersri/home en Chrome al 100% con NVDA y Visor de voz activos. 2. Recorrer encabezados (H), enlaces (K) y controles interactivos (Tab). 3. Verificar los nombres y roles anunciados en la barra lateral de accesibilidad y controles interactivos.','Transcripción Visor de voz NVDA (24/11/2026) | PIL-005_PIL-006_SRI-V1_NVDA_4.1.2-1.1.1_2026-11-24.png: junto a ''botón Reducir párrafos'', el botón siguiente anuncia únicamente ''botón +'' sin describir su propósito.','Media','Asignar un nombre accesible descriptivo (aria-label o texto oculto visualmente, ej. ''Aumentar tamaño de letra'') al botón ''+'' de la barra de accesibilidad.');
INSERT INTO "hallazgos" VALUES(6,'PIL-006',1,'2026-11-24 00:12:00','Gráficos de Gaceta Tributaria leídos como ''Ver 47 gráfico'' en NVDA (1.1.1)','Íconos/gráficos asociados a ítems de Gaceta Tributaria','Manual','Lector de pantalla NVDA (Visor de voz)',1,'1. Cargar https://www.sri.gob.ec/web/intersri/home en Chrome al 100% con NVDA y Visor de voz activos. 2. Navegar hacia la sección ''Gaceta Tributaria'' mediante encabezados (H), enlaces (K) y Tab. 3. Verificar la lectura de los gráficos asociados a los ítems de Gaceta Tributaria.','Transcripción Visor de voz NVDA (24/11/2026) | PIL-005_PIL-006_SRI-V1_NVDA_4.1.2-1.1.1_2026-11-24.png: los gráficos de Gaceta Tributaria anuncian identificadores internos no descriptivos (''Ver 47 gráfico'', ''Ver 48 gráfico'', ''Ver 49 gráfico'', ''Ver 50 gráfico'') antes de cada enlace.','Baja','Marcar los íconos decorativos de Gaceta Tributaria con alt="" y aria-hidden="true" para evitar que el lector de pantalla verbalice códigos internos como ''Ver 47''.');
INSERT INTO "hallazgos" VALUES(7,'PIL-007',69,'2026-12-07 09:32:00','Contraste insuficiente en migas de pan y textos ocultos sr-only de cabecera (1.4.3)','ul.breadcrumbs > li > span > a (''Servicios y Trámites'') y 4 elementos .sr-only en cabecera','Automática','Axe DevTools (axe-core 4.13.0) / WAVE / Lighthouse (Desktop)',5,'1. Cargar https://www.sri.gob.ec/servicios-y-tramites en Chrome (viewport 1280x720, zoom 100%). 2. Ejecutar Axe DevTools (1 incidencia grave en ul.breadcrumbs > li > span > a: ratio 4.21:1 < 4.5:1 con #4077ba sobre #f5f5f5). 3. Ejecutar WAVE (5 Contrast Errors, 0 Errors, 124 Alerts, AIM Score 8.3/10; incluye 4 textos sr-only en cabecera con #FFFFFF sobre #FFFFFF, ratio 1:1) y Lighthouse (92/100).','PIL-007_SRI-V2_1.4.3_Axe_2026-12-07.png | Selector: ul.breadcrumbs > li > span > a (''Servicios y Trámites'', ratio 4.21:1) | PIL-007_PIL-008_SRI-V2_1.4.3-2.4.3_WAVE_2026-12-07.png (5 Contrast Errors, 1:1 en sr-only) | PIL-007_PIL-008_SRI-V2_Lighthouse_2026-12-07.png (Score 92/100)','Alta','Oscurecer el color de enlace en las migas de pan (.breadcrumbs a) a #285A94 o inferior (contraste >= 6.5:1 sobre #f5f5f5) y corregir los estilos inline de los textos sr-only en cabecera para evitar ratios 1:1.');
INSERT INTO "hallazgos" VALUES(8,'PIL-008',84,'2026-12-07 20:10:00','Orden de tabulación afectado por atributos tabindex positivos en cabecera (2.4.3)','Enlaces sociales superiores con atributo tabindex=''5'' (ej. canal de YouTube)','Híbrida','Lighthouse (Desktop) / WAVE / Inspección manual con teclado',1,'1. Cargar https://www.sri.gob.ec/servicios-y-tramites en Chrome (viewport 1280x720, zoom 100%). 2. Ejecutar Lighthouse (reporta elementos con [tabindex] > 0) y activar vista de código en WAVE (detecta tabindex=''5'' en enlaces sociales superiores). 3. Recorrer la página con Tab para verificar el impacto en el orden secuencial.','PIL-007_PIL-008_SRI-V2_1.4.3-2.4.3_WAVE_2026-12-07.png (atributo tabindex=''5'' en enlace social) | PIL-007_PIL-008_SRI-V2_Lighthouse_2026-12-07.png (Score 92/100, [tabindex] > 0)','Media','Eliminar los atributos tabindex positivos (tabindex=''5'') de la cabecera institucional y respetar el orden natural del DOM mediante tabindex=''0'' cuando corresponda.');
INSERT INTO "hallazgos" VALUES(9,'PIL-009',88,'2026-12-07 21:03:00','Ausencia de indicador visual de foco en banners enlace inferiores de trámites (2.4.7)','Banners enlace ''Ingreso de trámites virtuales'' e ''Información de trámites electrónicos'' (destino gob.ec)','Manual','Inspección manual con teclado',1,'1. Cargar https://www.sri.gob.ec/servicios-y-tramites en Chrome (viewport 1280x720, zoom 100%). 2. Avanzar mediante la tecla Tab superando las 12 tarjetas de trámites hasta alcanzar los banners enlace inferiores (''Ingreso de trámites virtuales'' e ''Información de trámites electrónicos''). 3. Observar el indicador visual de enfoque: aunque el navegador muestra la URL destino (https://www.gob.ec), el elemento no presenta contorno, sombra ni borde visible.','PIL-009_SRI-V2_2.4.7_teclado_2026-12-07.png | Vista previa inferior izquierda confirma foco activo en enlace hacia https://www.gob.ec sin anillo ni resalte visual.','Media','Restaurar y estilizar :focus-visible con contorno de alto contraste (>= 2px solid) en todos los banners enlace y tarjetas de servicios.');
INSERT INTO "hallazgos" VALUES(10,'PIL-010',109,'2026-12-07 21:25:00','Controles con glifos Unicode sin aria-hidden y botón de menú sin nombre ni estado en NVDA (4.1.2)','Barra lateral de accesibilidad, íconos de cabecera y enlace del menú principal (#mainmenu)','Manual','Lector de pantalla NVDA (Visor de voz)',1,'1. Cargar https://www.sri.gob.ec/servicios-y-tramites en Chrome al 100% con NVDA y Visor de voz activos. 2. Navegar por botones (B), enlaces (K) y lectura lineal. 3. Verificar que los glifos de fuente de iconos (FontAwesome) en la barra de accesibilidad y cabecera se anuncian como botones/enlaces duplicados sin etiqueta legible (''botón '', ''botón +'', ''enlace '') y el menú principal anuncia únicamente ''misma página enlace '' sin estado aria-expanded.','PIL-010_SRI-V2_NVDA_4.1.2-1.1.1_2026-12-07.txt | Transcripción Visor de voz NVDA: botones duplicados con caracteres privados Unicode sin aria-hidden=''true'' y menú principal sin nombre accesible ni estado expandido/contraído.','Media','Ocultar los glifos decorativos de fuente de iconos con aria-hidden=''true'', unificar cada control con su etiqueta textual y asignar aria-label y aria-expanded al botón del menú principal.');
CREATE TABLE instituciones (
    id_portal INTEGER PRIMARY KEY,
    nombre_institucion VARCHAR(180) NOT NULL,
    categoria_operativa VARCHAR(100) NOT NULL,
    url_oficial VARCHAR(255) NOT NULL,
    motivo_seleccion TEXT
);
INSERT INTO "instituciones" VALUES(1,'Servicio de Rentas Internas (SRI)','Servicios Gestión de Trámites e Identidad','https://www.sri.gob.ec','Alta concurrencia nacional para declaraciones tributarias y trámites fiscales en línea.');
INSERT INTO "instituciones" VALUES(2,'Registro Civil, Identificación y Cedulación','Servicios Gestión de Trámites e Identidad','https://www.registrocivil.gob.ec','Portal esencial de identidad ciudadana con servicios de agendamiento y certificados.');
INSERT INTO "instituciones" VALUES(3,'Instituto Ecuatoriano de Seguridad Social (IESS)','Seguridad Social y Salud Pública','https://www.iess.gob.ec','Plataforma masiva de atención a afiliados, jubilados, fondos de reserva y gestiones médicas.');
INSERT INTO "instituciones" VALUES(4,'Ministerio de Salud Pública (MSP)','Seguridad Social y Salud Pública','https://www.salud.gob.ec','Cartera rectora de salud con servicios de información epidemiológica y trámites sanitarios.');
INSERT INTO "instituciones" VALUES(5,'Ministerio de Educación (MINEDUC)','Educación e Inclusión Social','https://educacion.gob.ec','Sistema de matriculación, asignación de instituciones y consulta de récord académico a nivel nacional.');
INSERT INTO "instituciones" VALUES(6,'Secretaría de Educación Superior, Ciencia, Tecnología e Innovación (SENESCYT)','Educación e Inclusión Social','https://www.educacionsuperior.gob.ec','Gestión de títulos universitarios, registro nacional y postulación a becas públicas.');
INSERT INTO "instituciones" VALUES(7,'Ministerio de Inclusión Económica y Social (MIES)','Educación e Inclusión Social','https://www.inclusion.gob.ec','Plataforma de bonos de desarrollo humano, protección social y servicios a grupos vulnerables.');
INSERT INTO "instituciones" VALUES(8,'Presidencia de la República del Ecuador','Central y Control Ciudadano','https://www.presidencia.gob.ec','Máximo portal institucional del Ejecutivo, transparencia de políticas públicas y normativas.');
INSERT INTO "instituciones" VALUES(9,'Asamblea Nacional del Ecuador','Central y Control Ciudadano','https://www.asambleanacional.gob.ec','Función Legislativa, repositorio masivo de leyes, proyectos y fiscalización ciudadana.');
INSERT INTO "instituciones" VALUES(10,'Consejo de Participación Ciudadana y Control Social (CPCCS)','Central y Control Ciudadano','https://www.cpccs.gob.ec','Organismo de control social, rendición de cuentas y participación de veedurías ciudadanas.');
INSERT INTO "instituciones" VALUES(11,'Contraloría General del Estado','Organismos de Control y Regulación','https://www.contraloria.gob.ec','Órgano técnico superior de control de los recursos públicos y declaraciones patrimoniales.');
INSERT INTO "instituciones" VALUES(12,'Gobierno Autónomo Descentralizado de la Provincia de Pichincha','GADs Provinciales','https://www.pichincha.gob.ec','Representación de la gestión vial, productiva y de desarrollo territorial a nivel provincial.');
INSERT INTO "instituciones" VALUES(13,'Municipio del Distrito Metropolitano de Quito','GADs Municipales','https://www.quito.gob.ec','Portal del cantón con mayor densidad poblacional y servicios de tributación urbana y catastro.');
INSERT INTO "instituciones" VALUES(14,'Municipio de Guayaquil','GADs Municipales','https://www.guayaquil.gob.ec','Administración local de alta demanda transaccional, servicios municipales y trámites de ciudad.');
INSERT INTO "instituciones" VALUES(15,'Municipio de Cuenca','GADs Municipales','https://www.cuenca.gob.ec','Gobierno local representativo de la región austral con servicios descentralizados en línea.');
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
INSERT INTO "vistas_muestra" VALUES(1,'SRI-V1',1,'1. Página principal o de bienvenida (Home)','https://www.sri.gob.ec/web/intersri/home',200,'2026-11-19 09:30:00','Auditada (Piloto)','Redirige automáticamente desde https://www.sri.gob.ec. Auditoría automática (Axe, WAVE, Lighthouse 93/100) y manual (teclado, NVDA y control visual 320px/200%) completada en escritorio (PIL-001 a PIL-006).');
INSERT INTO "vistas_muestra" VALUES(2,'SRI-V2',1,'2. Sección de servicios, trámites o catálogo general','https://www.sri.gob.ec/servicios-y-tramites',200,'2026-12-07 09:32:00','Auditada (Piloto)','Auditoría automática (Axe DevTools, WAVE: 0 Errors / 5 Contrast Errors / 124 Alerts / AIM Score 8.3/10, Lighthouse Desktop 92/100) y manual (teclado y NVDA) completada en escritorio (PIL-007 a PIL-010).');
INSERT INTO "vistas_muestra" VALUES(3,'SRI-V3',1,'3. Repositorio de datos tabulares o transparencia',NULL,NULL,NULL,'Pendiente','Seleccionar vista con tablas, datos abiertos o transparencia');
INSERT INTO "vistas_muestra" VALUES(4,'SRI-V4',1,'4. Flujo interactivo de consulta pública o formulario','https://srienlinea.sri.gob.ec/sri-en-linea/inicio/NAT',200,'2026-11-19 09:46:00','En prueba (Piloto)','Vista seleccionada para la prueba piloto (SRI en Línea - Personas Naturales). Nota: Verificar delimitación de subdominio/interfaz pública inicial.');
INSERT INTO "vistas_muestra" VALUES(5,'SRI-V5',1,'5. Componente aleatorio / dinámicos o contacto',NULL,NULL,NULL,'Pendiente','Muestreo aleatorio simple del segundo nivel o vista dinámica/contacto');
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
DELETE FROM "sqlite_sequence";
INSERT INTO "sqlite_sequence" VALUES('vistas_muestra',5);
INSERT INTO "sqlite_sequence" VALUES('ejecuciones_evaluacion',2);
INSERT INTO "sqlite_sequence" VALUES('evaluaciones_criterio',110);
INSERT INTO "sqlite_sequence" VALUES('hallazgos',10);
COMMIT;
