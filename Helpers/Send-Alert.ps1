function Send-Alert {
    param(
        [string]$Message,
        [Parameter(Mandatory = $true)]
        [string]$InstrumentationKey,
        [Parameter(Mandatory = $true)]
        [string]$TenantId,
        [Parameter(Mandatory = $true)]
        [string]$EnvironmenName,
        [Parameter(Mandatory = $true)]
        [string]$success
    )

    $telemetry = @{
        name = "D36BCAvailability"
        iKey = $InstrumentationKey
        time = (Get-Date).ToString("o")
        data = @{
            baseType = "EventData"
            baseData = @{
                ver        = 2
                name       = "D36BCAvailability"
                properties = @{
                    tenantId       = $tenantId
                    environmenName = $environmenName
                    message        = $Message
                    success        = $success
                }
            }
        }
    }

    $body = $telemetry | ConvertTo-Json -Depth 5

    Invoke-RestMethod -Uri "https://dc.services.visualstudio.com/v2/track" `
        -Method Post `
        -ContentType "application/json" `
        -Body $body
}