#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT_DIR/functions.sh"

username="$1"


while true
do

    clear

    echo "================================"

    echo "       VOLUNTEER DASHBOARD"

    echo "================================"

    echo "Welcome, $username"

    echo

    echo "1. View My Deliveries"

    echo "2. Update Delivery Status"

    echo "3. Logout"

    read -p "Enter Choice: " choice


    case "$choice" in

        1)

            echo "========== MY DELIVERIES =========="

            awk -F'|' -v u="$username" '
            $3==u {
                print $1,$2,$4
            }
            ' "$DELIVERIES"

            ;;


        2)

            read -p "Delivery ID: " id

            current=$(awk -F'|' -v id="$id" -v u="$username" '
            $1==id && $3==u {print $4}
            ' "$DELIVERIES")

            if [ -z "$current" ]
            then

                echo "Delivery Not Found!"

            elif [ "$current" = "Assigned" ]
            then

                bash "$SCRIPTS/update.sh" "$DELIVERIES" "$id" Assigned PickedUp

            elif [ "$current" = "PickedUp" ]
            then

                bash "$SCRIPTS/update.sh" "$DELIVERIES" "$id" PickedUp Delivered

            else

                echo "Delivery Already Completed!"

            fi

            ;;


        3)

            echo "Volunteer Logged Out!"

            break

            ;;


        *)

            echo "Invalid Choice!"

            ;;

    esac

    pause

done