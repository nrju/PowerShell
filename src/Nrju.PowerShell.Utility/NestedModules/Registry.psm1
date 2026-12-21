$ErrorActionPreference = 'Stop'

<#
.SYNOPSIS
Converts value(s) to string representation suitable for a *.reg file.
#>
function ConvertTo-RegFileString {
    [CmdletBinding()]
    param (
        # The Value to convert.
        [Parameter(Mandatory, Position = 0)]
        [object]
        $Value,

        # The value registry kind.
        [Parameter()]
        [Microsoft.Win32.RegistryValueKind]
        $ValueKind = 'String'
    )

    switch ($ValueKind) {
        'String' {
            $x = $Value
            "`"$x`""
        }
        'ExpandString' {
            $x = [System.Text.Encoding]::Unicode.GetBytes($Value) |
                ForEach-Object { [System.String]::Format('{0:x02}', $_) } -End { '00', '00' } |
                Join-String -Separator ','

            "hex(2):$x"
        }
        'Binary' {
            $x = $Value | ForEach-Object {  [System.String]::Format('{0:x02}', $_) } |
                Join-String -Separator ','

            "hex:$x"
        }
        'DWord' {
            $x = [System.String]::Format("{0:d}", $Value)
            "dword:$x"
        }
        'MultiString' {
            $x = $Value | ForEach-Object {
                [System.Text.Encoding]::Unicode.GetBytes($_) |
                    ForEach-Object { [System.String]::Format('{0:x02}', $_) } -End { '00', '00' }
            } -End { '00', '00' } | Join-String -Separator ','

            "hex(7):$x"
        }
        'QWord' {
            $x = [System.BitConverter]::GetBytes([ulong]$Value) |
                ForEach-Object { [System.String]::Format('{0:x02}', $_) } |
                Join-String -Separator ','

            "hex(b):$x"
        }
        Default {}
    }
}
