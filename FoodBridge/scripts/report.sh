#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DONATIONS="$ROOT_DIR/data/donations.txt"

REQUESTS="$ROOT_DIR/data/requests.txt"

DELIVERIES="$ROOT_DIR/data/deliveries.txt"

REPORT="$ROOT_DIR/reports/food_report.txt"


{

    echo "================================"

    echo "       FOODBRIDGE REPORT"

    echo "================================"

    echo

    echo "Total Donations:"

    wc -l < "$DONATIONS"

    echo

    echo "Total Requests:"

    wc -l < "$REQUESTS"

    echo

    echo "Total Deliveries:"

    wc -l < "$DELIVERIES"

    echo

    echo "Donation Details:"

    awk -F'|' '
    {
        print $1,$3,$4,$5
    }
    ' "$DONATIONS"

    echo

    echo "Request Details:"

    cat "$REQUESTS"

    echo

    echo "Delivery Details:"

    cat "$DELIVERIES"

} > "$REPORT"


echo "Report Generated Successfully!"

echo "Report Saved At: $REPORT"