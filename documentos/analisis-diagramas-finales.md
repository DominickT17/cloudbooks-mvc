# Análisis de diagramas para la entrega

Este documento es una especificación para decidir y elaborar después; no constituye un diagrama final. La sección 5 del PDF docente exige un diagrama de arquitectura y estructura de carpetas MVC en el documento raíz. No exige expresamente los otros cuatro diagramas. El árbol del README documenta las carpetas. Hay diagramas Mermaid previos en [arquitectura](arquitectura.md) y [modelo de datos](modelo-datos.md); deben revisarse para decidir su reutilización y no se modificaron aquí.

## 1. Arquitectura de sistemas — obligatorio; primer lugar

- **Objetivo:** explicar el recorrido HTTP y la separación MVC e infraestructura.
- **Contenido y conexiones:** navegador → ASP.NET Core (`Controllers/CatalogoController`, `PedidosController`) → servicios (`ServicioCatalogo`, `ServicioPedidos`, `ServicioDescuentos`) y modelos → `Datos/ContextoAplicacion`/EF Core → SQL Server. El controlador entrega modelos a `Views/*.cshtml`; Razor devuelve HTML al navegador. `Identity` participa en autenticación y autorización y persiste mediante EF. `ServicioPdfCotizaciones` y `ServicioComprobantePedido` utilizan QuestPDF; `ServicioNotificaciones`, `CorreosPendientes` y `ProcesadorCorreos` gestionan avisos y cola, con proveedor simulado por defecto y Resend opcional. Chart.js opera en el navegador.
- **Notación/herramienta:** diagrama de contenedores/componentes inspirado en C4, elaborado en Draw.io; etiquetar protocolo y dirección de cada interacción. Hoja A4 horizontal o A3 horizontal si requiere etiquetas más grandes.
- **Evitar:** presentar SQL Server como el modelo MVC, dibujar la vista consultando directamente la base, prometer envío real de correo o representar servicios opcionales como servidores independientes ya desplegados. Revisar el esquema previo antes de sustituirlo.
- **Fuentes:** `Program.cs`, `Datos/ContextoAplicacion.cs`, controladores, servicios y [arquitectura](arquitectura.md).

## 2. Estructura de carpetas MVC — estructura exigida; segundo lugar

- **Objetivo:** localizar responsabilidades sin dibujar dependencias que no existen.
- **Contenido y relación:** árbol de `src/CloudBooks.Web/Controllers`, `Modelos`, `ModelosVista`, `Servicios`, `Datos/Migraciones`, `Views` y `wwwroot`, además de `pruebas`, `base-datos`, `documentos` y `scripts` en raíz. El README ya incluye una representación textual suficiente como punto de partida; no es obligatorio producir un gráfico separado.
- **Notación/herramienta:** árbol de directorios en Markdown o Draw.io; A4 vertical. Evitar traducir `Modelos` a una carpeta inexistente `Models` o incluir archivos generados `bin/obj`.

## 3. Entidad-relación — recomendado; tercer lugar

- **Objetivo:** explicar integridad y cardinalidades del dominio y de Identity.
- **Entidades:** `AspNetUsers`, `AspNetRoles`, `AspNetUserRoles`, `Libros`, `Autores`, `AutorLibro`, `Categorias`, `Editoriales`, `Carritos`, `DetallesCarrito`, `Pedidos`, `DetallesPedido`, `SolicitudesInstitucionales`, `PerfilesInstitucionales`, `SolicitudesCotizacion`, `Cotizaciones` y `DetallesCotizacion`.
- **Relaciones:** usuario–rol muchos a muchos vía Identity; libro–autor muchos a muchos vía `AutorLibro`; cada libro referencia una categoría y una editorial; usuario–carrito y usuario–perfil institucional son únicos cuando existen; carrito y pedido tienen detalles que referencian libros; solicitud de cotización referencia cliente, perfil y asesor opcional; una cotización como máximo por solicitud, con detalles. La solicitud institucional tiene índice único filtrado para una pendiente por usuario. Verificar obligatoriedad, claves y cardinalidades exactas contra migraciones y `ContextoAplicacion`, no deducir mínimos de la interfaz.
- **Notación/herramienta:** pata de cuervo en Draw.io o DrawDB, A3 horizontal; si es ilegible, separar Identity y dominio en vistas relacionadas. No confundir la solicitud de perfil institucional con la solicitud comercial ni representar borrados físicos donde existen restricciones.

## 4. Secuencia de compra — recomendado; cuarto lugar

- **Objetivo:** explicar validación y persistencia de un pedido.
- **Participantes y mensajes:** cliente → vista del carrito/confirmación → `PedidosController.Crear` → `SimuladorTarjeta` cuando corresponda → `ServicioPedidos.CrearAsync` → EF/`ContextoAplicacion` → SQL Server; respuesta al controlador y vista de detalle. Incluir rechazo del pago, comprobación de disponibilidad, cálculo de descuentos e impuesto, transacción y estados aprobado/en revisión. Una compra en revisión no descuenta stock hasta su aprobación; un rechazo conserva el carrito.
- **Notación/herramienta:** UML de secuencia en PlantUML o Draw.io, A3 horizontal con fragmentos `alt`. Evitar afirmar que toda compra se aprueba o descuenta inventario inmediatamente y que la tarjeta se procesa por un banco. Fuentes: `PedidosController`, `ServicioPedidos`, `ServicioCarrito`, `ServicioDescuentos`.

## 5. Actividades comerciales — recomendado; quinto lugar

- **Objetivo:** comunicar las decisiones visibles del flujo normal.
- **Contenido y relaciones:** catálogo → selección → carrito → autenticación → confirmar → pago simulado → decisión autorizado/rechazado → validación de inventario y reglas → pedido aprobado o en revisión → revisión administrativa cuando aplique → descuento físico al aprobar o cancelación según estado. El ebook no consume inventario físico. Conservar el orden preciso del código al dibujarlo.
- **Notación/herramienta:** UML de actividades con carriles cliente/sistema/administrador, Draw.io, A4 o A3 vertical. Evitar asumir pago real, aprobación automática en todos los casos o confundir la aprobación institucional con la del pedido. Fuente: `ServicioPedidos.cs` y `PedidosController.cs`.

## 6. Despliegue — recomendado; sexto lugar

- **Objetivo:** distinguir instalación local y montaje especial de feria.
- **Nodos y conexiones:** en instalación general, navegador local → aplicación ASP.NET Core → SQL Server Express local; en CITEIN, tablet y computadora administrativa → Wi-Fi privado → única instancia ASP.NET Core → base `CloudBooks_CITEIN_2026` en el equipo servidor. Otra computadora puede mostrar el catálogo; las sesiones de cada navegador son independientes.
- **Notación/herramienta:** UML de despliegue en Draw.io, dos escenarios claramente rotulados en A4 horizontal. No presentar la red privada como despliegue público ni afirmar que ya se probó la tablet física. Consultar [demo CITEIN](demo-citein-2026.md) para direcciones, límites y comprobaciones pendientes.
