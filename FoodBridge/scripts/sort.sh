#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DONATIONS="$ROOT_DIR/data/donations.txt"

echo "========== FOOD SORTING =========="

echo "1. Sort By Food Name"

echo "2. Sort By Quantity"

read -p "Enter Choice: " choice


case "$choice" in

    1)

        sort -t'|' -k3,3 "$DONATIONS"

        ;;

    2)

        sort -t'|' -k4,4nr "$DONATIONS"

        ;;

    *)

        echo "Invalid Choice!"

        ;;

esac