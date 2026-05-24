$ErrorActionPreference = 'Continue'
$items = Import-Csv .\sitemap-urls.csv
$results = @()
$i=0; $total=$items.Count
foreach($item in $items){
  $i++
  if($i % 100 -eq 0){ Write-Host "Checked $i / $total" }
  $u = $item.URL; $sm = $item.Sitemap
  $status = $null; $location = ''; $ctype = ''; $err = ''
  try {
    $resp = Invoke-WebRequest -Uri $u -Method Head -MaximumRedirection 0 -UseBasicParsing -TimeoutSec 12 -ErrorAction Stop
    $status = [int]$resp.StatusCode
    $ctype = $resp.Headers['Content-Type'] -join ';'
    $location = $resp.Headers['Location'] -join ';'
  } catch {
    if($_.Exception.Response){
      $status = [int]$_.Exception.Response.StatusCode
      $location = $_.Exception.Response.Headers['Location'] -join ';'
      $ctype = $_.Exception.Response.Headers['Content-Type'] -join ';'
    } else {
      $status = 'ERROR'
      $err = $_.Exception.Message
    }
  }
  $results += [pscustomobject]@{Sitemap=$sm; URL=$u; Status=$status; Location=$location; ContentType=$ctype; Error=$err}
}
$results | Export-Csv .\sitemap-status.csv -NoTypeInformation -Encoding UTF8
$bad = $results | Where-Object { $_.Status -ne 200 }
"Total: $($results.Count)"
$bad | Group-Object Status | Sort-Object Name | Select-Object Name,Count | Format-Table -AutoSize
