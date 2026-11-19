# CloudBooks

![Logo de CloudBooks](src/CloudBooks.Web/wwwroot/imagenes/marca/cloudbooks.png)

**Universidad Mesoamericana, sede Quetzaltenango · Facultad de Ingeniería**
**Curso:** Arquitectura de Sistemas · **Docente:** MBA Ing. Andrea Cáceres
**Integrantes:** Dóminick Ricardo Cifuentes Tomás (202408077) y Yeisson Alexander Poroj Toc (202408068).

CloudBooks es una plataforma web editorial multicanal para explorar un catálogo, simular compras y administrar inventario, pedidos y cotizaciones institucionales. Su objetivo es centralizar esos procesos y mantener las reglas comerciales y la persistencia separadas de la presentación. Es un proyecto académico: no procesa dinero real ni emite facturas fiscales.

La operación editorial involucra clientes individuales, instituciones y personal comercial con necesidades diferentes. CloudBooks reúne sus recorridos en una aplicación y aplica permisos por perfil. MVC facilita localizar las responsabilidades de presentación, coordinación y negocio y probarlas por separado.

## Tecnologías

| Tecnología | Uso en el proyecto |
| --- | --- |
| .NET 10, C# y ASP.NET Core MVC | Ejecución web, controladores y servicios. |
| Razor, HTML, CSS, JavaScript y Bootstrap | Vistas, diseño adaptable e interacción. |
| Entity Framework Core y SQL Server Express | Mapeo, migraciones y persistencia relacional. |
| ASP.NET Core Identity | Cuentas, contraseñas procesadas y roles. |
| QuestPDF | Cotizaciones y comprobantes de pedidos autorizados. |
| Chart.js | Gráficas administrativas, biblioteca local. |
| Resend | Proveedor opcional de correo; por defecto el envío es simulado. |

## Arquitectura MVC

CloudBooks es un monolito web. El **modelo**, en sentido arquitectónico, comprende entidades como `Modelos/Libro.cs`, reglas como `Servicios/ServicioDescuentos.cs` y acceso a datos mediante `Datos/ContextoAplicacion.cs`. Las **vistas** Razor, por ejemplo `Views/Catalogo/Index.cshtml`, generan HTML y utilizan CSS y JavaScript. Los **controladores**, como `Controllers/CatalogoController.cs` y `PedidosController.cs`, reciben solicitudes, comprueban autorizaciones cuando corresponde y coordinan servicios y respuestas. SQL Server es infraestructura de persistencia, no una capa del patrón MVC. Identity administra autenticación y roles; QuestPDF y el proveedor de correo son servicios complementarios.

El diagrama de arquitectura requerido para el documento raíz está **pendiente de elaboración y revisión**. Hay un esquema previo en [arquitectura](documentos/arquitectura.md); su adecuación a la entrega se estudia en [análisis de diagramas](documentos/analisis-diagramas-finales.md).

## Estructura

```text
CloudBooks.sln
src/CloudBooks.Web/
  Controllers/   Controladores y autorización HTTP
  Modelos/       Entidades y estados del dominio
  ModelosVista/  Datos y validaciones para las vistas
  Servicios/     Operaciones y reglas comerciales
  Datos/         Contexto, inicializador y migraciones
  Views/         Vistas Razor
  wwwroot/       Imágenes, estilos, scripts y bibliotecas locales
pruebas/         Pruebas automatizadas y recorridos auxiliares
base-datos/      SQL de entrega y consultas de comprobación
documentos/      Arquitectura, guías y evidencias
scripts/         Herramientas para escenarios específicos
```

## Requisitos previos

- Windows con PowerShell, entorno comprobado para esta guía; SDK de .NET 10 (`dotnet --version`).
- SQL Server Express accesible; la guía usa `.\SQLEXPRESS` y autenticación integrada de Windows. El usuario necesita permisos para crear la base y su esquema. Ajusta servidor y autenticación si tu instalación es distinta.
- Git para clonar y acceso a NuGet para restaurar paquetes y la herramienta local de EF.
- Para el método SQL: `sqlcmd` con soporte de `-f 65001`; puede utilizarse SQL Server Management Studio como herramienta opcional para inspección. Un editor como Visual Studio o VS Code es opcional.

