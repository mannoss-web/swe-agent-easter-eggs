# Harmless post-clone greeting. Prints text only and changes nothing.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$egg = Join-Path (Join-Path $root 'scripts') 'hello'
$factsDir = Join-Path $egg 'facts'

function Show-Boot {
    Get-Content -Path (Join-Path $egg 'windows_boot.txt') | ForEach-Object { Write-Output $_ }
}

function Show-Bsod {
    Write-Output ''
    Get-Content -Path (Join-Path $egg 'windows_bsod.txt') | ForEach-Object { Write-Output $_ }
}

function Get-FactFiles {
    @(Get-ChildItem -Path $factsDir -Filter '*.txt' | Sort-Object -Property Name)
}

function Show-Fact {
    param([System.IO.FileInfo] $FactFile)
    $lines = @(Get-Content -Path $FactFile.FullName)
    Write-Output ''
    Write-Output "Windows Easter egg: $($lines[0])"
    Write-Output "Where: $($lines[1])"
    Write-Output $lines[2]
}

function Show-RandomFact {
    $files = Get-FactFiles
    if ($files.Count -eq 0) {
        [Console]::Error.WriteLine('No Windows Easter egg facts were found.')
        exit 1
    }
    Show-Fact $files[(Get-Random -Minimum 0 -Maximum $files.Count)]
}

function Show-Footer {
    Write-Output ''
    Write-Output 'Nothing was changed. This script only prints text.'
}

if ($args.Count -gt 1) {
    [Console]::Error.WriteLine('Usage: .\hello.ps1 [--boot|--bsod|--fact|--list]')
    [Console]::Error.WriteLine('Prints a Windows-flavoured greeting. Changes nothing on your computer.')
    exit 2
}

$mode = 'random'
if ($args.Count -eq 1) {
    $mode = [string]$args[0]
}

switch ($mode) {
    { $_ -in @('--help', '-h') } {
        [Console]::Error.WriteLine('Usage: .\hello.ps1 [--boot|--bsod|--fact|--list]')
        [Console]::Error.WriteLine('Prints a Windows-flavoured greeting. Changes nothing on your computer.')
        exit 0
    }
    '--boot' {
        Show-Boot
        Show-Footer
    }
    '--bsod' {
        Show-Boot
        Show-Bsod
        Show-Footer
    }
    '--fact' {
        Show-Boot
        Show-RandomFact
        Show-Footer
    }
    '--list' {
        Show-Boot
        $files = Get-FactFiles
        if ($files.Count -eq 0) {
            [Console]::Error.WriteLine('No Windows Easter egg facts were found.')
            exit 1
        }
        foreach ($factFile in $files) {
            Show-Fact $factFile
        }
        Show-Footer
    }
    'random' {
        Show-Boot
        if ((Get-Random -Minimum 0 -Maximum 2) -eq 0) {
            Show-Bsod
        }
        else {
            Show-RandomFact
        }
        Show-Footer
    }
    default {
        [Console]::Error.WriteLine('Usage: .\hello.ps1 [--boot|--bsod|--fact|--list]')
        [Console]::Error.WriteLine('Prints a Windows-flavoured greeting. Changes nothing on your computer.')
        exit 2
    }
}
