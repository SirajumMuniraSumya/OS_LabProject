#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DONATIONS="$ROOT_DIR/data/donations.txt"

REQUESTS="$ROOT_DIR/data/requests.txt"

DELIVERIES="$ROOT_DIR/data/deliveries.txt"


echo "================================"

echo "      FOODBRIDGE STATISTICS"

echo "================================"


echo

echo "Total Donations:"

wc -l < "$DONATIONS"


echo

echo "Available Donations:"

awk -F'|' '
$5=="Available" {count++}
END {print count+0}
' "$DONATIONS"


echo

echo "Reserved Donations:"

awk -F'|' '
$5=="Reserved" {count++}
END {print count+0}
' "$DONATIONS"


echo

echo "Total Requests:"

wc -l < "$REQUESTS"


echo

echo "Pending Requests:"

awk -F'|' '
$5=="Pending" {count++}
END {print count+0}
' "$REQUESTS"


echo

echo "Approved Requests:"

awk -F'|' '
$5=="Approved" {count++}
END {print count+0}
' "$REQUESTS"


echo

echo "Completed Deliveries:"

awk -F'|' '
$4=="Delivered" {count++}
END {print count+0}
' "$DELIVERIES"