#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DONATIONS="$ROOT_DIR/data/donations.txt"

echo "========== FOOD SEARCH =========="

read -p "Enter Food Name: " food

echo

grep -i "$food" "$DONATIONS"

if [ $? -ne 0 ]
then

    echo "No Food Found!"

fi 