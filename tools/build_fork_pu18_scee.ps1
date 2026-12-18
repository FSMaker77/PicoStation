# Build PicoStation fork - PU18 / SCEE / stock (app UF2 per SD:\UPDATE)
#
# IMPORTANTE: usare Arm GNU Toolchain 13.2.Rel1. Con la 14.2 il firmware
# compilato non si avvia su hardware reale (resta sul logo PlayStation).
#
# Uso (PowerShell, dalla radice del repository):
#   .\tools\build_fork_pu18_scee.ps1
#
param(
    [string]$ToolchainBin = "C:\Tools\arm-gnu-13.2.rel1\arm-gnu-toolchain-13.2.Rel1-mingw-w64-i686-arm-none-eabi\bin",
    [string]$PicoSdk      = "C:\Tools\pico-sdk",
    [string]$PicotoolDir  = "C:\Tools\pico-tools-211\picotool",
    [string]$PioasmDir    = "C:\Tools\pico-tools-211\pioasm",
    [string]$BuildDir     = "build\picostation_pico1_pu18_scee"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Push-Location $root
try {
    if (-not (Test-Path (Join-Path $ToolchainBin "arm-none-eabi-gcc.exe"))) {
        throw "Toolchain non trovata in $ToolchainBin (serve Arm GNU 13.2.Rel1)"
    }
    $env:Path = "$ToolchainBin;$env:Path"
    & (Join-Path $ToolchainBin "arm-none-eabi-gcc.exe") --version | Select-Object -First 1

    cmake -S . -B $BuildDir -G Ninja `
        "-DPICO_SDK_PATH=$PicoSdk" `
        "-DPICO_BOARD=pico" `
        "-DPICOSTATION_VARIANT=picostation_pico1" `
        "-DPICOSTATION_MAINBOARD=PU18" `
        "-DPICOSTATION_OVERCLOCK=OFF" `
        "-DPICOSTATION_SCEX_REGION=1" `
        "-DPICOSTATION_SUBQ_CRC=OFF" `
        "-DPICOSTATION_EXT_LEDS=OFF" `
        "-DPICOSTATION_MENU_BIN=picomenu/picostation-menu.bin" `
        "-DCMAKE_BUILD_TYPE=Release" `
        "-Dpicotool_DIR=$PicotoolDir" `
        "-Dpioasm_DIR=$PioasmDir"
    if ($LASTEXITCODE -ne 0) { throw "cmake configure fallito" }

    cmake --build $BuildDir
    if ($LASTEXITCODE -ne 0) { throw "build fallita" }

    $uf2 = Join-Path $BuildDir "picostation_pico1.uf2"
    Write-Host ""
    Write-Host "OK: $uf2"
    Write-Host "Copia il file in SD:\UPDATE\ e accendi la PS1."
}
finally {
    Pop-Location
}
