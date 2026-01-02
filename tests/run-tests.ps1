# Script PowerShell pour exécuter les tests JMeter avec différentes charges
# Usage: .\run-tests.ps1 [rest|feign|webclient|all]

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("rest", "feign", "webclient", "all")]
    [string]$Endpoint
)

# Configuration
$JMETER_HOME = if ($env:JMETER_HOME) { $env:JMETER_HOME } else { "C:\Program Files\Apache JMeter\bin\jmeter.bat" }
$RESULTS_DIR = "results"
$TIMESTAMP = Get-Date -Format "yyyyMMdd_HHmmss"

# Créer le dossier de résultats
New-Item -ItemType Directory -Force -Path $RESULTS_DIR | Out-Null

# Charges à tester
$THREADS = @(10, 50, 100, 200, 500)
$RAMP_UP = 10
$DURATION = 60

# Fonction pour exécuter un test
function Run-Test {
    param(
        [string]$EndpointName,
        [int]$Threads
    )
    
    $testFile = "tests\jmeter\test-$EndpointName.jmx"
    $resultFile = "$RESULTS_DIR\${EndpointName}_${Threads}threads_${TIMESTAMP}.jtl"
    $reportDir = "$RESULTS_DIR\${EndpointName}_${Threads}threads_${TIMESTAMP}_report"
    
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "Test: $EndpointName avec $Threads threads" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan
    
    if (-not (Test-Path $testFile)) {
        Write-Host "Erreur: Fichier $testFile introuvable" -ForegroundColor Red
        return $false
    }
    
    # Exécuter le test en mode non-GUI
    $arguments = @(
        "-n",
        "-t", $testFile,
        "-JTHREADS=$Threads",
        "-JRAMP_UP=$RAMP_UP",
        "-JDURATION=$DURATION",
        "-l", $resultFile,
        "-e",
        "-o", $reportDir
    )
    
    & $JMETER_HOME $arguments
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Test terminé: $resultFile" -ForegroundColor Green
        Write-Host "  Rapport HTML: $reportDir\index.html" -ForegroundColor Green
        return $true
    } else {
        Write-Host "✗ Erreur lors du test" -ForegroundColor Red
        return $false
    }
    
    Write-Host ""
}

# Fonction pour tester un endpoint avec toutes les charges
function Test-Endpoint {
    param([string]$EndpointName)
    
    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host "Tests pour: $EndpointName" -ForegroundColor Yellow
    Write-Host "==========================================" -ForegroundColor Yellow
    Write-Host ""
    
    foreach ($threads in $THREADS) {
        Run-Test -EndpointName $EndpointName -Threads $threads
        Start-Sleep -Seconds 5  # Pause entre les tests
    }
}

# Mapping des endpoints
$endpointMap = @{
    "rest" = "rest-template"
    "feign" = "feign"
    "webclient" = "webclient"
}

# Main
switch ($Endpoint) {
    "rest" {
        Test-Endpoint -EndpointName "rest-template"
    }
    "feign" {
        Test-Endpoint -EndpointName "feign"
    }
    "webclient" {
        Test-Endpoint -EndpointName "webclient"
    }
    "all" {
        Test-Endpoint -EndpointName "rest-template"
        Test-Endpoint -EndpointName "feign"
        Test-Endpoint -EndpointName "webclient"
    }
}

Write-Host "==========================================" -ForegroundColor Green
Write-Host "Tous les tests sont terminés!" -ForegroundColor Green
Write-Host "Résultats dans: $RESULTS_DIR" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

