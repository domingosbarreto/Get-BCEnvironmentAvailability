param($Timer)

. "$PSScriptRoot\Helpers\Test-Authentication.ps1"
. "$PSScriptRoot\Helpers\Get-Companies.ps1"
. "$PSScriptRoot\Helpers\Send-Alert.ps1"

Write-Output "D365BCServiceMonitor function executed at: $(Get-Date)"

$tenantId = $env:TENANT_ID
$environmentName = $env:ENVIRONMENT_NAME
$clientId = $env:CLIENT_ID
$clientSecret = $env:CLIENTs_SECRET
$InstrumentationKey = $env:INSTRUMENTATION_KEY

$TestAuthenticationResult = $false
$TestAuthenticationMessage = ""
try {
    $AccessToken = Test-Authentication -TenantId $tenantId -environmenName $environmentName -clientId $clientId -clientSecret $clientSecret
    $TestAuthenticationResult = $true
}
catch {
    $TestAuthenticationMessage = "Authentication Service problem."
    throw [ApplicationException]::new($TestAuthenticationMessage)
}
finally {
    Send-Alert -InstrumentationKey $InstrumentationKey -TenantId $tenantId -EnvironmenName $environmentName -Success $TestAuthenticationResult -Message $TestAuthenticationMessage
}

$GetCompaniesResult = $false
$GetCompaniesMessage = ""
try {
    Get-Companies -TenantId $tenantId -environmenName $environmentName -accessToken $AccessToken
    $GetCompaniesResult = $true
}
catch {
    $GetCompaniesMessage = "D365BC internal problem."
    throw [ApplicationException]::new($GetCompaniesMessage)
}
finally {
    Send-Alert -InstrumentationKey $InstrumentationKey -TenantId $tenantId -EnvironmenName $environmentName -success $GetCompaniesResult -Message $GetCompaniesMessage
}