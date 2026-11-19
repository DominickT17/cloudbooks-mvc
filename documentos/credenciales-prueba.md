# CREDENCIALES DE PRUEBA — SOLO PARA DEMOSTRACIÓN ACADÉMICA

El inicializador automático crea estas cuentas solamente en Development. El SQL de entrega también las incluye para reconstruir la demostración. Son exclusivamente académicas y no deben usarse en producción.

La cuenta institucional incluye un perfil ficticio de demostración para probar solicitudes y cotizaciones. No representa datos reales.

Contraseña de todas las cuentas: `CloudBooksDemo2026!`

Accede desde `/Cuenta/Ingresar`. Los cinco perfiles de la guía incluyen un visitante anónimo y cuatro roles autenticados; las cinco cuentas siguientes incluyen dos administradores. Los correos y los perfiles de cliente y asesor son ficticios; los nombres de los administradores corresponden a los integrantes del equipo.

| Nombre | Cuenta | Rol | Recorrido y límite principal |
| --- | --- | --- | --- |
| Visitante | Sin cuenta ni contraseña | Anónimo | `/Catalogo` y `/Carrito`; debe iniciar sesión para finalizar una compra o solicitar cotización. |
| Dóminick Ricardo Cifuentes Tomás | `admin.dominick@cloudbooks.local` | Administrador | `/Administracion`: pedidos, métricas y catálogo; las cuentas administrativas están protegidas en la gestión de roles. |
| Yeisson Alexander Poroj Toc | `admin.yeisson@cloudbooks.local` | Administrador | `/Administracion`: las mismas funciones administrativas. |
| Andrea Morales | `asesor@cloudbooks.local` | AsesorVentas | `/Asesor`: solicitudes asignadas y emisión de cotizaciones; no accede a Administración. |
| María López | `cliente@cloudbooks.local` | ClienteMinorista | `/Catalogo`, `/Carrito` y `/Pedidos`; no accede a Administración ni a las solicitudes comerciales institucionales. |
| Carlos Méndez | `institucion@cloudbooks.local` | ClienteInstitucional | `/Solicitudes` y `/Cotizaciones`: solicitar y responder cotizaciones; no accede a Administración. |

La cuenta institucional inicial ya dispone del rol y perfil «Biblioteca Horizonte». Una cuenta minorista nueva solicita acceso en `/Instituciones/Solicitar`; un administrador debe aprobarla antes de que obtenga el rol institucional. La cuenta de demostración no necesita repetir esa aprobación. Los datos iniciales se crean automáticamente solo en Development; el SQL los incluye explícitamente mediante hashes compatibles con Identity, por lo que también debe reservarse para una base académica aislada.

## Tarjetas ficticias

Tarjetas ficticias de demostración. No utilizar información bancaria real. El simulador de tarjeta se habilita únicamente en Development y no se conecta a bancos. Usa una fecha futura en formato MM/AA y un CVV ficticio de tres o cuatro dígitos.

| Número ficticio | Resultado |
| --- | --- |
| `4000 0000 0000 0002` | Autorizada |
| `4000 0000 0000 0010` | Fondos insuficientes |
| `4000 0000 0000 0028` | Rechazada |
| `4000 0000 0000 0036` | Bloqueada |

Una fecha anterior al mes actual simula una tarjeta vencida. No se almacena el número completo ni el CVV; el pedido conserva solo los últimos cuatro dígitos cuando el pago simulado se autoriza.
