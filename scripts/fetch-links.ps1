# Data-fetch helper (Platform Ops Agent) — fetch public links -> snapshots + status
# Usage:
#   powershell -ExecutionPolicy Bypass -File scripts\fetch-links.ps1
#   powershell -ExecutionPolicy Bypass -File scripts\fetch-links.ps1 -Links data\links.<platform>.csv -Keyword "keyword"
# Compliance: public pages only; no login, no credentials; human confirms robots/ToS before use; low rate.
param(
  [string]$Links = '',
  [string]$OutDir = '',
  [string]$Keyword = ''
)
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
if (-not $Links) {
  $c = Get-ChildItem (Join-Path $root 'data') -Filter 'links.*.csv' -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($c) { $Links = $c.FullName }
}
if (-not $Links -or -not (Test-Path $Links)) { Write-Host '[fail] links csv not found (data\links.<platform>.csv)'; exit 1 }
if (-not $OutDir) { $OutDir = Join-Path $root ('data\snapshots\' + (Get-Date -Format 'yyyy-MM-dd')) }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ua = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0 Safari/537.36'
$rows = Import-Csv $Links -Encoding UTF8
$status = @()
foreach ($r in $rows) {
  $url = [string]$r.url
  if ($Keyword) { $url = $url.Replace('{keyword}', [uri]::EscapeDataString($Keyword)) }
  if ($url -match '\{keyword\}') { Write-Host ("[skip] no keyword for " + $r.id); continue }
  $out = Join-Path $OutDir ($r.id + '.html')
  try {
    $resp = Invoke-WebRequest -Uri $url -UserAgent $ua -TimeoutSec 25 -MaximumRedirection 5 -UseBasicParsing
    [IO.File]::WriteAllText($out, [string]$resp.Content, [Text.UTF8Encoding]::new($false))
    $status += [pscustomobject]@{ id = $r.id; url = $url; http = $resp.StatusCode; bytes = ([string]$resp.Content).Length; file = ('data\snapshots\' + (Split-Path -Leaf $OutDir) + '\' + $r.id + '.html'); fetched = (Get-Date -Format 'yyyy-MM-dd HH:mm') }
    Write-Host ("[ok]   {0} {1} {2} bytes" -f $r.id, $resp.StatusCode, ([string]$resp.Content).Length)
  } catch {
    $msg = $_.Exception.Message
    $status += [pscustomobject]@{ id = $r.id; url = $url; http = 'ERR'; bytes = 0; file = ''; fetched = (Get-Date -Format 'yyyy-MM-dd HH:mm') }
    Write-Host ("[fail] {0} {1}" -f $r.id, $msg.Substring(0, [Math]::Min(120, $msg.Length)))
  }
  Start-Sleep -Seconds 2
}
$listPath = Join-Path $OutDir 'status.csv'
$status | Export-Csv -Path $listPath -NoTypeInformation -Encoding UTF8
Write-Host ("snapshots: " + $OutDir)
Write-Host ("status: " + $listPath)
Write-Host "NOTE: candidate links must be verified; snapshots are raw HTML for the agent to read (no parsing/claims without source)."
