
Write-Host "Bienvenido al sistema de registro de equipos de TRIADA SPORT"

try {
    $equipo = Read-Host "Introduce el nombre del equipo"
    $empleado = Read-Host "Introduce el nombre del empleado"
    $departamento = Read-Host "Introduce el departamento (Administración, Comercial o Logística)"

    if ($equipo.Trim() -eq "" -or $empleado.Trim() -eq "") {
        throw "El nombre del equipo y del empleado no pueden estar vacíos."
    }

    if ($departamento -ne "Administración" -and $departamento -ne "Comercial" -and $departamento -ne "Logística") {
        throw "El departamento introducido no es válido."
    }

    $ram = [decimal](Read-Host "Introduce la cantidad de memoria RAM en GB")

    if ($ram -le 0) {
        throw "La cantidad de memoria RAM debe ser mayor que cero."
    }

    if ($ram -lt 8) {
        $estado = "El equipo tiene poca memoria RAM."
    } elseif ($ram -le 16) {
        $estado = "Memoria RAM adecuada."
    } else {
        $estado = "El equipo dispone de una cantidad elevada de memoria RAM."
    }

    Write-Host ""
    Write-Host "REGISTRO DE EQUIPO - TRIADA SPORT"
    Write-Host "Nombre del equipo: $equipo"
    Write-Host "Empleado responsable: $empleado"
    Write-Host "Departamento: $departamento"
    Write-Host "Memoria RAM: $ram GB"
    Write-Host "Estado de memoria: $estado"
} catch {
    Write-Host "Error: $_"
}
