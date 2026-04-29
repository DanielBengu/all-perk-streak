param(
    [string]$url
)

Write-Host "Downloading page..."
$html = Invoke-WebRequest -Uri $url

Write-Host "Parsing killers..."

$killers = @()

$nodes = $html.ParsedHtml.getElementsByClassName("charPortraitWrapper")

foreach ($node in $nodes) {
    try {
        $role = $node.getElementsByClassName("charPortraitRoleBg")[0]

        # Filtra solo killer
        if ($role.className -notlike "*killer*") { continue }

        $nameNode = $node.getElementsByClassName("charPortraitName")[0]
        $link = $nameNode.getElementsByTagName("a")[0]

        $name = $link.innerText.Trim()

        # crea slug stile "the-dark-lord"
        $file = $name.ToLower() -replace "[^a-z0-9 ]", "" -replace " ", "-"

        $killers += [PSCustomObject]@{
            name = $name
            file = $file
            type = "killers"
        }
    }
    catch {
        continue
    }
}

# Output JSON
$result = @{
    killers = $killers
}

$json = $result | ConvertTo-Json -Depth 3

Write-Host "Saving killers.json..."
$json | Out-File "killers.json" -Encoding UTF8

Write-Host "Done!"