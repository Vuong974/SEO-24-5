$ErrorActionPreference = 'Stop'
$indexUrl = 'https://knacert.com.vn/sitemap_index.xml'
$index = Invoke-WebRequest -Uri $indexUrl -UseBasicParsing -TimeoutSec 30
[xml]$indexXml = $index.Content
$ns = New-Object System.Xml.XmlNamespaceManager($indexXml.NameTable)
$ns.AddNamespace('sm','http://www.sitemaps.org/schemas/sitemap/0.9')
$sitemaps = $indexXml.SelectNodes('//sm:sitemap/sm:loc',$ns) | ForEach-Object { $_.'#text' }
$result = @()
foreach($sm in $sitemaps){
  Write-Host "Reading $sm"
  try {
    $content = (Invoke-WebRequest -Uri $sm -UseBasicParsing -TimeoutSec 30).Content
    [xml]$xml = $content
    $nsm = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
    $nsm.AddNamespace('sm','http://www.sitemaps.org/schemas/sitemap/0.9')
    $urls = $xml.SelectNodes('//sm:url/sm:loc',$nsm) | ForEach-Object { $_.'#text' }
    foreach($u in $urls){ $result += [pscustomobject]@{Sitemap=$sm; URL=$u} }
  } catch {
    $result += [pscustomobject]@{Sitemap=$sm; URL='__SITEMAP_FETCH_ERROR__ ' + $_.Exception.Message}
  }
}
$result | Export-Csv .\sitemap-urls.csv -NoTypeInformation -Encoding UTF8
"Sitemaps: $($sitemaps.Count)"
"URLs: $($result.Count)"
