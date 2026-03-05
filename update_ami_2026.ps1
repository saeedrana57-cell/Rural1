$excelFolder = "c:\Users\dell\Desktop\Rana Saeed Nasir\Rural\2026"
$excelFiles = Get-ChildItem -Path $excelFolder -Filter "*.xlsx"

$b64Array = @()

foreach ($file in $excelFiles) {
    Write-Host "Processing $($file.Name)..."
    $bytes = [System.IO.File]::ReadAllBytes($file.FullName)
    $b64 = [System.Convert]::ToBase64String($bytes)
    $b64Array += "'$b64'"
}

$b64ArrayStr = $b64Array -join ", `r`n    "

$htmlPath = 'C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html'
$html = Get-Content -Path $htmlPath -Raw -Encoding UTF8

# Match window.AMI_B64 OR window.AMI_B64_ARRAY and replace with window.AMI_B64_ARRAY
$pattern = "(?s)<script>(window\.AMI_B64(?:_ARRAY)?\s*=\s*\[?.*?\]?;)?\r?\n\s*</script>"
$replacement = "<script>window.AMI_B64_ARRAY = [
    $b64ArrayStr
];`r`n    </script>"

$newHtml = $html -replace $pattern, $replacement

[System.IO.File]::WriteAllText($htmlPath, $newHtml, [System.Text.Encoding]::UTF8)

Write-Host "Updated index.html successfully with multiple files from 2026 folder."
