#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DONATIONS="$ROOT_DIR/data/donations.txt"

echo "========== FOOD EXPIRY CHECK =========="

python "$ROOT_DIR/python/expiry.py" "$DONATIONS"