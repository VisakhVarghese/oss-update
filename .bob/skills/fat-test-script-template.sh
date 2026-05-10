#!/bin/bash
###############################################################################
# FAT Test Execution Template
# 
# Purpose: Execute FAT (Functional Acceptance Test) suites sequentially
# Usage: Customize test names and execute
#
# Features:
# - Sequential execution with logging
# - PID tracking for monitoring
# - Timestamped log files
# - Exit code capture
# - Summary report generation
###############################################################################

# Configuration
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
LOG_DIR="fat-logs"
SUMMARY_FILE="${LOG_DIR}/test-summary-${TIMESTAMP}.txt"

# Create log directory
mkdir -p "${LOG_DIR}"

# Initialize summary
echo "FAT Test Execution Summary" > "${SUMMARY_FILE}"
echo "Started: $(date)" >> "${SUMMARY_FILE}"
echo "================================" >> "${SUMMARY_FILE}"
echo "" >> "${SUMMARY_FILE}"

# Test counter
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# Function to run a single test
run_test() {
    local test_name=$1
    local log_file="${LOG_DIR}/${test_name}-${TIMESTAMP}.log"
    
    echo "Running: ${test_name}"
    echo "Log: ${log_file}"
    
    TOTAL_TESTS=$((TOTAL_TESTS + 1))
    
    # Run test and capture exit code
    ./gradlew ${test_name}:buildandrun > "${log_file}" 2>&1
    local exit_code=$?
    
    # Record result
    if [ ${exit_code} -eq 0 ]; then
        echo "✅ PASSED: ${test_name}" | tee -a "${SUMMARY_FILE}"
        PASSED_TESTS=$((PASSED_TESTS + 1))
    else
        echo "❌ FAILED: ${test_name} (exit code: ${exit_code})" | tee -a "${SUMMARY_FILE}"
        FAILED_TESTS=$((FAILED_TESTS + 1))
    fi
    
    echo ""
}

# ============================================================================
# TEST SUITE EXECUTION
# ============================================================================
# Customize this section with your actual test names

echo "Starting FAT test execution..."
echo ""

# Example tests - replace with actual test names
run_test "com.ibm.ws.jaxws.2.2.webcontainer_fat"
run_test "com.ibm.ws.jaxws.2.2.webcontainer_fat_extended"
run_test "com.ibm.ws.jaxws.clientcontainer_fat"

# Add more tests as needed:
# run_test "your.test.name.here"

# ============================================================================
# SUMMARY REPORT
# ============================================================================

echo "" >> "${SUMMARY_FILE}"
echo "================================" >> "${SUMMARY_FILE}"
echo "Execution Summary:" >> "${SUMMARY_FILE}"
echo "  Total Tests: ${TOTAL_TESTS}" >> "${SUMMARY_FILE}"
echo "  Passed: ${PASSED_TESTS}" >> "${SUMMARY_FILE}"
echo "  Failed: ${FAILED_TESTS}" >> "${SUMMARY_FILE}"
echo "Completed: $(date)" >> "${SUMMARY_FILE}"

# Display summary
echo ""
echo "================================"
echo "Test Execution Complete"
echo "================================"
echo "Total Tests: ${TOTAL_TESTS}"
echo "Passed: ${PASSED_TESTS}"
echo "Failed: ${FAILED_TESTS}"
echo ""
echo "Summary: ${SUMMARY_FILE}"
echo "Logs: ${LOG_DIR}/"

# Exit with failure if any tests failed
if [ ${FAILED_TESTS} -gt 0 ]; then
    exit 1
else
    exit 0
fi

# Made with Bob
