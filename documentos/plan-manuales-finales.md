# Plan de manuales y presentación

La sección 5 del PDF docente exige un documento en raíz con arquitectura, estructura MVC, instalación y credenciales; no exige expresamente manuales independientes. El README es la base de esa entrega. Este documento propone trabajo posterior y no reemplaza la verificación ni constituye un manual completo.

| Material | Objetivo y público | Contenido propuesto y material disponible | Falta y capturas recomendadas | Prioridad / exigencia |
| --- | --- | --- | --- | --- |
| Manual técnico | Mantenimiento y defensa; desarrolladores y evaluadores. | Requisitos, tecnologías, arquitectura, carpetas, datos, instalación, EF/SQL, Identity, roles, seguridad, pruebas, operación y mantenimiento. Base: README, [arquitectura](arquitectura.md), [modelo](modelo-datos.md), [correo](correo-transaccional.md) y [evidencias QA](evidencias-qa-integral.md). | Diagramas revisados, decisiones y límites, solución de problemas reproducida y capturas reales de estructura, migraciones y comprobaciones. Ampliar con diagnóstico, modelo y mantenimiento, enlazando al README en vez de copiar instalación. | Alta como apoyo; manual separado recomendado. |
| Manual de usuario | Guiar a visitantes y personal comercial/administrativo por perfil. | Recorridos por rol usando [credenciales](credenciales-prueba.md), [flujo institucional](flujo-institucional.md) y [guía de demostración](guia-demostracion.md). | Capturas actuales de catálogo, carrito, pago ficticio, pedidos, solicitudes, asesor, cotización y tablero; ensayar cada paso y documentar mensajes y permisos. | Alta para uso; recomendado. |
| Instalación independiente | Preparar entorno local para evaluadores. | El README contiene pasos para ambas alternativas; las instrucciones de presentación describen una base concreta de ese equipo. | Una prueba por una persona en un equipo limpio; capturas de SQL y consola solo si facilitan el diagnóstico. Crear documento separado únicamente si se solicita o el README resulta insuficiente. | Instalación paso a paso exigida; manual separado no exigido. |
| Guion de Arquitectura | Presentación técnica ante jurado, 10 minutos. | [Guion final](guion-demostracion-final.md), [instrucciones](instrucciones-presentacion.md) y checklist. | Cronometrar, ensayar transiciones y respaldo, verificar credenciales, datos y vigencia de cotizaciones. Capturas de arquitectura y de recorridos como respaldo. | Alta; demostración de 10 minutos exigida. |
| Guion CITEIN | Presentar una experiencia de feria en hasta 4 minutos, según contexto facilitado por el equipo. | [Demo CITEIN](demo-citein-2026.md) incluye guion aproximado de dos minutos y preparación de red. | Verificar convocatoria y límite exacto, tablet física, red, monitor y ensayo; capturas reales de tablet y monitor. | Complementario; no sustituye exposición del curso. |

## Recorridos que debe cubrir el manual de usuario

1. **Visitante:** inicio, catálogo, búsqueda, filtros y ficha; puede usar carrito de sesión, pero debe autenticarse para confirmar.
2. **Minorista:** registro e ingreso; agregar y ajustar carrito; simular pago; consultar pedidos y comprobante cuando corresponda; solicitar condición institucional.
3. **Institucional:** la cuenta inicial ya está aprobada; una nueva comienza como minorista y requiere aprobación administrativa. Crear solicitud comercial, consultar cotización y aceptarla o rechazarla.
4. **Asesor:** abrir solicitudes asignadas, revisarlas y emitir cotización; la respuesta de aceptación o rechazo corresponde al cliente institucional.
5. **Administrador:** aprobar solicitudes institucionales, gestionar usuarios y roles, catálogo, inventario, pedidos, métricas y parámetros; las cuentas administradoras están protegidas frente a cambios de rol en la interfaz.

Fuentes para contrastar antes de escribir: `CuentaController`, `CatalogoController`, `CarritoController`, `PedidosController`, `InstitucionesController`, `SolicitudesController`, `AsesorController`, `CotizacionesController` y controladores `Administracion*`. Las capturas deben reflejar estados reales, en particular pedidos en revisión y perfiles pendientes.

## Estructura académica y formatos

Proponer portada con institución, curso, docente, integrantes y fecha; índice; introducción y objetivos; alcance y requisitos; secciones numeradas; procedimientos con pasos y resultados esperados; diagramas o capturas reales con títulos; referencias y conclusiones técnicas cuando aporten valor. Para LaTeX/PDF posterior, usar imágenes legibles, pies y referencias cruzadas, sin reproducir secretos ni datos reales. Un manual técnico puede ampliar diagnóstico y mantenimiento; el manual de usuario debe concentrarse en acciones y resultados de cada perfil.

## Estructura de los ensayos

- **Curso, 10 minutos:** problema y objetivos (1); arquitectura MVC y datos (2); catálogo/carrito/descuentos y pedido (3); roles, solicitud y cotización (2); administración, pruebas y cierre (2). Es una propuesta de reparto, no una duración ya ensayada.
- **CITEIN, hasta 4 minutos:** contexto y montaje (30 s); compra de tablet (90 s); monitor y contraste de pedido/stock (60 s); límites y cierre (60 s). Ajustar tras comprobar la convocatoria y ensayar el guion existente.