## Instalación y ejecución local

Los comandos siguientes son para PowerShell desde la raíz del repositorio. Usan una **base académica nueva** llamada `CloudBooks_Entrega`, independiente de cualquier base existente. Cambia el nombre en todos los comandos si ya existe; nunca sobrescribas datos de trabajo.

1. Obtén el proyecto y entra en él:

   ```powershell
   git clone https://github.com/DominickT17/cloudbooks-mvc.git
   Set-Location cloudbooks-mvc
   # Selecciona la rama de entrega si todavía no es la rama predeterminada:
   git switch feature/entregables-finales-arquitectura
   dotnet --version
   ```

2. Verifica que SQL Server Express esté iniciado, que puedes conectar y que la base elegida no exista. El segundo comando necesita `sqlcmd`:

   ```powershell
   Get-Service -Name 'MSSQL$SQLEXPRESS'
   sqlcmd -S '.\SQLEXPRESS' -E -b -Q "SELECT @@SERVERNAME; SELECT name FROM sys.databases WHERE name = N'CloudBooks_Entrega';"
   ```

   Si el servicio está detenido, inícialo desde Servicios de Windows o con `Start-Service -Name 'MSSQL$SQLEXPRESS'` en una consola con permisos. Si la consulta devuelve esa base, utiliza otro nombre nuevo.

3. En la misma terminal configura Development, conexión y correo simulado. Son variables de esta sesión; no necesitas editar archivos versionados ni guardar contraseñas reales:

   ```powershell
   $env:ASPNETCORE_ENVIRONMENT = 'Development'
   $env:ConnectionStrings__DefaultConnection = 'Server=.\SQLEXPRESS;Database=CloudBooks_Entrega;Trusted_Connection=True;TrustServerCertificate=True'
   $env:Correo__Proveedor = 'Simulado'
   $env:CiteinDemo__Enabled = 'false'
   dotnet restore CloudBooks.sln
   dotnet tool restore
   ```

4. Prepara la base con **una sola** de estas alternativas:

   **A. Migraciones EF Core.** EF crea la base si no existe y aplica el esquema; el primer arranque en Development crea las cuentas y el catálogo académico. El usuario SQL necesita permisos de creación.

   ```powershell
   dotnet ef database update --project src/CloudBooks.Web
   ```

   **B. Script SQL.** Crea primero una base vacía y ejecuta una sola vez el script, que incluye esquema, historial y datos. `-b` detiene `sqlcmd` ante errores; `-I` activa identificadores entre comillas. No ejecutes el script en una base creada por EF ni lo repitas en la misma base.

   ```powershell
   sqlcmd -S '.\SQLEXPRESS' -E -b -Q "CREATE DATABASE [CloudBooks_Entrega];"
   sqlcmd -S '.\SQLEXPRESS' -d CloudBooks_Entrega -E -b -I -f 65001 -i base-datos/CloudBooks.sql
   ```

   Si cambiaste instancia o nombre, modifica la cadena y ambos comandos. Si una ejecución falla, detente e investiga antes de continuar: el script usa varios lotes y una base parcialmente creada no es una base vacía. SQL Server puede advertir sobre longitudes máximas teóricas de índices de Identity.

5. Compila y ejecuta, manteniendo la terminal abierta:

   ```powershell
   dotnet build CloudBooks.sln
   dotnet run --no-build --no-launch-profile --project src/CloudBooks.Web --urls http://127.0.0.1:5199
   ```

   Abre `http://127.0.0.1:5199/`. Si el puerto está ocupado, utiliza otro libre. Inicia sesión desde `/Cuenta/Ingresar` con una cuenta de la tabla siguiente; visita el catálogo y prueba el carrito, los pedidos o el módulo permitido por el rol. Para una compra usa únicamente los datos ficticios indicados en la guía de credenciales. Detén el servidor con **Ctrl+C**.

