param([Parameter(Mandatory)][ValidatePattern('^\d+\.\d+\.\d+(-[a-z0-9.]+)?$')][string]$Version)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath "$PSScriptRoot\..\..").Path
$source = Join-Path $root 'app\build\windows\x64\runner\Release'
$payload = New-Item -ItemType Directory -Path (Join-Path $env:RUNNER_TEMP "kaze-$Version")
$out = New-Item -ItemType Directory -Path (Join-Path $root 'dist')
$base = "Cedarflake-Kaze-$Version-windows-x64"
$exe = Get-Item -LiteralPath (Join-Path $source 'kaze.exe')
if ($exe.VersionInfo.ProductName -ne 'Cedarflake Kaze' -or $exe.VersionInfo.CompanyName -ne 'Cedarflake') {
    throw 'Unexpected executable identity'
}
if ($exe.VersionInfo.ProductVersion -notlike "$($Version.Split('-')[0])*") { throw 'Unexpected executable version' }
Copy-Item -LiteralPath $exe.FullName -Destination $payload.FullName
Copy-Item -Path "$source\*.dll", "$root\support\build\windows\x64\*.dll" -Destination $payload.FullName
Copy-Item -LiteralPath "$source\data" -Destination $payload.FullName -Recurse
Copy-Item -LiteralPath "$root\LICENSE" -Destination "$payload\LICENSE.txt"
foreach ($file in @('flutter_windows.dll', 'rust_lib_localsend_app.dll', 'data\app.so', 'data\icudtl.dat',
                    'data\flutter_assets\assets\img\logo.ico',
                    'data\flutter_assets\assets\LocalSend-LICENSE.txt', 'msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll')) {
    if (!(Test-Path -LiteralPath (Join-Path $payload.FullName $file) -PathType Leaf)) { throw "Missing $file" }
}
if (Test-Path -LiteralPath "$payload\data\flutter_assets\kernel_blob.bin") { throw 'Debug kernel in release payload' }

# Compile before adding the marker that enables portable preferences.
$iscc = Join-Path ((Get-Item 'Env:ProgramFiles(x86)').Value) 'Inno Setup 6\ISCC.exe'
if (!(Test-Path -LiteralPath $iscc)) { $iscc = (Get-Command ISCC.exe).Source }
& $iscc /Qp "/DVersion=$Version" "/DPayload=$payload" "/DOutput=$out" "/DBaseName=$base" "$PSScriptRoot\kaze.iss"
if ($LASTEXITCODE -ne 0) { throw 'Inno Setup failed' }
foreach ($file in @($exe.FullName, "$out\$base-setup.exe")) {
    if ((Get-AuthenticodeSignature -LiteralPath $file).Status -ne 'NotSigned') { throw "Expected unsigned file $file" }
}
Set-Content -LiteralPath "$payload\settings.json" -Value '{}' -Encoding utf8NoBOM
[IO.Compression.ZipFile]::CreateFromDirectory($payload.FullName, "$out\$base-portable.zip")
