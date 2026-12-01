# EventPass - Configuracion del nodo Manager

$ErrorActionPreference = "Stop"

Write-Host "Configurando Docker Swarm Manager"

$estado = docker info --format '{{.Swarm.LocalNodeState}}'

if ($LASTEXITCODE -ne 0) {
    throw "Docker no esta disponible."
}

if ($estado -eq "inactive") {
    $ip = Read-Host "Ingrese la IP del Manager"
    docker swarm init --advertise-addr $ip

    if ($LASTEXITCODE -ne 0) {
        throw "No se pudo inicializar Swarm."
    }
}
elseif ($estado -eq "active") {
    Write-Host "Swarm ya se encuentra activo"
}
else {
    throw "Estado de Swarm no valido."
}

$manager = docker info --format '{{.Swarm.ControlAvailable}}'

if ($manager -ne "true") {
    throw "Este nodo no es un Manager."
}

Write-Host "Nodos del cluster:"
docker node ls

Write-Host "Servicios disponibles:"
docker service ls