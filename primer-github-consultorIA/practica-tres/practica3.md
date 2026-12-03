
# TRIADA SPORT - Registro de equipos

**Consultora:** ConsultorIA-CristoTech  
**Actividad:** 3

[Script de PowerShell](registro-equipos.ps1)

## 1. Variables utilizadas

Para guardar los datos que introduce el usuario hemos utilizado las siguientes variables:

| Variable | Función |
|---|---|
| `$equipo` | Guarda el nombre del equipo. |
| `$empleado` | Guarda el nombre del empleado responsable. |
| `$departamento` | Guarda el departamento al que pertenece. |
| `$ram` | Guarda la cantidad de memoria RAM en GB. |
| `$estado` | Guarda el mensaje correspondiente a la cantidad de RAM. |

## 2. Condiciones implementadas

Primero, mediante `if` comprobamos que el nombre del equipo y del empleado no estén vacíos, que el departamento sea correcto y que la cantidad de RAM sea mayor que cero.

Seguidamente, utilizamos `if`, `elseif` y `else` para mostrar un mensaje dependiendo de la cantidad de memoria RAM introducida.

| Cantidad de RAM | Estado |
|---|---|
| Menos de 8 GB | Poca memoria RAM. |
| Entre 8 y 16 GB | Memoria RAM adecuada. |
| Más de 16 GB | Cantidad elevada de memoria RAM. |

Finalmente, mostramos todos los datos del equipo mediante `Write-Host`.

## 3. Gestión de errores

Para controlar los posibles errores hemos utilizado `try`, `catch` y `throw`.

Dentro de `try` ponemos el código del programa y utilizamos `throw` cuando alguno de los datos no es correcto.

Si se produce un error, `catch` muestra un mensaje indicando qué ha ocurrido. Por ejemplo, si el usuario introduce texto en lugar de un número en la cantidad de RAM.
