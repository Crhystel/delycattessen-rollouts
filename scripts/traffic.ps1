param([string]$Url = "http://localhost:8090/api/version/", [int]$N = 40, [int]$DelayMs = 250)
$counts = @{}
for ($i = 1; $i -le $N; $i++) {
    $r = curl.exe -s --max-time 3 -w '|%{http_code}' $Url
    $parts = $r -split '\|'
    $code = $parts[-1]
    try { $v = ($parts[0] | ConvertFrom-Json).version } catch { $v = '?' }
    $key = "$v [$code]"
    $counts[$key] = 1 + [int]$counts[$key]
    $color = if ($code -eq '200') { 'Green' } else { 'Red' }
    Write-Host ("{0,3}  {1}" -f $i, $key) -ForegroundColor $color
    Start-Sleep -Milliseconds $DelayMs
}
"--- resumen ($N peticiones)"
$counts.GetEnumerator() | Sort-Object Name | ForEach-Object { "{0,-16} {1,3}  ({2:P0})" -f $_.Name, $_.Value, ($_.Value / $N) }