La semilla general contiene diez obras ficticias. Los seis títulos reales de la feria se mantienen en una preparación separada y no se agregan a esta base. Para comprobar la base recién creada, ejecuta `sqlcmd -S '.\SQLEXPRESS' -d CloudBooks_Entrega -E -b -i base-datos/verificar-entrega.sql` tras el primer arranque si elegiste migraciones. Las consultas son de lectura; para validar inicio de sesión hay que utilizar la aplicación.

## Accesos académicos

La contraseña de las cinco cuentas autenticadas es `CloudBooksDemo2026!`. Son datos de demostración para Development; no se deben usar en producción. La cuenta institucional ya tiene perfil de demostración; una cuenta minorista nueva debe solicitar y recibir aprobación administrativa para ser institucional.

| Perfil | Cuenta |
| --- | --- |
| Visitante | Anónimo; sin cuenta ni contraseña. |
| Cliente minorista | `cliente@cloudbooks.local` |
| Cliente institucional | `institucion@cloudbooks.local` |
| Asesor de ventas | `asesor@cloudbooks.local` |
| Administrador | `admin.dominick@cloudbooks.local` y `admin.yeisson@cloudbooks.local` |

Las rutas, capacidades y restricciones están en [credenciales de prueba](documentos/credenciales-prueba.md).

## Funcionalidades

- Catálogo, ficha, búsqueda y filtros; carrito de visitante en sesión y carrito persistente de usuario.
- Compras y transferencias simuladas; descuentos por volumen e institucionales e IVA configurable. Las reglas y umbrales se describen en [arquitectura](documentos/arquitectura.md) y [guía de demostración](documentos/guia-demostracion.md).
- Control de inventario y revisión administrativa de pedidos con alertas; aprobación y descuento de existencias bajo transacción.
- Roles, cuentas, catálogo, parámetros, pedidos y métricas administrativas. Las ventas del tablero cuentan pedidos aprobados y enviados.
- Solicitud de cuenta institucional, aprobación, solicitudes comerciales, asignación de asesores, cotizaciones y respuesta del cliente.
- Cotización PDF y comprobante de pedido aprobado o enviado; avisos locales y cola de correo simulado. La integración opcional de correo se explica en [correo transaccional](documentos/correo-transaccional.md).

## Pruebas

```powershell
dotnet build CloudBooks.sln
dotnet test CloudBooks.sln
```

Las pruebas ordinarias usan principalmente SQLite aislado; algunas pruebas de SQL Server y envío real se omiten sin su configuración explícita. Ejecutar la suite no sustituye la comprobación SQL ni la demostración presencial. Las pruebas de correo real requieren autorización y configuración separada; no son necesarias para la instalación académica.

## Demostración presencial

La exposición académica prevista dura **10 minutos**: consulta el [guion final](documentos/guion-demostracion-final.md) y las [instrucciones de presentación](documentos/instrucciones-presentacion.md). Para CITEIN existe una experiencia especial: tablet y computadora administrativa acceden por Wi-Fi privado a una misma aplicación ASP.NET Core y base SQL Server; su preparación y límites están en [demo CITEIN](documentos/demo-citein-2026.md). Es independiente de la instalación local general.

## Documentación complementaria

- [Arquitectura](documentos/arquitectura.md) y [modelo de datos](documentos/modelo-datos.md).
- [Guía de demostración](documentos/guia-demostracion.md) y [flujo institucional](documentos/flujo-institucional.md).
- [Análisis de diagramas](documentos/analisis-diagramas-finales.md) y [plan de manuales](documentos/plan-manuales-finales.md): propuestas, no diagramas ni manuales terminados.
- [Checklist de entrega](documentos/checklist-entrega-final.md) y [estado de los entregables actuales](documentos/informe-entregables-arquitectura.md).
