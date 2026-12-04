#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT_DIR/functions.sh"


while true
do

    clear

    echo "================================"

    echo "          ADMIN DASHBOARD"

    echo "================================"

    echo "1. View All Donations"

    echo "2. View All Requests"

    echo "3. Approve Request"

    echo "4. Reject Request"

    echo "5. Assign Volunteer"

    echo "6. View Deliveries"

    echo "7. Generate Report"

    echo "8. View Statistics"

    echo "9. Backup Database"

    echo "10. Check Expired Food"

    echo "11. Logout"

    read -p "Enter Choice: " choice


    case "$choice" in

        1)

            cat "$DONATIONS"

            ;;


        2)

            cat "$REQUESTS"

            ;;


        3)

            read -p "Request ID: " id

            if awk -F'|' -v id="$id" '
            $1==id && $5=="Pending" {found=1}
            END {exit !found}
            ' "$REQUESTS"
            then

                did=$(awk -F'|' -v id="$id" '
                $1==id {print $3}
                ' "$REQUESTS")

                qty=$(awk -F'|' -v id="$id" '
                $1==id {print $4}
                ' "$REQUESTS")

                available=$(awk -F'|' -v id="$did" '
                $1==id && $5=="Available" {print $4}
                ' "$DONATIONS")

                if [ -z "$available" ] || [ "$qty" -gt "$available" ]
                then

                    echo "Insufficient Available Food!"

                else

                    remaining=$((available - qty))

                    if [ "$remaining" -eq 0 ]
                    then
                        newstatus="Reserved"
                    else
                        newstatus="Available"
                    fi

                    awk -F'|' -v id="$did" -v q="$remaining" -v s="$newstatus" '
                    BEGIN {OFS="|"}
                    $1==id {
                        $4=q
                        $5=s
                    }
                    {print}
                    ' "$DONATIONS" > "$DONATIONS.tmp"

                    mv "$DONATIONS.tmp" "$DONATIONS"

                    bash "$SCRIPTS/update.sh" "$REQUESTS" "$id" Pending Approved

                    echo "Request Approved!"

                fi

            else

                echo "Pending Request Not Found!"

            fi

            ;;


        4)

            read -p "Request ID: " id

            if grep -q "^$id|.*|Pending$" "$REQUESTS"
            then

                bash "$SCRIPTS/update.sh" "$REQUESTS" "$id" Pending Rejected

            else

                echo "Pending Request Not Found!"

            fi

            ;;


        5)

            read -p "Request ID: " rid

            if grep -q "^$rid|.*|Approved$" "$REQUESTS"
            then

                if grep -q "|$rid|" "$DELIVERIES"
                then

                    echo "Volunteer Already Assigned!"

                else

                    read -p "Volunteer Username: " volunteer

                    if awk -F'|' -v u="$volunteer" '
                    $1==u && $5=="Volunteer" {found=1}
                    END {exit !found}
                    ' "$USERS"
                    then

                        id=$(generate_id "$DELIVERIES" "DL")

                        echo "$id|$rid|$volunteer|Assigned" >> "$DELIVERIES"

                        echo "Volunteer Assigned Successfully!"

                    else

                        echo "Volunteer Not Found!"

                    fi

                fi

            else

                echo "Approved Request Not Found!"

            fi

            ;;


        6)

            cat "$DELIVERIES"

            ;;


        7)

            bash "$SCRIPTS/report.sh"

            ;;


        8)

            bash "$SCRIPTS/statistics.sh"

            ;;


        9)

            bash "$SCRIPTS/backup.sh"

            ;;


        10)

            bash "$SCRIPTS/expiry_check.sh"

            ;;


        11)

            echo "Admin Logged Out!"

            break

            ;;


        *)

            echo "Invalid Choice!"

            ;;

    esac

    pause

done