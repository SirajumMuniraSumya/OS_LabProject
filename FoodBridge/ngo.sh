#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT_DIR/functions.sh"

username="$1"


while true
do

    clear

    echo "================================"

    echo "           NGO DASHBOARD"

    echo "================================"

    echo "Welcome, $username"

    echo

    echo "1. View Available Food"

    echo "2. Search Food"

    echo "3. Sort Food"

    echo "4. Request Food"

    echo "5. View My Requests"

    echo "6. Donation Summary"

    echo "7. Logout"

    read -p "Enter Choice: " choice


    case "$choice" in

        1)

            echo "========== AVAILABLE FOOD =========="

            awk -F'|' '
            $5=="Available" {
                print $1,$3,$4,$7
            }
            ' "$DONATIONS"

            ;;


        2)

            bash "$SCRIPTS/search.sh"

            ;;


        3)

            bash "$SCRIPTS/sort.sh"

            ;;


        4)

            read -p "Donation ID: " did

            read -p "Required Quantity: " quantity

            if ! [[ "$quantity" =~ ^[1-9][0-9]*$ ]]
            then

                echo "Invalid Quantity!"

            else

                available=$(awk -F'|' -v id="$did" '
                $1==id && $5=="Available" {print $4}
                ' "$DONATIONS")

                if [ -z "$available" ] || [ "$quantity" -gt "$available" ]
                then

                    echo "Food Not Available or Insufficient Quantity!"

                else

                    id=$(generate_id "$REQUESTS" "R")

                    echo "$id|$username|$did|$quantity|Pending" >> "$REQUESTS"

                    echo "Request Submitted Successfully!"

                    echo "Request ID: $id"

                fi

            fi

            ;;


        5)

            echo "========== MY REQUESTS =========="

            awk -F'|' -v u="$username" '
            $2==u {
                print $1,$3,$4,$5
            }
            ' "$REQUESTS"

            ;;


        6)

            python "$PYTHON_DIR/summary.py" "$DONATIONS"

            ;;


        7)

            echo "NGO Logged Out!"

            break

            ;;


        *)

            echo "Invalid Choice!"

            ;;

    esac

    pause

done