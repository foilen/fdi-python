#!/bin/bash
set -e

if [ -z "$SCRIPT_TO_RUN" ]; then
  echo "ERROR: SCRIPT_TO_RUN environment variable is not set"
  exit 1
fi

echo "Starting python3 $SCRIPT_TO_RUN"
exec python3 "$SCRIPT_TO_RUN"
