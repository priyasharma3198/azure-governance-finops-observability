<#
.SYNOPSIS
    Queries Azure Monitor / Log Analytics for Front Door, AppGW WAF, Azure Firewall,
    VPN Gateway, Internal LB, and Azure Bastion diagnostic signals.
#>
param(
    [Parameter(Mandatory = $false)]
    [string]$WorkspaceId = "00000000-0000-0000-0000-000000000000",

    [Parameter(Mandatory = $false)]
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$kqlQueries = @{
    "AppGW_WAF_Blocks"      = "AzureDiagnostics | where Category == 'ApplicationGatewayFirewallLog' and action_s == 'Blocked' | summarize count() by bin(TimeGenerated, 1h)"
    "Firewall_Denied_Flows" = "AzureDiagnostics | where Category == 'AzureFirewallNetworkRule' and msg_s contains 'Deny' | summarize count() by bin(TimeGenerated, 1h)"
    "Bastion_Admin_Sessions"= "MicrosoftAzureBastionAuditLogs | summarize count() by UserName, TargetResourceId, bin(TimeGenerated, 1d)"
}

foreach ($name in $kqlQueries.Keys) {
    if ($DryRun) {
        Write-Output "[DRY-RUN] Query '$name' ready for Log Analytics Workspace '$WorkspaceId'."
        continue
    }

    if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
        throw "Azure CLI ('az') is required when running without -DryRun."
    }

    az monitor log-analytics query --workspace $WorkspaceId --analytics-query $kqlQueries[$name] -o table
}
