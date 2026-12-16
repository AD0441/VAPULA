# Ayuda de VAPULA

Generado desde los recursos integrados. Edita Help-es.json / Help-en.json y ejecuta script/export_help.py.

[English](en.md)

## Primeros pasos

- [Obtener tu primer resultado](#first-result)
- [Orientarte y cambiar el idioma](#orientation)

## Cómo se usa

- [Crear un proyecto e importar datos](#import)
- [Revisar y buscar en los datos](#inspect)
- [Construir y ejecutar un flujo](#workflow)
- [Filtrar, convertir y preparar columnas](#prepare)
- [Corregir celdas y añadir o retirar datos](#edit)
- [Tratar valores ausentes](#missing)
- [Revisar calidad y consultar evidencia](#quality)
- [Elegir y ejecutar un análisis](#analyze)
- [Crear y personalizar un gráfico](#charts)
- [Exportar un informe](#reports)
- [Exportar datos y respaldar el proyecto](#export-data)

## Glosario

- [Glosario de datos y estadísticas](#glossary)

## Problemas frecuentes

- [Resolver problemas frecuentes](#troubleshooting)

## Datos y requisitos

- [Formatos, requisitos y límites](#requirements)
- [Dónde se guardan los datos y cómo trabajar sin conexión](#storage)

<a id="first-result"></a>

## Obtener tu primer resultado

Importa seis observaciones sintéticas y calcula una media. No necesitas conocer el proyecto ni escribir código.

[CSV de demostración](../../Sources/VapulaCore/Resources/vapula-help-example.csv)

<a id="first-result-purpose"></a>

### Para qué sirve VAPULA

VAPULA permite importar tablas, revisar problemas, preparar versiones de datos, ejecutar pruebas estadísticas y crear gráficos e informes. El flujo de cajas muestra cómo se obtuvo cada salida. Todo el cálculo se realiza en tu Mac.

Abre esta guía desde el menú de macOS Ayuda → «Ayuda de VAPULA» (⌘?). El botón ? del encabezado abre Primeros pasos y el del inspector abre la tarea actual. Usa «Buscar en la ayuda» (⌘F) o «Glosario» para reconocer términos. El nombre del menú del sistema puede ser Help si macOS está en inglés. Escribe un término, pulsa Intro para abrir la primera coincidencia o selecciona otro tema de la lista. «En esta página» despliega los apartados de las páginas largas.

Esta es una versión preliminar 0.2. Las funciones descritas están disponibles; los límites y las verificaciones pendientes se detallan en Datos y requisitos.

<a id="first-result-example"></a>

### Ejemplo: seis filas, un valor ausente

Guarda el archivo con «Guardar datos de ejemplo…». Elige una carpeta fácil de encontrar, por ejemplo Documentos. El CSV usa coma como separador y punto decimal; el campo x de la fila id=3 está vacío. Las cifras no tienen unidades físicas.

```csv
id,group,x,y
1,A,2,3
2,A,4,5
3,A,,7
4,B,6,9
5,B,8,11
6,B,10,13
```

<a id="first-result-steps"></a>

### Del archivo al resultado

1. En la ventana principal, pulsa «Nuevo proyecto…» (⌘N). En el diálogo «Crear proyecto VAPULA», guarda un proyecto llamado Primer resultado.vapula en una carpeta local. Los botones del diálogo siguen el idioma de macOS.

2. Elige «Importar datos…» (⌘I) y abre vapula-help-example.csv desde la carpeta que elegiste.

3. En «Importar datos», deja «Delimitador» en «Automático», «Decimal» en «Punto» y «Cabeceras» activado. Deja «Todo como texto» desactivado. Pulsa «Actualizar vista previa» y verifica cuatro columnas: id, group, x, y. Pulsa «Importar».

4. Selecciona la caja de datos importada y pulsa «Analizar» en la barra. En «Inspector», elige «Descriptiva» en «Prueba» y x en «Variable X». Pulsa «Ejecutar paso».

5. Abre la pestaña «Resultado» en la vista inferior. Verifica 5 observaciones válidas, 1 excluida, «Media» = 6, «Mediana» = 6 y «Desviación estándar muestral» ≈ 3,162278. La pantalla puede usar punto decimal: 3.162278.

<a id="first-result-result"></a>

### Qué quedó guardado

El proyecto contiene la fuente incorporada, su versión original y el resultado con sus parámetros y procedencia. Las operaciones completadas se guardan automáticamente dentro de Primer resultado.vapula. No se crea un informe externo hasta que lo exportes.

### Temas relacionados

- [Completar el valor ausente](#missing)

- [Exportar un informe](#reports)

- [Interpretar la media y la desviación estándar](#glossary-dispersion)

<a id="orientation"></a>

## Orientarte y cambiar el idioma

Reconoce la biblioteca, el lienzo, el inspector y la vista previa.

<a id="orientation-panes"></a>

### Las cuatro áreas de trabajo

- «Biblioteca», a la izquierda: contiene «Pasos del flujo», «Fuentes» e «Historial». Permite seleccionar una caja o una versión previa.

- El lienzo central muestra cajas y conexiones. Seleccionar una caja determina qué se configura y qué salida se consulta.

- «Inspector», a la derecha: permite configurar la caja seleccionada. El botón ? abre la guía de esa operación.

- «Vista previa», abajo: contiene «Datos», «Resultado», «Gráfico» e «Informe». Selecciona la pestaña adecuada para la salida.

<a id="orientation-settings"></a>

### Cambiar idioma y apariencia

1. Abre «Ajustes» con el engranaje o ⌘,. En «Idioma», elige «Español» o «English». La ayuda cambia junto con la interfaz; no es necesario reiniciar.

2. En «Apariencia», elige «Sistema», «Claro» u «Oscuro».

3. Si falta un panel, usa el menú «Paneles»: «Biblioteca» (⌥⌘1), «Vista previa» (⌥⌘2) o «Inspector» (⌥⌘3).

<a id="orientation-language"></a>

### Etiquetas que conservan otro idioma

La guía conserva las etiquetas visibles. Condiciones como equal y tipos como DOUBLE aparecen así en ambos idiomas. Los nombres de columnas, cajas y archivos son datos del usuario y no se traducen. Algunos textos de informes y errores técnicos todavía pueden aparecer en español. Los menús y diálogos del sistema siguen el idioma de macOS.

### Temas relacionados

- [Construir y ejecutar un flujo](#workflow)

- [Qué significa una caja o versión](#glossary-workflow)

<a id="import"></a>

## Crear un proyecto e importar datos

Punto de partida: un archivo CSV, TSV o Parquet y una carpeta local con espacio disponible.

<a id="import-import-steps"></a>

### Importar una tabla

1. Crea un proyecto con «Nuevo proyecto…» (⌘N), o abre un paquete con «Abrir proyecto…» (⌘O). El paquete usa la extensión .vapula.

2. Usa «Importar datos…» (⌘I) y selecciona un archivo. También puedes arrastrar un archivo a la ventana con un proyecto abierto.

3. Revisa «Delimitador», «Decimal», «Cabeceras» y «Todo como texto». Para un CSV regional típico usa «Punto y coma» y decimal «Coma». La opción de fecha acepta formatos como %d/%m/%Y para 31/12/2026. Estas opciones de texto no reinterpretan el esquema de Parquet.

4. Pulsa «Actualizar vista previa» tras cambiar opciones. Se muestran hasta 20 filas y los tipos detectados. Revisa que las columnas estén separadas y que los números sean numéricos.

5. Pulsa «Importar» y espera el término de la operación. Selecciona la caja importada y abre «Datos». Usa «Calcular perfil completo» en el inspector para revisar toda la versión.

<a id="import-import-result"></a>

### Resultado y ubicación

Los datos quedan incorporados en la base de Primer resultado.vapula, o del proyecto que elegiste. El archivo de origen no cambia y no es necesario conservar su ruta para reabrir el proyecto. No se guarda una segunda copia literal del CSV original dentro del paquete.

### Temas relacionados

- [La importación falla o queda una sola columna](#troubleshooting-import-fails)

- [Formatos y límites](#requirements)

<a id="inspect"></a>

## Revisar y buscar en los datos

Punto de partida: una caja de datos o una versión de preparación ejecutada.

<a id="inspect-inspect-steps"></a>

### Consultar una versión

1. Selecciona la caja y abre «Datos». Cada página muestra hasta 100 filas; «Anterior» y «Siguiente» recorren las coincidencias.

2. Escribe en «Buscar» y pulsa Intro o el botón de lupa. La búsqueda consulta todas las columnas de la versión. Para volver a ver todo, vacía el campo y vuelve a buscar.

3. Pulsa una cabecera para ordenar la vista. Esta ordenación de consulta no crea una versión. Para conservar el orden en el flujo usa «Preparar» → «Ordenar».

4. En una caja de datos, pulsa «Calcular perfil completo» en el inspector; también está disponible «Datos» → «Calcular perfil» en la barra de menús. Abre el nombre de una columna para ver válidos, ausentes, distintos, centro y extremos cuando correspondan.

<a id="inspect-inspect-result"></a>

### Cómo interpretar lo que ves

La página y la búsqueda muestran una vista de consulta. No reducen los datos usados por una caja de análisis: para analizar solo ciertas filas crea antes una versión filtrada. El perfil se calcula sobre la versión completa, no solo sobre las 100 filas visibles.

### Temas relacionados

- [Crear una versión filtrada u ordenada](#prepare)

- [Entender el perfil](#glossary-profile)

<a id="workflow"></a>

## Construir y ejecutar un flujo

Punto de partida: al menos una caja de datos importada.

<a id="workflow-workflow-steps"></a>

### Añadir, conectar y ejecutar cajas

1. Selecciona la caja que suministrará la entrada. Pulsa «Preparar», «Ausentes», «Calidad», «Analizar» o «Gráfico» en la barra, o usa el botón + de la caja para elegir un paso compatible.

2. Revisa la entrada en el inspector. «Cambiar entrada…» ofrece cajas compatibles sin arrastrar conexiones. También puedes conectar los puertos del lienzo. Una caja de informe acepta salidas de análisis, calidad y gráficos; no recibe una tabla directamente.

3. Completa las opciones y usa el botón de la tarea, como «Crear versión», «Ejecutar paso» o «Actualizar gráfico». «Ejecutar paso seleccionado» (⌘Intro) ejecuta la caja seleccionada y sus dependencias; «Ejecutar pasos pendientes» (⌘R) procesa los pasos pendientes del flujo.

4. Comprueba «Resultado disponible» y la pestaña de salida. Si cambias una entrada, sus descendientes requieren una nueva ejecución. Una salida anterior puede seguir visible mientras la caja está pendiente.

<a id="workflow-organization"></a>

### Organizar, duplicar y recuperar cambios

- Arrastra el cuerpo de una caja para moverla. «Ajustar al lienzo» (⌘0) vuelve a encuadrar el flujo. La lista «Pasos del flujo» permite seleccionar sin usar el lienzo; ⌥⌘↑ y ⌥⌘↓ recorren pasos.

- «Flujo» → «Nombre y notas…» permite escribir «Nombre personalizado» y «Notas». Usa «Guardar detalles». Un nombre vacío recupera el título automático; se admiten 180 caracteres de nombre y 2.000 de notas.

- «Duplicar caja» (⌘D) copia opciones aplicadas, notas y conexiones de entrada. Una fuente duplicada usa la misma versión física. Las demás copias empiezan pendientes y generan sus propias salidas. Los borradores sin aplicar no se copian.

- «Deshacer cambio del flujo» (⌘Z) y «Rehacer cambio del flujo» (⇧⌘Z) restauran hasta 60 cambios del grafo durante la sesión. No borran versiones físicas ni resultados guardados. Abrir o cerrar un proyecto reinicia este historial.

- «Retirar rama» retira la caja y sus descendientes del flujo. Los datos y resultados guardados siguen en el historial. «Guardar flujo» (⌘S) guarda la organización del grafo; las operaciones completadas se guardan automáticamente.

### Temas relacionados

- [Una caja no tiene entrada o muestra una salida anterior](#troubleshooting-pending)

- [Borradores y versiones](#glossary-draft)

<a id="prepare"></a>

## Filtrar, convertir y preparar columnas

Punto de partida: selecciona la caja de datos que quieres transformar. Cada operación crea una versión nueva.

<a id="prepare-prepare-steps"></a>

### Crear una transformación

1. Pulsa «Preparar» y revisa la entrada. En «Operación», elige la transformación; selecciona la «Columna» cuando corresponda.

2. Completa sus campos según la lista siguiente. Para números en campos de parámetros, usa punto decimal, por ejemplo 2.5.

3. Pulsa «Crear versión». Revisa las filas y columnas en «Datos» y conecta los análisis a esta nueva caja. La entrada permanece disponible en «Historial».

<a id="prepare-operations"></a>

### Opciones disponibles

- «Filtrar»: define «Condición» y «Valor». Las opciones conservan estas etiquetas: equal = igual; notEqual = distinto; greater = mayor; less = menor; contains = contiene texto; isNull = es NULL, sin campo Valor. Ejemplo: x greater 5 conserva x=6,8,10 del CSV de ayuda.

- «Seleccionar columnas»: marca las columnas que deseas conservar. Para retirar una columna, deja de seleccionarla y crea la versión.

- «Renombrar»: escribe «Nuevo nombre». Evita nombres vacíos o repetidos.

- «Cambiar tipo»: elige VARCHAR (texto), DOUBLE (número decimal), BIGINT (entero) o DATE (fecha). Revisa los recuentos de nuevos NULL y NULL previos y los ejemplos no convertibles antes de aplicar. La pérdida de valores requiere confirmación; la vista previa no detecta todos los redondeos.

- «Columna derivada»: elige add, subtract, multiply o divide en «Aritmética», una constante numérica finita y «Nuevo nombre». Permite una columna con una constante; no admite fórmulas arbitrarias.

- «Ordenar»: elige «Ascendente» o «Descendente» en «Sentido». Los ausentes quedan al final.

- «Agrupar y agregar»: define «Agrupar por», la columna y «Agregación»: count, mean, sum, minimum o maximum. La salida tiene una fila por grupo; no conserva cada observación individual.

### Temas relacionados

- [Tipos y conversión](#glossary-types)

- [Aparecen nuevos NULL al convertir](#troubleshooting-cast)

<a id="edit"></a>

## Corregir celdas y añadir o retirar datos

Punto de partida: selecciona una versión y abre la pestaña Datos.

<a id="edit-edit-steps"></a>

### Editar sin alterar el origen

1. Para corregir una celda, haz doble clic en ella. También puedes seleccionar una sola fila y usar «Editar» → «Corregir una celda…». Elige «Columna», escribe «Nuevo valor» o activa «Dejar como NULL» y pulsa «Crear versión».

2. Para añadir una fila, usa «Editar» → «Añadir fila…». Completa los campos. Con «Campos vacíos como NULL» activado, los campos vacíos se guardan como ausentes. Pulsa «Crear versión».

3. Para añadir una columna, usa «Editar» → «Añadir columna…». Completa «Nombre de columna» y «Tipo». Elige «Inicializar como NULL» o un «Valor inicial» compatible y crea la versión.

4. Para retirar filas, selecciónalas en la tabla —usa ⌘ para selección discontinua— y elige «Editar» → «Retirar filas seleccionadas…». Revisa el número de filas y pulsa «Crear versión». Para retirar columnas usa «Preparar» → «Seleccionar columnas».

<a id="edit-edit-result"></a>

### Comprobar la corrección

La caja de corrección y la versión nueva deben mostrar el valor o el recuento esperado. Las filas se identifican dentro de la versión incluso después de buscar u ordenar. Si existe una columna llamada rowid, renómbrala antes de editar. Puedes volver a la entrada desde «Historial».

### Temas relacionados

- [Resolver varios ausentes de una vez](#missing)

- [Versiones inmutables](#glossary-workflow)

<a id="missing"></a>

## Tratar valores ausentes

Punto de partida: una caja de datos con valores NULL, texto vacío o números no finitos.

<a id="missing-missing-steps"></a>

### Completar o retirar ausentes

1. Selecciona la caja de entrada y pulsa «Ausentes». Marca únicamente las columnas que deseas tratar. «Solo numéricas» está en el menú de columnas.

2. En «Qué valores tratar», decide si activar «Incluir texto vacío o con espacios» e «Incluir NaN e infinitos». NULL siempre cuenta como ausente.

3. Elige una «Acción»: «Media», «Mediana», «Moda», «Valor indicado», «Retirar filas afectadas» o «Retirar columnas afectadas». Media y mediana requieren columnas numéricas. Para Valor indicado, completa «Valor de reemplazo».

4. Espera el recuento de «Impacto antes de aplicar». Revisa celdas y filas afectadas. Pulsa «Aplicar y crear versión».

5. Con el CSV de ayuda original, marca solo x y elige «Media». Debe afectarse una celda de seis filas. Analiza x desde la caja nueva: n=6, media=6, ninguna excluida y desviación estándar muestral ≈2,828427 (2.828427 en pantalla con punto decimal).

<a id="missing-missing-caution"></a>

### Antes de interpretar el resultado

La imputación rellena datos usando valores observados; no recupera la medición perdida. Puede reducir la dispersión y cambiar asociaciones. VAPULA conserva advertencias en análisis posteriores, pero no ajusta estadísticamente esa incertidumbre. Media y mediana convierten la salida a DOUBLE; enteros muy grandes pueden perder precisión.

Una columna completamente ausente no tiene media, mediana ni moda observada. Elige un valor justificado o retírala. Si hay empate de moda, se usa el menor valor observado según el tipo. Retirar filas elimina cualquier fila afectada en las columnas seleccionadas; retirar columnas elimina las seleccionadas que tengan ausentes.

### Temas relacionados

- [NULL, NaN e imputación](#glossary-missing)

- [Revisar calidad antes de corregir](#quality)

<a id="quality"></a>

## Revisar calidad y consultar evidencia

Punto de partida: una versión de datos que deseas revisar antes de analizar.

<a id="quality-quality-steps"></a>

### Detectar candidatos para revisión

1. Selecciona la entrada y pulsa «Calidad». Revisa las reglas disponibles de ausentes, no finitos, texto vacío y candidatos atípicos IQR.

2. Si corresponde, elige columnas de clave para duplicados o activa un rango con «Mínimo» y «Máximo». Escribe límites numéricos con punto decimal. Revisa el nombre de columna que aparece junto a los límites: el rango se aplica a esa columna.

3. Pulsa «Revisar calidad» y abre «Resultado». Para una regla con filas candidatas, pulsa «Ver evidencia»: se muestran hasta 100 ejemplos.

4. Determina si cada hallazgo representa un error según tu contexto. Realiza correcciones en una nueva caja y vuelve a ejecutar calidad sobre esa salida para comprobar el cambio.

<a id="quality-quality-result"></a>

### Qué se conserva

Los hallazgos quedan guardados en el proyecto con su versión de datos. La detección no modifica la tabla ni confirma un error. Las 100 filas de evidencia son ejemplos; el recuento corresponde a la regla aplicada a la versión. Puedes incluir hallazgos en informes PDF o Markdown. El CSV de resultados no exporta esas filas de evidencia.

### Temas relacionados

- [Interpretar IQR y atípicos](#glossary-outliers)

- [Corregir datos](#edit)

<a id="analyze"></a>

## Elegir y ejecutar un análisis

Punto de partida: una versión revisada y una pregunta estadística definida.

<a id="analyze-analyze-steps"></a>

### Configurar y guardar el resultado

1. Selecciona la entrada y pulsa «Analizar». Elige «Prueba» según la pregunta de la sección siguiente.

2. Selecciona «Variable X» y, cuando se solicite, «Variable Y». Para Chi-cuadrado se muestran «Variable categórica X» y «Variable categórica Y». Para comparar grupos selecciona «Variable de grupo» y, cuando aparezcan, «Grupo A» y «Grupo B» distintos.

3. Para t de una muestra completa «Media de referencia μ0 (punto decimal)». En las pruebas que lo ofrecen, elige «Nivel de significación α» antes de revisar el resultado. Lee los supuestos de la prueba.

4. Pulsa «Ejecutar paso». En «Resultado» comprueba válidos y excluidos, métricas y «Método, supuestos y advertencias». El resultado y su procedencia quedan guardados en el proyecto.

<a id="analyze-methods"></a>

### Qué prueba responde a tu pregunta

- «Descriptiva»: resume una variable numérica con n, media, mediana, cuartiles y dispersión. Es el punto de partida recomendado.

- «t de una muestra»: compara una media con una referencia. «t de muestras pareadas»: compara X−Y medidos en las mismas unidades; usa pares completos.

- «t de Welch · dos grupos»: compara medias de dos grupos independientes sin exigir varianzas iguales. «ANOVA de un factor»: compara dos o más medias con independencia, varianzas comparables y residuales aproximadamente normales. Requiere al menos dos valores finitos por grupo; no identifica qué grupos difieren y no incluye post hoc.

- «U de Mann–Whitney»: compara distribuciones de dos grupos independientes mediante rangos. El p es una aproximación bilateral con correcciones de empates y continuidad; no es un contraste exacto ni equivale siempre a comparar medianas.

- «Chi-cuadrado de independencia»: evalúa asociación entre categorías a partir de recuentos. Revisa frecuencias esperadas bajas; no hay corrección de Yates ni alternativa exacta de Fisher.

- «Correlación de Pearson» mide asociación lineal y «Correlación de Spearman» asociación monótona por rangos. Se informa el coeficiente y n sin p-valor. Asociación no implica causalidad.

- «Regresión lineal simple» ajusta Y = intercepto + pendiente × X. Informa R² y métricas residuales; no incluye regresión múltiple, intervalos de coeficientes ni diagnósticos completos de residuales.

<a id="analyze-interpret"></a>

### Leer resultados con cautela

Un p-valor no mide el tamaño del efecto, la importancia práctica ni la probabilidad de que la hipótesis nula sea verdadera. Revisa magnitud, intervalo cuando exista, unidades, diseño, tamaño de muestra y advertencias. No hay corrección automática por pruebas múltiples. Un error o una métrica indefinida requiere revisar los datos; no se reemplaza por cero.

### Temas relacionados

- [p, α, IC y tamaños de efecto](#glossary-inference)

- [Leer una regresión](#glossary-regression)

- [Límites de filas y grupos](#requirements-limits)

<a id="charts"></a>

## Crear y personalizar un gráfico

Punto de partida: selecciona una versión de datos ejecutada.

<a id="charts-chart-steps"></a>

### Crear la figura

1. Pulsa «Gráfico». En el inspector selecciona «Tipo»: «Histograma», «Barras verticales», «Barras horizontales», «Dispersión», «Línea», «Área», «Boxplot» o «Puntos y tallos». Selecciona «X» y, para dispersión, líneas o área, una «Y» numérica.

2. Pulsa «Actualizar gráfico» y abre «Gráfico» en la vista inferior. Con el CSV de ayuda, un histograma de x usa cinco valores finitos de la entrada original.

3. En «Diseño», selecciona «Paleta» o un color «Personalizado». «Color HEX» acepta seis dígitos, por ejemplo #256A8A. Completa «Título del gráfico» y las etiquetas de los ejes; si se dejan vacías, se generan automáticamente.

4. Ajusta «Mostrar cuadrícula», «Forma», «Tamaño», «Grosor» o «Mostrar puntos» cuando estén disponibles para ese tipo. Para el histograma, ajusta los intervalos entre 5 y 100.

5. Pulsa «Aplicar y actualizar gráfico» para guardar el estilo y recalcular. En este inspector también sirve «Actualizar gráfico». Exporta la figura mediante un informe PDF o Markdown.

<a id="charts-chart-limits"></a>

### Qué representa cada gráfico

- Histograma: intervalos de igual ancho, sin dibujar los vacíos; una variable constante produce un intervalo. Barras y puntos con tallos: frecuencias de hasta las 30 categorías más comunes.

- Dispersión, líneas y área: primeros 2.000 pares completos finitos, sin muestreo aleatorio. Líneas y áreas se ordenan por X. No supongas que representan el conjunto completo.

- Cajas: cuartiles tipo 7 y bigotes en observaciones dentro de 1,5 IQR. Los atípicos se cuentan, pero sus puntos no se dibujan.

- Después de reabrir, el diseño persiste y la figura se regenera al ejecutar su caja. El estilo cambia la presentación, no los datos ni las métricas.

### Temas relacionados

- [Incluir gráficos en un informe](#reports)

- [Un gráfico no aparece o el color no se aplica](#troubleshooting-chart)

- [Intervalos, HEX y bigotes](#glossary-chart)

<a id="reports"></a>

## Exportar un informe

Punto de partida: al menos un análisis, hallazgo de calidad o gráfico ejecutado.

<a id="reports-report-steps"></a>

### Elegir contenido, formato y destino

1. Para un análisis individual, selecciona su caja. Para reunir varias salidas, añade «Informe», marca «Qué salidas incluir» en el inspector y pulsa «Actualizar informe». Solo se pueden conectar análisis, calidad y gráficos.

2. Usa «Datos» → «Exportar informe…» (⌘E). También hay exportación en el resultado o en la pestaña «Informe». Revisa «Qué incluir»: la caja seleccionada, el resultado individual o «Proyecto completo», según el punto de entrada.

3. En «Formato», elige «PDF», «Markdown + imágenes» o «CSV de resultados». Comprueba el recuento de resultados, hallazgos y gráficos, y cualquier gráfico pendiente excluido. Los borradores no se ejecutan al exportar.

4. Pulsa «Elegir destino…». Elige una carpeta y un nombre nuevo. VAPULA protege los archivos existentes incluso si el diálogo del sistema ofrece reemplazarlos. Guarda desde el diálogo del sistema.

5. Abre el archivo en la carpeta elegida. Para el primer ejemplo, confirma que el informe incluya Descriptiva de x, 5 válidos, 1 excluido y media 6. Revisa también la versión de datos, procedencia y advertencias; el idioma del cuerpo puede ser mixto.

<a id="reports-formats"></a>

### Qué incluye cada formato

- PDF: texto seleccionable y gráficos incrustados como PNG. No necesita imágenes externas. Los gráficos son rasterizados; el texto es vectorial.

- Markdown: archivo .md y, si hay gráficos, imágenes PNG asociadas con enlaces relativos. Mueve o comparte el documento y sus imágenes juntos, conservando sus nombres y ubicación relativa.

- CSV de resultados: métricas de análisis ejecutados, con sus claves técnicas. No contiene gráficos, hallazgos ni filas de datos. Para exportar la tabla usa Exportar CSV o Parquet.

- Proyecto completo incluye resultados y hallazgos históricos, además de gráficos listos del flujo. Una caja de informe limita el alcance a sus conexiones. Los perfiles calculados están disponibles en Markdown global; las tablas de perfil en PDF y en cajas de informe están pendientes. Hasta 32 gráficos por informe.

### Temas relacionados

- [Exportar la tabla de datos](#export-data)

- [No puedo guardar o falta contenido](#troubleshooting-export)

- [Entender la procedencia](#glossary-provenance)

<a id="export-data"></a>

## Exportar datos y respaldar el proyecto

Punto de partida: selecciona exactamente la versión que deseas entregar o conservar.

<a id="export-data-export-data-steps"></a>

### Guardar una tabla fuera del proyecto

1. Selecciona la caja o versión y verifica sus filas y columnas en «Datos». Una búsqueda de la tabla no limita esta exportación.

2. En «Datos», usa «Exportar» → «CSV…» o «Parquet…»; también están «Datos» → «Exportar CSV…» y «Exportar Parquet…» en el menú.

3. Elige una carpeta y un nombre nuevo. Abre el archivo generado o impórtalo en un proyecto distinto y comprueba el recuento y los valores. CSV es una tabla de texto; Parquet conserva tipos de columna. Ninguno conserva todo el flujo ni el historial de resultados.

<a id="export-data-backup"></a>

### Respaldar y reabrir todo el trabajo

1. Espera a que termine la operación. Resuelve los borradores cuando se solicite y usa «Guardar flujo» (⌘S). Cierra el proyecto con «Cerrar proyecto» antes de copiarlo o moverlo.

2. En Finder, copia el paquete .vapula completo a tu carpeta de respaldo. No copies solo manifest.json o data.duckdb. No manipules archivos internos de bloqueo o recuperación.

3. Abre la copia mediante «Abrir proyecto…» y verifica versiones, resultados y flujo. Ejecuta las cajas de gráficos para regenerar las figuras. Abre proyectos de esta versión con una VAPULA compatible; los binarios antiguos no entienden todas las operaciones nuevas.

### Temas relacionados

- [Recuperar una sesión interrumpida](#troubleshooting-recovery)

- [Dónde se guardan los datos](#storage)

<a id="glossary"></a>

## Glosario de datos y estadísticas

Busca un término con ⌘F en esta ayuda. Se incluyen equivalentes en inglés y claves que pueden aparecer en CSV o informes.

<a id="glossary-workflow"></a>

### Caja, flujo, entrada y versión / Box, workflow, input, version

Una caja es un paso del lienzo; el flujo es su grafo de conexiones. La entrada es la versión o salida que recibe ese paso. Una versión inmutable es una tabla guardada que no se sobrescribe: cada transformación crea otra. Aparecen en el lienzo, Inspector e Historial. Selecciona la versión correcta antes de interpretar o exportar resultados.

<a id="glossary-draft"></a>

### Borrador, pendiente y salida anterior / Draft, pending, previous output

Un borrador conserva cambios de formulario sin aplicar durante la sesión. Por configurar indica que faltan parámetros; Por ejecutar indica que debe recalcularse. Resultado disponible identifica una salida ejecutada. Estos estados aparecen en el inspector. Una salida anterior visible no representa necesariamente la configuración actual. Un cierre forzado puede perder borradores sin aplicar.

<a id="glossary-types"></a>

### Tipo físico, escala y conversión / Physical type, scale, cast

El tipo físico indica almacenamiento: VARCHAR texto, BIGINT entero, DOUBLE decimal aproximado, DATE fecha. Aparece en la vista previa, perfil y Cambiar tipo. La escala de medición es conceptual (nominal, ordinal o numérica); un código 1/2 no se vuelve continuo por ser entero. Su edición de metadatos aún no está disponible. TRY_CAST intenta convertir y produce NULL si un valor es incompatible; revisa nuevos NULL y posibles cambios de precisión.

<a id="glossary-missing"></a>

### NULL, NaN, infinito e imputación / Missing values and imputation

NULL representa un dato ausente, no cero ni el texto literal "NULL". NaN es un resultado numérico indefinido; ±Inf son infinitos y no son valores finitos. Aparecen en Datos, perfiles y advertencias. La política de ausentes puede incluir además texto vacío o con espacios. Imputar es rellenar un ausente con media, mediana, moda o constante; la incertidumbre de la medición perdida sigue existiendo.

<a id="glossary-profile"></a>

### Perfil, válidos, excluidos y distintos / Profile, valid, excluded, distinct

El perfil resume cada columna sobre la versión completa. n u Observaciones válidas cuenta los valores usados; en una prueba pareada cuenta pares completos. Excluidos son filas que no cumplen los requisitos del análisis, como ausentes o no finitos; en comparaciones de dos grupos pueden quedar fuera otras categorías. Distintos cuenta valores diferentes, no filas. Verifica los recuentos del resultado, no supongas que coinciden con el total de la tabla.

<a id="glossary-center"></a>

### Media, mediana y moda / Mean, median, mode

Media (mean) es la suma dividida por n; mediana (median) es el centro de los valores ordenados; moda (mode) es el valor observado más frecuente. Aparecen en perfiles, Descriptiva y tratamiento de ausentes. En el ejemplo original, x tiene media y mediana 6. Media y mediana usan las unidades de x; la media es sensible a extremos.

<a id="glossary-dispersion"></a>

### Dispersión, DE, varianza, rango y error estándar / Spread, SD, variance, range, SE

Desviación estándar muestral (sample standard deviation, sample_sd, SD o DE) describe la dispersión de observaciones y usa divisor n−1; tiene las unidades de la variable. Varianza muestral (sample_variance) es su cuadrado y tiene unidades al cuadrado. Rango es máximo menos mínimo. Error estándar (standard_error, SE) expresa incertidumbre del estimador, no dispersión de datos. Aparecen en resultados e informes. En el ejemplo original, DE=√10≈3,162278; no debe confundirse con el error estándar.

<a id="glossary-outliers"></a>

### Cuartiles, IQR y atípicos / Quartiles, IQR, outliers

Q1 y Q3 son percentiles 25 y 75 calculados con interpolación tipo 7. IQR=Q3−Q1 cubre la mitad central. La regla de candidatos atípicos marca valores fuera de [Q1−1,5×IQR, Q3+1,5×IQR]. Aparecen en Descriptiva, Calidad y cajas. Un candidato atípico puede ser una observación válida; no lo retires solo por esta marca.

<a id="glossary-inference"></a>

### Hipótesis, p, α e intervalo de confianza / Hypothesis, p, alpha, CI

H0 es la hipótesis de referencia del contraste. p bilateral (p_two_sided) o p del contraste (p_value) cuantifica qué tan incompatibles son los datos con H0 bajo los supuestos; está entre 0 y 1. α es el umbral elegido, como 0,05. p<α se interpreta bajo ese criterio, no como prueba de importancia práctica ni causalidad. No es la probabilidad de que H0 sea verdadera.

IC (CI, confidence interval) aparece como límite inferior y superior (ci_lower, ci_upper), cuando el método lo ofrece. Un IC de 95 % corresponde a un procedimiento con cobertura de 95 % en repeticiones bajo sus supuestos; no asigna una probabilidad al parámetro fijo. Para diferencias, el intervalo conserva las unidades de la variable.

<a id="glossary-tests"></a>

### t, F, χ², U, z y grados de libertad / Test statistics and degrees of freedom

t compara una diferencia con su error estándar; F compara variación entre y dentro de grupos en ANOVA; χ² compara recuentos observados y esperados; U resume rangos entre dos grupos; z corregido estandariza U con ajustes por empates y continuidad. Son estadísticos, no tamaños de efecto. Grados de libertad (gl, df) determina la distribución de referencia; Welch puede producir gl no enteros. Aparecen en Resultado, informes y CSV.

<a id="glossary-difference"></a>

### Diferencia A−B, X−Y y μ0 / Differences and reference mean

Diferencia A−B compara las medias de los grupos en el orden elegido; un valor positivo indica A mayor que B. La t pareada usa diferencias X−Y de las mismas unidades; invertir variables cambia el signo. μ0 es la media de referencia de la t de una muestra, en las mismas unidades de X. Aparecen en parámetros, títulos y resultados. El signo depende del orden, no de que el efecto sea bueno o malo.

<a id="glossary-effects"></a>

### Cohen d, eta cuadrado, V de Cramér y biserial / Effect sizes

Cohen d, d_z y d_av estandarizan diferencias mediante una desviación estándar; no son intercambiables: d_z usa las diferencias pareadas y d_av una escala basada en las varianzas de ambos grupos. No tienen unidades y su signo sigue el orden de comparación. Eta cuadrado (eta_squared) es SS entre / SS total, entre 0 y 1, en ANOVA. V de Cramér (cramers_v), entre 0 y 1, mide asociación categórica sin dirección. La correlación biserial de rangos A−B (rank_biserial_a_minus_b), entre −1 y 1, resume predominio de rangos entre grupos. Aparecen en resultados y CSV; su importancia depende del contexto.

<a id="glossary-anova"></a>

### SS, MS, grupos y media global / ANOVA components

SS o suma de cuadrados mide variación: ss_between entre grupos y ss_within dentro de grupos. MS o cuadrado medio divide cada SS por sus gl; F=ms_between/ms_within. SS y MS tienen unidades de la variable al cuadrado. groups cuenta grupos, grand_mean es la media global ponderada por sus observaciones y minimum_group_n es el menor n de grupo. Aparecen en ANOVA e informes; un F global no dice qué pares difieren.

<a id="glossary-expected"></a>

### Frecuencia esperada, celdas y correcciones / Expected counts and corrections

En Chi-cuadrado, frecuencia esperada es el recuento esperado bajo independencia, no un porcentaje. minimum_expected, expected_below_5, expected_below_1 y expected_below_5_fraction resumen celdas pequeñas; esta última es una fracción entre 0 y 1. rows y columns cuentan categorías, no observaciones. Frecuencias bajas limitan la aproximación. yates_correction=0 indica que no se aplicó Yates. En Mann–Whitney, tie_groups y tied_observations cuentan empates, y continuity_correction documenta el ajuste aplicado al estadístico. Aparecen en métricas y CSV; las correcciones no solucionan un diseño inadecuado.

<a id="glossary-correlation"></a>

### Pearson r y Spearman ρ / Correlation coefficients

r (pearson_r) mide asociación lineal y ρ (spearman_rho) asociación monótona por rangos. Van de −1 a 1 y no tienen unidades. El signo indica dirección; cero no descarta toda relación. Aparecen en Resultado e informes; VAPULA no calcula su p-valor. Una variable constante puede hacer el coeficiente indefinido.

<a id="glossary-regression"></a>

### Pendiente, intercepto, R² y residuales / Regression metrics

Pendiente (slope) indica cuánto cambia Y por una unidad de X: unidades Y/X. Intercepto (intercept) es Y estimada en X=0 y puede quedar fuera del rango observado. R² (r_squared) resume la proporción de variación de Y explicada por esta recta en los datos ajustados; no mide causalidad ni garantiza predicción externa.

Un residual es observado menos ajustado. residual_sum_squares suma sus cuadrados (unidades Y²); residual_sd es la escala residual (unidades Y); slope_se es el error estándar de pendiente (Y/X). Aparecen en Regresión lineal simple y sus informes. Si Y es constante, R² puede no estar definido. No hay aún gráficos completos de diagnóstico ni exportación de todos los residuales.

<a id="glossary-chart"></a>

### Intervalo, frecuencia, bigote, HEX y PNG / Chart terms

Un intervalo o bin agrupa valores del histograma por ancho igual; frecuencia es su número de observaciones o el recuento de una categoría. Los bigotes de cajas llegan a observaciones dentro de 1,5 IQR de los cuartiles; no son necesariamente mínimo y máximo. HEX codifica un color RGB con seis dígitos, por ejemplo #256A8A. PNG es una imagen rasterizada usada en informes. Aparecen en Diseño, figuras y exportación. Cambiar color no cambia métricas; aumentar la figura no recupera detalle ilimitado de un PNG.

<a id="glossary-provenance"></a>

### Procedencia, SHA-256, Markdown y Parquet / Provenance and formats

Procedencia vincula fuentes, versiones, parámetros y resultados para rastrear cómo se produjo una salida. SHA-256 es una huella del archivo importado; permite comparar contenido, no demuestra su validez científica. Markdown (.md) es texto con estructura y enlaces a imágenes. CSV/TSV son tablas de texto separadas por coma/tabulación; Parquet es una tabla binaria con tipos. Aparecen en importación, inspector e informes. Un archivo exportado no sustituye el paquete .vapula para continuar todo el trabajo.

<a id="glossary-design"></a>

### Observación, grupo, variable y pares / Observation, group, variable, pairs

Una observación es una unidad medida, normalmente una fila; una variable es una característica, normalmente una columna. Un grupo es una categoría usada para comparar observaciones. Pares completos tienen X e Y finitos en la misma fila. Aparecen en importación y análisis. En el CSV de ayuda, id identifica seis filas y group separa A/B; la fila 3 no forma un par completo porque falta x. Repetir mediciones de una persona no crea automáticamente observaciones independientes.

<a id="glossary-assumptions"></a>

### Independencia, normalidad y homocedasticidad / Statistical assumptions

Independencia significa que una observación no determina otra según el diseño; no se comprueba solo mirando una tabla. Normalidad aproximada se refiere a la distribución pertinente para la prueba: por ejemplo, diferencias para t pareada y residuales para ANOVA. Homocedasticidad significa dispersión de errores comparable entre niveles o valores ajustados. Son supuestos mostrados en Analizar y en informes; VAPULA los explica, pero no los certifica automáticamente. Su incumplimiento puede cambiar la validez de p e intervalos.

<a id="glossary-ranks"></a>

### Rangos, empates y asociación monótona / Ranks, ties, monotonic association

Un rango es la posición de un valor al ordenar la muestra. Los valores iguales son empates y reciben rangos medios. No es lo mismo que Rango=máximo−mínimo en Descriptiva. Una relación monótona tiende a aumentar o disminuir en un mismo sentido, aunque no sea una recta. Estos conceptos aparecen en Spearman y Mann–Whitney. Muchos empates limitan la información; una correlación alta no demuestra causalidad.

<a id="glossary-duplicates"></a>

### Clave, duplicado, hallazgo y evidencia / Key, duplicate, finding, evidence

Una clave es una columna o combinación elegida para identificar registros. Un duplicado repite esa clave según la regla, pero puede ser válido si la clave no distingue mediciones repetidas. Un hallazgo es un candidato detectado; su evidencia muestra hasta 100 filas para revisión. Aparecen en Calidad y sus informes. Verifica el contexto y la clave antes de retirar datos; la detección no modifica la tabla.

<a id="glossary-metric-keys"></a>

### Claves de métricas en CSV / Metric keys in CSV

Las claves técnicas son estables aunque cambie el idioma: mean, median, minimum, maximum y range son media, mediana, mínimo, máximo y rango; mean_x/mean_y son medias de los pares incluidos; sample_mean es media muestral; n_pairs cuenta pares completos; n_a/n_b y mean_a/mean_b describen los grupos elegidos. mean_difference es la diferencia definida por la prueba y difference_sd es la desviación de diferencias pareadas. reference_mean o hypothesized_mean corresponden a μ0. difference_ci_lower/upper son límites del IC de la diferencia. Aparecen en CSV y, a veces, informes; los alias redundantes pueden omitirse en pantalla. Consulta también las entradas de inferencia, efectos, ANOVA y regresión.

### Temas relacionados

- [Elegir un análisis](#analyze)

- [Exportar resultados con procedencia](#reports)

<a id="troubleshooting"></a>

## Resolver problemas frecuentes

Parte de lo que observas en pantalla. Conserva una copia cerrada del proyecto antes de intentar recuperar datos.

<a id="troubleshooting-import-fails"></a>

### No puedo importar o veo una sola columna

1. Comprueba que el archivo sea CSV, TSV o Parquet y que el texto sea UTF-8. Excel (.xlsx) no se admite: expórtalo primero a CSV o Parquet.

2. En el diálogo de importación ajusta separador, decimal y cabeceras; pulsa «Actualizar vista previa». Para ; y coma decimal usa «Punto y coma» y «Coma». Si persiste una incompatibilidad de tipos, importa «Todo como texto» y convierte después revisando nuevos NULL.

3. Si la ruta contiene * ? [ ] { }, cambia el nombre del archivo o carpeta. Comprueba acceso de lectura y espacio libre para proyecto, versiones y temporales. Reintenta y confirma columnas y recuento tras importar.

<a id="troubleshooting-pending"></a>

### La caja no tiene entrada o muestra un resultado anterior

1. Selecciona la caja y revisa «Por configurar», «Por ejecutar» o «Revisa la configuración». Activa Inspector o Vista previa desde Paneles si no los ves.

2. Si la entrada no está disponible, usa «Ejecutar entrada» o ejecuta la caja anterior. Revisa «Cambiar entrada…» y que la conexión sea compatible.

3. Resuelve los borradores: aplícalos con el botón de la tarea o usa «Descartar este borrador» si no deseas conservarlos. Ejecuta de nuevo y verifica «Resultado disponible» y la salida actualizada.

<a id="troubleshooting-cast"></a>

### Convertí datos y aparecieron NULL o cifras distintas

1. Vuelve a la versión de entrada en «Historial» y revisa valores y tipo. La fuente y las versiones anteriores se conservan.

2. Ajusta el formato al importar o el tipo de destino al convertir. Comprueba nuevos NULL y ejemplos antes de confirmar. La vista previa no detecta todos los cambios por redondeo o precisión de DOUBLE.

3. Crea otra versión y calcula su perfil. Verifica válidos, ausentes y ejemplos esperados; conecta los análisis a la versión corregida.

<a id="troubleshooting-statistics"></a>

### No aparecen variables, el análisis falla o los recuentos no coinciden

1. Si no hay variables numéricas, revisa si importaste Todo como texto. Usa Cambiar tipo a DOUBLE o BIGINT y revisa el impacto. Si una media o correlación es indefinida, comprueba tamaño de muestra, variación y valores finitos.

2. Para comparaciones, elige dos grupos distintos con observaciones suficientes. ANOVA necesita al menos dos observaciones finitas por grupo. Revisa las advertencias de celdas esperadas bajas en Chi-cuadrado.

3. Revisa versión de entrada, pares completos, ausentes y categorías excluidas. Una búsqueda en Datos no filtra el análisis. Si se supera un límite de filas, filtra explícitamente una versión justificada o usa otra herramienta; VAPULA no toma una muestra silenciosa. Ejecuta otra vez y confirma recuentos y advertencias.

<a id="troubleshooting-chart"></a>

### El gráfico falta, no cambia o el color es inválido

1. Selecciona la caja de gráfico y pulsa «Actualizar gráfico». Al reabrir, la configuración persiste, pero las figuras deben regenerarse. Para pares, selecciona X e Y compatibles.

2. Si el botón está desactivado por Color HEX, usa seis dígitos como #256A8A. Un aviso de poco contraste recomienda otro color o paleta; no cambia tu elección automáticamente. Pulsa «Aplicar y actualizar gráfico».

3. Comprueba la figura en su pestaña y el alcance: primeros 2.000 pares o 30 categorías según el tipo. Un conjunto sin valores válidos puede no producir figura.

<a id="troubleshooting-export"></a>

### No puedo guardar o el informe está incompleto

1. Comprueba «Qué incluir» y el formato. Para figuras o hallazgos usa PDF o Markdown; CSV solo contiene métricas de análisis. Ejecuta cajas pendientes y actualiza el informe antes de exportar. El proyecto completo también incluye resultados históricos.

2. Elige un nombre que no exista, una carpeta con permiso de escritura y espacio libre. Si el botón de guardar del diálogo de macOS queda desactivado, vuelve a seleccionar la carpeta; puedes usar ⇧⌘G, escribir la ruta de la carpeta y pulsar Intro.

3. Abre el archivo generado en la carpeta elegida. Si faltan imágenes en Markdown, recupera los PNG asociados y conserva los enlaces relativos. Si falta un perfil en PDF, es una función pendiente: calcula el perfil y usa Markdown de proyecto completo.

<a id="troubleshooting-recovery"></a>

### El proyecto está en uso o se cerró inesperadamente

1. Solo una instancia puede escribir un proyecto. Cierra la otra instancia o su proyecto y vuelve a abrir. No elimines archivos internos de bloqueo, sesión o base de datos.

2. Después de una interrupción, VAPULA verifica la coherencia al reabrir. Si aparece «Sesión interrumpida: proyecto verificado», lee el recuento y continúa desde el último paso completo. Las tablas adicionales sin referencia se conservan.

3. Verifica las versiones y un resultado conocido. Los borradores sin aplicar pueden haberse perdido. Si no se puede abrir por incoherencia o corrupción, conserva el paquete y restaura un respaldo cerrado; la aplicación no repara corrupción física.

<a id="troubleshooting-cancel"></a>

### Cancelar tarda o no puedo cerrar la app

Pulsa «Cancelar» una vez y espera: la consulta síncrona en curso debe terminar antes de descartar trabajo no confirmado. Las fases de progreso no son porcentajes. Los pasos anteriores completados permanecen guardados. Si aparece «Hay una operación en curso», vuelve a la app y espera o cancela; después verifica el último paso completo antes de cerrar.

### Temas relacionados

- [Límites y funciones pendientes](#requirements)

- [Crear un respaldo completo](#export-data-backup)

<a id="requirements"></a>

## Formatos, requisitos y límites

Las funciones descritas no requieren cuenta, Python, R ni servicios en línea.

<a id="requirements-requirements"></a>

### Requisitos y permisos

La compilación publicada es para Apple Silicon y tiene destino mínimo macOS 14. La ejecución en el mínimo y en otro Mac aún requiere validación. Esta distribución preliminar tiene firma ad hoc; la firma Developer ID y notarización están pendientes. Si macOS impide abrirla, verifica su origen y consulta las instrucciones de distribución del repositorio; no desactives las protecciones generales del sistema.

Necesitas lectura de los archivos de entrada y escritura en las carpetas del proyecto y de exportación. Selecciona las ubicaciones en los diálogos nativos y responde a los permisos de archivos que solicite macOS. Las tareas documentadas no requieren cámara, micrófono ni ubicación. Un usuario final no necesita instalar componentes de desarrollo.

<a id="requirements-formats"></a>

### Archivos admitidos

- Entrada: CSV y TSV en UTF-8 con o sin BOM, y Parquet. Separadores de texto: automático, coma, punto y coma, tabulación o barra vertical. Decimal punto o coma; formato de fecha opcional. Excel debe convertirse fuera de VAPULA.

- Proyectos: paquetes .vapula. Salida de datos: CSV o Parquet. Informes: PDF, Markdown con PNG y CSV de métricas. No se ejecutan SQL arbitrario, scripts, nodos de terceros ni complementos.

<a id="requirements-limits"></a>

### Límites que afectan el uso

- Hasta 256 columnas. Las tablas visibles usan páginas de 100 filas; la vista previa de importación muestra hasta 20. Las consultas de perfiles y descriptivos se calculan sobre la versión completa.

- Los análisis que materializan observaciones numéricas en memoria rechazan más de 200.000 filas de entrada, sin muestreo automático. Hasta 100 grupos en materialización agrupada; Chi-cuadrado admite hasta 50 niveles por variable y 2.500 celdas.

- Hasta 500 cajas por flujo; deshacer conserva 60 cambios de la sesión. Retiro de hasta 10.000 filas identificadas por operación; la selección normal se realiza sobre páginas de 100. Evidencia de calidad: hasta 100 ejemplos por hallazgo.

- Dispersión, líneas y área muestran los primeros 2.000 pares; frecuencias hasta 30 categorías; 5–100 intervalos de histograma; hasta 32 gráficos por informe. No equivalen a una muestra representativa.

- DOUBLE usa precisión de coma flotante. Enteros y decimales muy grandes pueden perder resolución en análisis numéricos. Cada versión ocupa espacio adicional; no hay estimador de tamaño ni compactación desde la interfaz.

<a id="requirements-pending-features"></a>

### Estado de la versión preliminar

El lienzo, preparación, edición, ausentes, diez métodos estadísticos, ocho formas de gráfico e informes están implementados con los límites anteriores. No hay regresión múltiple, uniones de tablas, post hoc, corrección por comparaciones múltiples, Mann–Whitney exacto ni Fisher exacto. Los perfiles en PDF y cajas de informe, edición de metadatos, diagnóstico completo de regresión y localización completa de informes siguen pendientes.

La ayuda no certifica una revisión completa de VoiceOver, contraste, todos los tamaños de ventana, datos extremos o todas las versiones de macOS. Las opciones visibles documentadas son funciones incorporadas de esta versión preliminar; no necesitan descargar módulos experimentales adicionales.

### Temas relacionados

- [Privacidad y almacenamiento](#storage)

- [Recuperarse de un problema](#troubleshooting)

<a id="storage"></a>

## Dónde se guardan los datos y cómo trabajar sin conexión

Tu proyecto es el contenedor del trabajo; los informes se guardan solo donde elijas exportarlos.

<a id="storage-storage"></a>

### Datos del proyecto y preferencias

La ubicación del proyecto es la que eliges al crearlo. El paquete .vapula contiene data.duckdb (datos y versiones) y manifest.json (metadatos, flujo y resultados), además de archivos de sesión cuando corresponde. Trátalo como una unidad y ciérralo antes de copiar o mover. Las preferencias de idioma y apariencia se guardan localmente en las preferencias de macOS de VAPULA.

Las fuentes se incorporan a la base y el archivo original no se modifica. Datos de ejemplo e informes se guardan en el destino que selecciones. Los PNG de Markdown deben conservarse junto al documento. Los borradores del inspector y deshacer/rehacer pertenecen a la sesión y no reemplazan un respaldo.

<a id="storage-offline"></a>

### Sin conexión y sin cuenta

Importar archivos locales, preparar, analizar, generar gráficos, exportar y consultar esta ayuda funcionan sin conexión. No hay telemetría, IA en línea ni actualizaciones automáticas. No se solicitan cuentas. Abrir enlaces externos voluntarios, como Ko-fi o GitHub, usa el navegador y puede necesitar Internet. Si eliges una carpeta sincronizada por otro servicio, ese servicio administra la sincronización fuera de VAPULA.

Para trabajo y respaldos, usa copias locales completas. Solo una instancia puede escribir un proyecto. Si deseas compartir resultados sin entregar todos los datos, revisa el alcance del informe antes de exportar; una exportación de proyecto completo puede incluir resultados históricos.

### Temas relacionados

- [Respaldar un proyecto completo](#export-data-backup)

- [Revisar el alcance del informe](#reports)
