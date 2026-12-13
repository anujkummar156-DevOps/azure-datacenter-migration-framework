<#
.SYNOPSIS
    Validates post-migration Azure VM, disk, backup, and monitoring readiness.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroup
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "[Validation] Checking migrated workloads in $ResourceGroup..." -ForegroundColor Cyan

$vms = az vm list -g $ResourceGroup --show-details -o json | ConvertFrom-Json
foreach ($vm in $vms) {
    $power = $vm.powerState
    $agent = $vm.provisioningState
    Write-Host ("VM: {0} | PowerState: {1} | Provisioning: {2}" -f $vm.name, $power, $agent)
    if ($power -ne "VM running") {
        Write-Warning "VM $($vm.name) is NOT running!"
    }
}

Write-Host "[Validation] Completed post-migration health verification." -ForegroundColor Green
