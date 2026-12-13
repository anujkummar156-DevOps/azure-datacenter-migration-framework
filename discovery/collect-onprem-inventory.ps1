<#
.SYNOPSIS
    Collects on-premises VM/server readiness metadata for Azure Migrate wave planning.
.EXAMPLE
    .\collect-onprem-inventory.ps1 -Environment "DC-Primary" -OutputPath ".\inventory-export.json"
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Environment,

    [string]$OutputPath = ".\inventory-export.json"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "[Discovery] Scanning environment: $Environment" -ForegroundColor Cyan

$sampleInventory = @(
    [PSCustomObject]@{
        hostname       = "dc-app-web-01"
        os             = "Ubuntu 22.04 LTS"
        vcpu           = 4
        memory_gb      = 16
        storage_gb     = 128
        avg_cpu_pct    = 28.4
        avg_mem_pct    = 46.2
        app_group      = "CustomerPortal"
        criticality    = "Tier-1"
        recommended_6r = "Replatform"
        migration_wave = "Wave-2"
    },
    [PSCustomObject]@{
        hostname       = "dc-sql-core-01"
        os             = "Windows Server 2022"
        vcpu           = 16
        memory_gb      = 64
        storage_gb     = 2048
        avg_cpu_pct    = 52.1
        avg_mem_pct    = 71.0
        app_group      = "CoreBillingDB"
        criticality    = "Tier-0"
        recommended_6r = "Rehost"
        migration_wave = "Wave-3"
    }
)

$sampleInventory | ConvertTo-Json -Depth 4 | Set-Content -Path $OutputPath -Encoding UTF8
Write-Host "[Discovery] Inventory exported to $OutputPath ($($sampleInventory.Count) servers)" -ForegroundColor Green
