function Test-Authentication {
    param(
        [Parameter(Mandatory = $true)]
        [string]$TenantId,
        [Parameter(Mandatory = $true)]
        [string]$EnvironmenName,
        [Parameter(Mandatory = $true)]
        [string]$ClientId,
        [Parameter(Mandatory = $true)]
        [string]$ClientSecret
    )

    Set-PSRepository PSGallery -InstallationPolicy Trusted
    Install-Module MSAL.PS
    Import-Module MSAL.PS
    
    $scope = "https://api.businesscentral.dynamics.com/.default"
    
    # Get access token
    $token = Get-MsalToken `
        -ClientId $clientid `
        -TenantId $tenantId `
        -Scopes $scope `
        -ClientSecret (ConvertTo-SecureString -String $clientsecret -AsPlainText -Force)
    
    return $token.AccessToken
}