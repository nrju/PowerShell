$ErrorActionPreference = 'Stop'

<#
.SYNOPSIS
Asserts the command available.
#>
function Assert-Command {
    [CmdletBinding()]
    param (
        # The name of the command.
        [Parameter(Mandatory)]
        [string]
        $Name
    )

    if(-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        Write-Error "Neither cmdlet, function, script file, or executable program named '$Name' is found."
    }
}
