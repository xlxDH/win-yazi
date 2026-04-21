param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

$OutputEncoding = [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$ErrorActionPreference = "Stop"

Get-Content -LiteralPath $Path -TotalCount 300
