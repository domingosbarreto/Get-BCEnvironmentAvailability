function Get-Companies {
    param(
        [Parameter(Mandatory = $true)]
        [string]$TenantId,
        [Parameter(Mandatory = $true)]
        [string]$EnvironmenName,
        [Parameter(Mandatory = $true)]
        [string]$accessToken
    )

    $Uri = "https://api.businesscentral.dynamics.com/v2.0/$TenantId/$EnvironmenName/api/v2.0/companies"
    $headers = @{ Authorization = "Bearer $accessToken"; Accept = 'application/json' }

    $response = Invoke-WebRequest -Method Get -Uri $Uri -Headers $headers -ErrorAction Stop

    $jsonresponse = ""
    if ((ConvertFrom-Json $response.Content).value.length -gt 0) {
        $jsonresponse = ConvertFrom-Json $response.Content
    }
    return $jsonresponse
}