# Informe de entregables de Arquitectura de Sistemas

**Fecha de verificación:** 19 de noviembre de 2026. **Fuente docente:** `Proyecto Final Arquitectura de Sistemas.pdf`, páginas 1–6, consultado directamente en la carpeta Descargas; sección 5 para los entregables y sección 6 para la rúbrica. La sección 2 exige equipos de tres; este equipo tiene dos integrantes, Dóminick y Yeisson. La aceptación de esa diferencia por la docente no se ha verificado.

## Alcance y auditoría

Rama `feature/entregables-finales-arquitectura`, creada desde `feature/demo-citein-2026` en `c638125c9384bad515d37ed16eeae1b61f89ffbc`. El árbol estaba limpio al iniciar. Se revisaron README, SQL, arquitectura, modelo de datos, credenciales, instrucciones, guiones, checklist, guía CITEIN, inicializador, proyectos, migraciones, contexto, modelos, controladores y servicios relevantes. El repositorio remoto se comprobó público. No se hicieron cambios en `main`, lógica comercial ni bases de trabajo.

El README anterior ya incluía tecnologías, ambos métodos de base, resumen MVC, roles, reglas y enlaces. Se amplió con autores y datos académicos, logo existente, guía PowerShell, árbol real, separación entre instalación y feria, funciones, pruebas y estado del diagrama. La documentación previa sobre la base de presentación y la feria describe escenarios y fechas específicos: debe comprobarse antes de usarla para una exposición futura.

Se actualizaron `README.md`, `base-datos/CloudBooks.sql` y `documentos/credenciales-prueba.md`; se añadieron `base-datos/verificar-entrega.sql`, `documentos/analisis-diagramas-finales.md`, `documentos/plan-manuales-finales.md` y este informe. Los diagramas previos no se modificaron y no se produjeron diagramas ni manuales completos.

## SQL y comprobaciones

El SQL previo ya contenía DDL, Identity y diez libros ficticios; se añadieron las migraciones `ComprobanteCorreo` y `LogoCorreo` generadas por EF para completar las 19 de la rama. Las seis obras reales de CITEIN permanecen en su semilla separada para preservar el alcance de feria. No se crearon usuarios adicionales. El SQL académico conserva hashes existentes, no contraseñas en texto plano en la base.

En SQL Server Express local se creó una base vacía nueva `CloudBooks_QA_Entregables_20261119` y se ejecutó el script con `sqlcmd -b -I -f 65001`. Consultas SQL posteriores obtuvieron **10 libros, 5 usuarios, 4 roles autenticados, 4 categorías, 6 autores, 3 editoriales y 19 migraciones**. Hay 5 libros de tapa blanda, 3 de tapa dura y 2 ebooks. No hubo ISBN duplicados ni libros sin categoría, editorial o autor; `DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS` no informó infracciones, y no se encontraron claves foráneas ni restricciones CHECK deshabilitadas o no confiables. SQL Server mostró advertencias sobre la longitud máxima teórica de tres índices compuestos de Identity.

`dotnet ef database update` sobre la base del script indicó que no había migraciones pendientes. En una segunda base nueva `CloudBooks_QA_EF_Entregables_20261119` se aplicaron las migraciones desde cero y se inició la aplicación en Development: el inicializador creó 10 libros, 5 usuarios y 4 roles; el catálogo respondió HTTP 200. La comparación de nombres, tipos, longitud, precisión, escala y nulabilidad de columnas entre ambas bases no encontró diferencias. Esta comparación no constituye una comparación exhaustiva de cada definición de índice o restricción.

En la aplicación conectada a la base del script se probaron inicio de sesión y ruta permitida para ambas cuentas administradoras (`/Administracion`), asesor (`/Asesor`), minorista (`/Pedidos`) e institucional (`/Solicitudes`). Las tres cuentas no administrativas fueron redirigidas a acceso denegado al solicitar `/Administracion`. Las contraseñas fueron verificadas por Identity en el inicio real; Visitante es anónimo. La cuenta institucional inicial ya tiene perfil y rol; una nueva requiere aprobación.

