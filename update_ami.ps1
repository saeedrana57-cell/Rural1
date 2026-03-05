$bytes = [System.IO.File]::ReadAllBytes('C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\14.12-12-2025_AMI.xlsx')
$b64 = [System.Convert]::ToBase64String($bytes)

$htmlPath = 'C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html'
$html = Get-Content -Path $htmlPath -Raw -Encoding UTF8

$pattern = "(?s)<script>window\.AMI_B64 = '.*?';\r?\n\s*</script>"
$replacement = "<script>window.AMI_B64 = '$b64';`r`n    </script>"

$newHtml = $html -replace $pattern, $replacement

[System.IO.File]::WriteAllText($htmlPath, $newHtml, [System.Text.Encoding]::UTF8)
Write-Host "Updated index.html successfully with new AMI base64."
