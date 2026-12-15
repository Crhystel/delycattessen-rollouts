param(
  [Parameter(Mandatory)][ValidateSet('canary','bluegreen')][string]$Estrategia,
  [Parameter(Mandatory)][string]$Tag
)
Set-Location (Split-Path $PSScriptRoot)
$f = "k8s/$Estrategia/rollout.yaml"
$txt = (Get-Content $f -Raw -Encoding UTF8) -replace 'image: delyc-api:\S+', "image: delyc-api:$Tag"
[IO.File]::WriteAllText((Resolve-Path $f).Path, $txt, [Text.UTF8Encoding]::new($false))
if (git status --porcelain -- $f) {
  git add $f
  git commit -m "${Estrategia}: imagen $Tag"
  git push
} else { "$Estrategia ya estaba en $Tag" }
