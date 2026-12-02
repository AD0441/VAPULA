# Avance de 0.2 · organización del flujo

1 de diciembre de 2026, America/Santiago. Primera entrega de desarrollo seleccionada a partir de la revisión solicitada con craft-anything.

## Referencias estudiadas

Se revisaron fuentes y documentación de repositorios públicos con herramientas de código. Las elecciones de producto y la implementación Swift que siguen pertenecen a VAPULA.

| Referencia identificada | Evidencia observada | Aplicación en VAPULA |
| --- | --- | --- |
| Orange Canvas, revisión `b6fd382d87c20974b34d6adb202e22c24574d180` | El editor ofrece acciones de renombrar, duplicar, deshacer y rehacer. Las órdenes de renombrado conservan los títulos anterior y nuevo. | Acciones accesibles en el lienzo, la lista y el menú Flujo, con historial reversible durante la sesión. [Editor](https://github.com/biolab/orange-canvas-core/blob/b6fd382d87c20974b34d6adb202e22c24574d180/orangecanvas/document/schemeedit.py), [órdenes](https://github.com/biolab/orange-canvas-core/blob/b6fd382d87c20974b34d6adb202e22c24574d180/orangecanvas/document/commands.py). |
| Warp, revisión `b2ab8e62639f73a7e02e1443e26326c89d4e8553` | La documentación presenta cadenas de transformaciones y una operación de ordenación configurable. | Elegir el sentido de la ordenación y conservarlo al volver al inspector y recuperar borradores. [Pasos](https://github.com/pixelspark/warp/blob/b2ab8e62639f73a7e02e1443e26326c89d4e8553/Docs/docs/steps.md). |

Orange Canvas distribuye su código bajo GPLv3 y Warp declara MIT para WarpCore/WarpConduit y GPLv2 para su aplicación. La entrega implementa estas interacciones con los modelos existentes de VAPULA. [Licencia de Orange Canvas](https://github.com/biolab/orange-canvas-core/blob/b6fd382d87c20974b34d6adb202e22c24574d180/LICENSE.txt), [componentes de Warp](https://github.com/pixelspark/warp/blob/b2ab8e62639f73a7e02e1443e26326c89d4e8553/README.md#license).

## Comportamiento y decisiones

| Antes | Después | Condición de comprobación |
| --- | --- | --- |
| Las cajas reciben nombres derivados del tipo de operación. Ejecutarlas vuelve a generar ese nombre. | Un nombre personalizado persiste separado del nombre automático y acompaña a la caja al ejecutar y reabrir. Vaciar el campo recupera el nombre automático. | Compatibilidad con manifiestos anteriores, Unicode y persistencia. |
| El flujo carece de notas por caja. | Notas de hasta 2000 caracteres, editables desde el inspector y los menús. | Guardado y reapertura del proyecto. Las notas describen la caja dentro del flujo. |
| Repetir una configuración exige crear otra caja y configurar sus opciones. | Duplicar copia configuración aplicada, notas y entradas, con identidad nueva. Una fuente duplicada referencia la misma versión inmutable. Los demás pasos quedan pendientes y generan sus propias salidas al ejecutar. | Resultados independientes, entradas originales intactas, límite de 500 cajas y colocación próxima sin solapamiento. |
| Existe deshacer con un máximo de 60 cambios. | Deshacer y rehacer mantienen ese límite durante la sesión. Una edición nueva después de deshacer sustituye la continuación anterior. | Secuencias de edición, duplicado, deshacer, rehacer y cambio de proyecto. |
| La preparación fuerza orden ascendente y descarta el sentido guardado al cargar la operación. | El inspector ofrece ascendente/descendente, recupera la opción ejecutada y conserva los borradores. | Orden descendente real con ausentes al final y reapertura. |

## Comprobación

- La [CI del código](https://github.com/AD0441/VAPULA/actions/runs/46792145759) pasó las pruebas optimizadas, la construcción de la app y la verificación de firma/dependencias sobre el commit `b74b354`.
- Pasaron 90 funciones Swift Testing en 19 suites, con configuración release. La ejecución incluye recuperación con cuatro SIGKILL, las referencias estadísticas anteriores y nueve funciones nuevas para esta entrega. [Salida](evidence/test-craft-02-release.txt).
- La aceptación de integración contrastó solicitudes de histograma con variable Y residual y de dispersión con el motor, y creó una ordenación descendente con ausentes al final, duplicó un análisis con resultados independientes y reabrió nombres/notas sin alterar el CSV original.
- Se verificaron firma ad hoc y coincidencia de los 38 archivos de la build instalada en `/Applications/VAPULA.app`, con versión 0.2.0 y build 6d2. [Registro técnico](evidence/craft-02-validation.json).
- El primer paquete generado en el Escritorio recibió atributos FinderInfo de la carpeta sincronizada. Se preparó una copia sin esos atributos fuera del Escritorio, se verificó y se instaló.
- La build 6d2 se inició desde Aplicaciones y abrió el proyecto sintético, con su reserva de escritura y base de datos observadas.
- El autor respondió «funciona» tras abrir 6d2 y recibir el recorrido de nombres/notas, duplicado y deshacer/rehacer. Después de identificar como pendiente el control de ordenación ascendente/descendente, respondió «funcioa». Se registran ambas confirmaciones funcionales con su contexto.
- La herramienta visual encontró un fallo al preparar su sandbox por una raíz de trabajo enlazada. La comprobación de las acciones anteriores se basa en la prueba manual del autor.

FLU-08 conserva el estado parcial por la selección múltiple pendiente de alcance. EDT-04 se registra como implementado tras la confirmación del control de ordenación, junto a las pruebas de integración y la agregación disponible. El registro de desarrollo complementa los cierres fechados de las releases anteriores.

La [versión preliminar 0.2.0-dev.2](https://github.com/AD0441/VAPULA/releases/tag/v0.2.0-dev.2) publica la misma build 6d2. El ZIP y su suma se descargaron de GitHub y se cotejaron con los 38 archivos de la app instalada. [Notas de distribución](RELEASE-0.2.0-dev.2.md).

## Alcance pendiente

La selección múltiple de cajas conserva su condición de propuesta dentro de FLU-08. El resto del alcance de 0.2 se mantiene en REQUIREMENTS.md y STATUS.md. El cierre global requiere sus comprobaciones de informes, accesibilidad, idiomas, rendimiento y compatibilidad.
