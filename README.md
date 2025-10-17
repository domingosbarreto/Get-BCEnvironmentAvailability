# Get-BCEnvironmentAvailability

This repository contains a small PowerShell utility to check the availability of a Business Central environment and report telemetry/alerts to Application Insights (via the Classic ingestion endpoint used by the SDK telemetry collector).

It performs two main checks:
- Authenticate using client credentials and obtain an access token
- Query the Business Central REST API for the list of companies in the target environment

When checks run they call `Send-Alert` to post a telemetry event containing the tenant, environment, message and success flag.

## Contents

- `Get-EnvironmentAvailability.ps1` - main runner that orchestrates the checks.
- `Helpers/Test-Authentication.ps1` - obtains an OAuth2 access token using client credentials.
- `Helpers/Get-Companies.ps1` - queries Business Central companies endpoint and returns parsed JSON or an error object.
- `Helpers/Send-Alert.ps1` - posts a telemetry event to Application Insights ingestion endpoint.
- `Helpers/Example-GetCompanies.ps1` - small example showing how to call `Get-Companies` and inspect results.

## Prerequisites

- PowerShell 7+ (preferred) or Windows PowerShell 5.1.
- A registered Azure AD application with client credentials (Client ID and Client Secret) and permission to call Business Central APIs for the target tenant.
- Tenant ID and the Business Central environment name you want to check.
- An Application Insights instrumentation key (the existing `Send-Alert.ps1` uses the classic ingestion endpoint iKey format).

Note: The script currently reads no environment variables by default. You can edit `Get-EnvironmentAvailability.ps1` to take values from environment variables instead of in-file variables.

## Setup

1. Open the repository folder in PowerShell.
2. If you plan to run in Azure Functions or another scheduler, ensure the runtime environment can execute PowerShell scripts and has network access to Business Central and Azure endpoints.

## Usage

1. Edit `Get-EnvironmentAvailability.ps1` and replace the placeholder variables with your values, or modify the script to read values from environment variables:

	 - `$tenantId` - Azure AD tenant ID
	 - `$environmentName` - Business Central environment name (exact name used by the BC endpoint)
	 - `$clientId` - Azure AD app/client id
	 - `$clientSecret` - Azure AD app client secret
	 - `$InstrumentationKey` - Application Insights instrumentation key

2. From PowerShell, dot-source the main script to ensure helper functions are available (or run the script directly):

	 # Example (PowerShell)
	 . .\Get-EnvironmentAvailability.ps1

	 # Or run the file directly
	 pwsh -File .\Get-EnvironmentAvailability.ps1

3. The script will run the authentication and companies checks and send telemetry using `Send-Alert`.

### Example: test Get-Companies interactively

Edit `Helpers/Example-GetCompanies.ps1`, set the placeholders and run it to quickly see the returned values or errors.

## Behavior and return values

- `Get-Companies` will return:
	- On success with companies: a deserialized JSON object (has `.value` array) with company entries.
	- On success with no companies: an empty array `@()`.
	- On failure: a PSCustomObject with these fields: `Success` (false), `StatusCode` (if available), `ErrorMessage`, `ResponseBody`, and `Exception`.

- The main script (`Get-EnvironmentAvailability.ps1`) will call `Send-Alert` in finally blocks. To prevent parameter binding errors, the script ensures a non-empty message is passed to `Send-Alert`.
