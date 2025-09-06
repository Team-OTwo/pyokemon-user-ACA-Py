#!/bin/bash
set -e

echo "Starting ACA-Py agent..."
aca-py start --arg-file /configs/config.yml &
PID=$!
echo "ACA-Py started with PID: $PID"

# Wait for the process to complete
wait $PID
