#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

DATA="$ROOT_DIR/data"

SCRIPTS="$ROOT_DIR/scripts"

PYTHON_DIR="$ROOT_DIR/python"

USERS="$DATA/users.txt"

DONATIONS="$DATA/donations.txt"

REQUESTS="$DATA/requests.txt"

DELIVERIES="$DATA/deliveries.txt"


pause()
{
    read -p "Press Enter to continue..."
}


generate_id()
{

    file="$1"

    prefix="$2"

    number=$(awk -F'|' -v p="$prefix" '
    substr($1,1,length(p))==p {
        n=substr($1,length(p)+1)
        if(n+0>max) max=n+0
    }
    END {print max+1}
    ' "$file")

    printf "%s%03d\n" "$prefix" "$number"

}


register_user()
{

    role="$1"

    echo "========== REGISTRATION =========="

    read -p "Username: " username

    read -p "Full Name: " fullname

    read -p "Phone: " phone

    read -s -p "Password: " password

    echo

    if [ -z "$username" ] || [ -z "$fullname" ] ||
       [ -z "$phone" ] || [ -z "$password" ]
    then

        echo "All fields are required!"

        return

    fi

    if [[ "$username$fullname$phone$password" == *"|"* ]] ||
       [[ "$username" == *" "* ]]
    then

        echo "Invalid input!"

        return

    fi

    if awk -F'|' -v u="$username" '
    $1==u {found=1}
    END {exit !found}
    ' "$USERS"
    then

        echo "Username already exists!"

        return

    fi

    echo "$username|$fullname|$phone|$password|$role" >> "$USERS"

    echo "Registration Successful!"

}


login_user()
{

    role="$1"

    echo "========== LOGIN =========="

    read -p "Username: " username

    read -s -p "Password: " password

    echo

    if awk -F'|' -v u="$username" -v p="$password" -v r="$role" '
    $1==u && $4==p && $5==r {found=1}
    END {exit !found}
    ' "$USERS"
    then

        echo "Login Successful!"

        case "$role" in

            Donor)

                bash "$ROOT_DIR/donor.sh" "$username"

                ;;

            NGO)

                bash "$ROOT_DIR/ngo.sh" "$username"

                ;;

            Volunteer)

                bash "$ROOT_DIR/volunteer.sh" "$username"

                ;;

        esac

    else

        echo "Invalid Username or Password!"

    fi

}


check_admin()
{

    echo "========== ADMIN LOGIN =========="

    read -p "Username: " username

    read -s -p "Password: " password

    echo

    if awk -F'|' -v u="$username" -v p="$password" '
    $1==u && $4==p && $5=="Admin" {found=1}
    END {exit !found}
    ' "$USERS"
    then

        echo "Admin Login Successful!"

        bash "$ROOT_DIR/admin.sh"

    else

        echo "Invalid Admin Credentials!"

    fi

}