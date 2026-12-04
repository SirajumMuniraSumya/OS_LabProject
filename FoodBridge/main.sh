#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT_DIR/functions.sh"


while true
do

    clear

    echo "========================================"

    echo "               FOODBRIDGE"

    echo " Smart Food Donation and Distribution"

    echo "========================================"

    echo

    echo "1. Admin Login"

    echo "2. Donor Registration"

    echo "3. Donor Login"

    echo "4. NGO Registration"

    echo "5. NGO Login"

    echo "6. Volunteer Registration"

    echo "7. Volunteer Login"

    echo "8. Exit"

    echo

    read -p "Enter Your Choice: " choice


    case "$choice" in

        1)

            check_admin

            ;;

        2)

            register_user Donor

            ;;

        3)

            login_user Donor

            ;;

        4)

            register_user NGO

            ;;

        5)

            login_user NGO

            ;;

        6)

            register_user Volunteer

            ;;

        7)

            login_user Volunteer

            ;;

        8)

            echo "Thank you for using FoodBridge!"

            exit

            ;;

        *)

            echo "Invalid Choice!"

            ;;

    esac

    pause

done