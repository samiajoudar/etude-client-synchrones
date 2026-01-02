#!/bin/bash

# Script pour exécuter les tests JMeter avec différentes charges
# Usage: ./run-tests.sh [rest|feign|webclient|all]

# Configuration
JMETER_HOME="${JMETER_HOME:-/usr/local/bin/jmeter}"
RESULTS_DIR="results"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Créer le dossier de résultats
mkdir -p "$RESULTS_DIR"

# Charges à tester
THREADS=(10 50 100 200 500)
RAMP_UP=10
DURATION=60

# Fonction pour exécuter un test
run_test() {
    local endpoint=$1
    local threads=$2
    local test_file="tests/jmeter/test-${endpoint}.jmx"
    local result_file="${RESULTS_DIR}/${endpoint}_${threads}threads_${TIMESTAMP}.jtl"
    local report_dir="${RESULTS_DIR}/${endpoint}_${threads}threads_${TIMESTAMP}_report"
    
    echo "=========================================="
    echo "Test: $endpoint avec $threads threads"
    echo "=========================================="
    
    if [ ! -f "$test_file" ]; then
        echo "Erreur: Fichier $test_file introuvable"
        return 1
    fi
    
    # Exécuter le test en mode non-GUI
    "$JMETER_HOME" -n \
        -t "$test_file" \
        -JTHREADS=$threads \
        -JRAMP_UP=$RAMP_UP \
        -JDURATION=$DURATION \
        -l "$result_file" \
        -e -o "$report_dir"
    
    if [ $? -eq 0 ]; then
        echo "✓ Test terminé: $result_file"
        echo "  Rapport HTML: $report_dir/index.html"
    else
        echo "✗ Erreur lors du test"
        return 1
    fi
    
    echo ""
}

# Fonction pour tester un endpoint avec toutes les charges
test_endpoint() {
    local endpoint=$1
    echo "=========================================="
    echo "Tests pour: $endpoint"
    echo "=========================================="
    echo ""
    
    for threads in "${THREADS[@]}"; do
        run_test "$endpoint" "$threads"
        sleep 5  # Pause entre les tests
    done
}

# Main
case "$1" in
    rest)
        test_endpoint "rest-template"
        ;;
    feign)
        test_endpoint "feign"
        ;;
    webclient)
        test_endpoint "webclient"
        ;;
    all)
        test_endpoint "rest-template"
        test_endpoint "feign"
        test_endpoint "webclient"
        ;;
    *)
        echo "Usage: $0 [rest|feign|webclient|all]"
        echo ""
        echo "Exemples:"
        echo "  $0 rest       # Tester RestTemplate avec toutes les charges"
        echo "  $0 feign     # Tester Feign avec toutes les charges"
        echo "  $0 webclient # Tester WebClient avec toutes les charges"
        echo "  $0 all       # Tester tous les endpoints"
        exit 1
        ;;
esac

echo "=========================================="
echo "Tous les tests sont terminés!"
echo "Résultats dans: $RESULTS_DIR"
echo "=========================================="

