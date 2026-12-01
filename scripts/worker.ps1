# EventPass - Configuracion del nodo Worker

$ErrorActionPreference = "Stop"

Write-Host "Configurando Docker Swarm Worker"

$estado = docker info --format '{{.Swarm.LocalNodeState}}'

if ($LASTEXITCODE -ne 0) {
    throw "Docker no esta disponible."
}

if ($estado -ne "inactive") {
    throw "Este nodo ya pertenece a un Swarm."
}

$managerIP = Read-Host "Ingrese la IP del Manager"
$token = Read-Host "Ingrese el token Worker"

docker swarm join --token $token "${managerIP}:2377"

if ($LASTEXITCODE -ne 0) {
    throw "No se pudo conectar al Manager."
}

Write-Host "Worker conectado correctamente"

docker info --format '{{.Swarm.LocalNodeState}}'

Remove-Variable token