# VAPULA 0.2.0-dev.2 · Organización del flujo

Versión preliminar del avance hacia 0.2, con build interna 0.2.0 (6d2).

- Guarda un nombre personalizado y notas por caja, conservados al ejecutar y reabrir.
- Duplica la configuración aplicada y las conexiones de entrada. Las cajas nuevas de procesamiento generan sus propias salidas.
- Rehace cambios del flujo, junto al historial de deshacer de hasta 60 cambios por sesión.
- Elige orden ascendente o descendente y conserva esa opción en el inspector y sus borradores.
- Restaura las vistas previas de gráficos usando la misma configuración normalizada que el motor.

Pasaron 90 pruebas optimizadas en 19 suites y la [CI del código](https://github.com/AD0441/VAPULA/actions/runs/46792145759). El autor confirmó las acciones de nombres/notas, duplicado, deshacer/rehacer y el control de ordenación en la build instalada. [Registro de comprobación](CRAFT-0.2-WORKFLOW.md).

El ZIP contiene la misma app 6d2 instalada y comprobada, con 38 archivos cotejados tras extracción limpia y firma estricta ad hoc verificada. `SHA256SUMS.txt` se publica junto al ZIP. [Integridad del paquete](evidence/bundle-integrity-0.2.0-dev.2.json).

El paquete es para Apple Silicon. El mínimo de compilación es macOS 14 y la ejecución local se comprobó en macOS 27.3. La distribución con Developer ID y notarización, la calificación en otros equipos y los demás requisitos de 0.2 conservan sus pendientes. [Estado y alcance](STATUS.md).
