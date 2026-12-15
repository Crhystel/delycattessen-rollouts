function pods { kubectl get pods -n delyc-demo -o "custom-columns=POD:.metadata.name,IMAGEN:.spec.containers[0].image,LISTO:.status.containerStatuses[0].ready,ESTADO:.status.phase" }
function trafico { param($p=8090,$n=20,$d=250) .\scripts\traffic.ps1 -Url "http://localhost:$p/api/version/" -N $n -DelayMs $d }
function esperar { param($r,$fase) $i=0; do { Start-Sleep 2; $f = kubectl get rollout $r -n delyc-demo -o jsonpath="{.status.phase}" 2>$null; $i++ } until ($f -eq $fase -or $i -gt 90); "$r -> $f" }
