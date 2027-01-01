param(
    [Parameter(Mandatory)][string]$Destination
)
$ErrorActionPreference = 'Stop'
$build = Join-Path $PSScriptRoot '../Client/bin/Release/net10.0'
# Anything else in the output belongs to the game or to BepInEx, and shipping a second copy breaks other mods.
$expected = 'zezinho.HideoutRadio.dll', 'TagLibSharp.dll', 'YoutubeExplode.dll'
$files = @(Get-ChildItem -LiteralPath $build -Filter '*.dll')
$unexpected = @($files | Where-Object Name -notin $expected)
$missing = @($expected | Where-Object { $_ -notin $files.Name })
if ($unexpected) { throw "Unexpected files in the build output: $($unexpected.Name -join ', ')" }
if ($missing) { throw "Missing from the build output: $($missing -join ', ')" }
New-Item -ItemType Directory -Path $Destination -Force | Out-Null
$files | Copy-Item -Destination $Destination
