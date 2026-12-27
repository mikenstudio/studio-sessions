# Runs the GDScript lesson tests. From this folder:
#   .\test.ps1 variables              one lesson
#   .\test.ps1                        every lesson
#   .\test.ps1 variables -Solution    the reference solution
#   .\test.ps1 -CheckStarter          fails if an answer is in a starter
param(
    [string]$Lesson,
    [switch]$Solution,
    [switch]$CheckStarter
)

$godot = $env:GODOT
if (-not $godot) {
    $godot = (Get-Command godot -ErrorAction SilentlyContinue).Source
}
if (-not $godot -or -not (Test-Path $godot -PathType Leaf)) {
    Write-Host 'Godot not found. Set GODOT to the full path of its console .exe. See README.md.'
    exit 1
}

$options = @()
if ($Lesson) { $options += $Lesson }
if ($Solution) { $options += '--solution' }
if ($CheckStarter) { $options += '--check-starter' }

# The runner prints each error in a short form, so Godot's longer copy goes to a file.
$log = New-TemporaryFile
# Assume failure until Godot reports a result, in case it can't start.
$global:LASTEXITCODE = 1
try {
    # Out-Host makes PowerShell wait, even for the Godot .exe without _console in its name.
    & $godot --headless --no-header --path $PSScriptRoot --script res://tools/run_tests.gd -- @options 2> $log | Out-Host
} catch {
    Write-Host "Could not start Godot: $_"
}
$result = $LASTEXITCODE

# 0 is passed and 3 is failed. Anything else means the runner broke, so show the whole log.
if ($result -notin 0, 3) { Get-Content $log }
Remove-Item $log
exit $result