Las dos bases de QA se dejaron en la instancia local para respetar la instrucción de no ejecutar limpieza destructiva sin autorización. No se ejecutó `DROP DATABASE`, restauración ni cambio en bases existentes. Las consultas reproducibles están en [verificar-entrega.sql](../base-datos/verificar-entrega.sql); el inicio de sesión requiere comprobación en la aplicación.

## Diagramas y manuales

El [análisis de diagramas](analisis-diagramas-finales.md) propone arquitectura y estructura de carpetas como entrega exigida, y entidad-relación, secuencia, actividades y despliegue como complementos. El documento raíz aún necesita un diagrama de arquitectura final acordado; el esquema previo en [arquitectura](arquitectura.md) existe, pero no se ha aprobado como diagrama definitivo de la entrega.

El [plan de manuales](plan-manuales-finales.md) recomienda un manual técnico y uno de usuario si aportan detalle, reutilizar el README como guía de instalación y mantener separados el guion académico de 10 minutos y el de CITEIN. No se redactaron manuales completos.

## Matriz frente a la sección 5

| Requisito | Estado | Evidencia o pendiente |
| --- | --- | --- |
| Código fuente en repositorio público | Cumplido | Visibilidad pública consultada en GitHub; la rama de entrega debe estar publicada para que se vea fuera del equipo. |
| SQL DDL y DML | Cumplido | Script reconstruido en SQL Server aislado con historial EF y semilla. |
| Al menos 10 libros categorizados | Cumplido | 10 libros, con relaciones de categoría y autor comprobadas. |
| Al menos 5 usuarios con roles | Cumplido | Cinco cuentas; cuatro roles autenticados y visitante anónimo, como describe el propio PDF. |
| Diagrama de arquitectura en documento raíz | Pendiente | Existe un esquema previo en otro archivo; falta acordar y colocar el diagrama final en el documento raíz. |
| Estructura MVC | Cumplido | Árbol resumido en README. |
| Instalación y ejecución local | Cumplido | README con alternativas SQL y EF probadas en este equipo; prueba independiente en un equipo limpio pendiente. |
| Credenciales para cinco perfiles | Cumplido | Tabla en README y detalle en guía; se validaron cinco cuentas y visitante anónimo. |
| Demostración técnica de 10 minutos | Parcial | Existe guion, falta ensayo presencial cronometrado y presentación ante jurado. |

Esta matriz cubre entregables, no certifica por sí sola todos los requisitos funcionales ni la puntuación de la rúbrica. En particular, no se midió en esta revisión el tiempo de respuesta de todas las páginas bajo la condición de menos de dos segundos del PDF.

## Pruebas y riesgos

`dotnet restore` y `dotnet build CloudBooks.sln --no-restore` finalizaron; compilación con 0 errores y 1 advertencia **NU1903**: `Microsoft.AspNetCore.WebUtilities` 10.0.12, dependencia de pruebas, tiene aviso de gravedad alta [GHSA-x33c-w48q-qrgc](https://github.com/advisories/GHSA-x33c-w48q-qrgc). Se recomienda revisar y actualizar por separado, con pruebas de regresión; no se alteraron dependencias en esta tarea.

`dotnet test CloudBooks.sln --no-build --no-restore`: **100 aprobadas, 17 omitidas, 0 fallidas, 117 en total**. Las omitidas abarcan recorridos y concurrencia con SQL, cola de correos SQL y envío real de Resend; las pruebas HTTP puntuales de credenciales descritas arriba no sustituyen toda esa suite. No se activó Resend ni se enviaron correos externos. Quedan pendientes el ensayo humano, el diagrama final y la comprobación de dispositivos/red de CITEIN descrita en su guía.
