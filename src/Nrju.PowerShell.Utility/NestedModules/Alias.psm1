$ErrorActionPreference = 'Stop'

# VSCode
Set-Alias sacode Start-VSCode

# Environment
Set-Alias genv Get-EnvironmentVariable
Set-Alias senv Set-EnvironmentVariable
Set-Alias renv Remove-EnvironmentVariable
Set-Alias rspath Reset-PathEnvironmentVariable

# Content
Set-Alias fdiff Compare-Content
Set-Alias udc Update-Content
Set-Alias sed Update-Content
Set-Alias udeol Update-ContentEol
Set-Alias dos2unix Update-ContentEolToUnix
Set-Alias unix2dos Update-ContentEolToDos
