# VAPULA 0.2.0-dev.3 · Ayuda en español e inglés

Actualización preliminar hacia 0.2, con build interna **0.2.0 (6d3)**.

- Ayuda nativa sin conexión desde **Ayuda → Ayuda de VAPULA** (⌘?) y los botones **?** del encabezado, inspector, importación e informes.
- 17 temas por idioma: primeros pasos, tareas, glosario, problemas frecuentes y datos/requisitos. La ayuda sigue **Ajustes → Idioma**.
- Búsqueda con o sin tildes, enlaces entre temas e índice de apartados en páginas largas.
- CSV sintético guardable para practicar importación, descriptivos y tratamiento de ausentes.
- Nombres de controles resueltos con el catálogo de la app y corrección del aviso de intervalos de gráficos.

**Validación local:** 93 pruebas optimizadas en 20 suites, equivalencia de idiomas/enlaces y recorrido sintético importar → analizar → imputar → exportar PDF/Markdown → reabrir. La app 6d3 está instalada, su ayuda visible fue confirmada por el autor y sus 41 archivos y firma estricta ad hoc se verificaron. [Detalle y pendientes](HELP-2026-12-16.md).

**Publicación comprobada:** [CI satisfactoria](https://github.com/AD0441/VAPULA/actions/runs/49881202676) sobre `6615af2`; ZIP descargado públicamente, suma SHA-256, firma estricta ad hoc y 41 archivos coincidentes con la app instalada. [Integridad](evidence/bundle-integrity-0.2.0-dev.3.json). `SHA256SUMS.txt` se publica junto al ZIP. No se presenta como entrega final 0.2.0.

Distribución para Apple Silicon; destino mínimo macOS 14 y comprobación local en macOS 27.3. Developer ID/notarización, otros equipos y las verificaciones visuales pendientes conservan su alcance. [Estado](STATUS.md).
