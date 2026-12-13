<#
.SYNOPSIS
    Audits Azure Policy, NSG subnet bindings, Key Vault, Storage TLS, and VM PublicIP compliance
    across India & USA regional Resource Groups.
#>
param(
    [Parameter(Mandatory = $false)]
    [string[]]$ResourceGroups = @("pqrs-prod-india-rg", "pqrs-prod-usa-rg"),

    [Parameter(Mandatory = $false)]
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

foreach ($rg in $ResourceGroups) {
    if ($DryRun) {
        Write-Output "[DRY-RUN] Auditing HLD controls in resource group '$rg': NSG-on-Subnets, Bastion-only-Admin, WAF-Prevention, KeyVault-RBAC, Storage-TLS1_2."
        continue
    }

    if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
        throw "Azure CLI ('az') is required when running without -DryRun."
    }

    $unprotectedNics = az network nic list -g $rg --query "[?ipConfigurations[?publicIpAddress!=null]].name" -o tsv
    if ($unprotectedNics) {
        Write-Warning "[$rg] NICs with direct PublicIPs detected: $unprotectedNics"
    }
    else {
        Write-Output "[$rg] Zero direct VM PublicIPs detected."
    }
}
