#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT_DIR/functions.sh"

username="$1"


while true
do

    clear

    echo "================================"

    echo "         DONOR DASHBOARD"

    echo "================================"

    echo "Welcome, $username"

    echo

    echo "1. Add Food Donation"

    echo "2. View My Donations"

    echo "3. Search Food"

    echo "4. Sort Food"

    echo "5. Update Donation Quantity"

    echo "6. Delete Donation"

    echo "7. Check Expired Food"

    echo "8. Logout"

    read -p "Enter Choice: " choice


    case "$choice" in

        1)

            echo "========== ADD DONATION =========="

            read -p "Food Name: " food

            read -p "Quantity: " quantity

            read -p "Expiry Date (YYYY-MM-DD): " expiry

            phone=$(awk -F'|' -v u="$username" '
            $1==u {print $3}
            ' "$USERS")

            result=$(python "$PYTHON_DIR/validator.py" \
            "$food" "$quantity" "$expiry" "$phone")

            if [ $? -eq 0 ] && [ "$result" = "VALID" ]
            then

                id=$(generate_id "$DONATIONS" "D")

                today=$(date +%Y-%m-%d)

                echo "$id|$username|$food|$quantity|Available|$today|$expiry" >> "$DONATIONS"

                echo "Donation Added Successfully!"

                echo "Donation ID: $id"

            else

                echo "$result"

            fi

            ;;


        2)

            echo "========== MY DONATIONS =========="

            awk -F'|' -v u="$username" '
            $2==u {
                print "ID:",$1,
                "Food:",$3,
                "Quantity:",$4,
                "Status:",$5
            }
            ' "$DONATIONS"

            ;;


        3)

            bash "$SCRIPTS/search.sh"

            ;;


        4)

            bash "$SCRIPTS/sort.sh"

            ;;


        5)

            read -p "Donation ID: " id

            read -p "New Quantity: " quantity

            if ! [[ "$quantity" =~ ^[1-9][0-9]*$ ]]
            then

                echo "Invalid Quantity!"

            elif awk -F'|' -v id="$id" -v u="$username" '
            $1==id && $2==u && $5=="Available" {found=1}
            END {exit !found}
            ' "$DONATIONS"
            then

                awk -F'|' -v id="$id" -v q="$quantity" '
                BEGIN {OFS="|"}
                $1==id {$4=q}
                {print}
                ' "$DONATIONS" > "$DONATIONS.tmp"

                mv "$DONATIONS.tmp" "$DONATIONS"

                echo "Quantity Updated!"

            else

                echo "Donation Not Found or Not Available!"

            fi

            ;;


        6)

            read -p "Donation ID: " id

            if awk -F'|' -v id="$id" -v u="$username" '
            $1==id && $2==u && $5=="Available" {found=1}
            END {exit !found}
            ' "$DONATIONS"
            then

                if grep -q "^[^|]*|[^|]*|$id|" "$REQUESTS"
                then

                    echo "This donation has request history!"
                    echo "Deletion is not allowed."

                else

                    awk -F'|' -v id="$id" '
                    $1!=id {print}
                    ' "$DONATIONS" > "$DONATIONS.tmp"

                    mv "$DONATIONS.tmp" "$DONATIONS"

                    echo "Donation Deleted!"

                fi

            else

                echo "Donation Not Found or Not Available!"

            fi

            ;;


        7)

            python "$PYTHON_DIR/expiry.py" "$DONATIONS"

            ;;


        8)

            echo "Donor Logged Out!"

            break

            ;;


        *)

            echo "Invalid Choice!"

            ;;

    esac

    pause

done