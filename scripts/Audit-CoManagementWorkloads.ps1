<#
.SYNOPSIS
    Reads local Co-Management workload bitmask from Windows endpoints to verify which workloads shifted to Intune.
#>
$val = (Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\CCM" -Name "CoManagementCapabilities" -ErrorAction SilentlyContinue).CoManagementCapabilities
$map = [ordered]@{
    CompliancePolicies = 2; ResourceAccess = 4; DeviceConfiguration = 8
    WindowsUpdate = 16; EndpointProtection = 32; ClientApps = 64; OfficeClickToRun = 128
}
foreach ($k in $map.Keys) {
    $owner = if (($val -band $map[$k]) -gt 0) { "Intune" } else { "SCCM/MECM" }
    [PSCustomObject]@{ Workload=$k; Bit=$map[$k]; Authority=$owner }
} | Format-Table -AutoSize
