# Deja Git y el cluster en v1 para repetir la demo
Set-Location (Split-Path $PSScriptRoot)
.\scripts\release.ps1 canary v1
.\scripts\release.ps1 bluegreen v1
kubectl delete rollout delyc-api-canary delyc-api-bluegreen -n delyc-demo --ignore-not-found --wait=true
"Ahora en Argo CD: Refresh y Sync en delyc-canary y delyc-bluegreen"
