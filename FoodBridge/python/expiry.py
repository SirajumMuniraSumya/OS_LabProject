import sys
import csv
from datetime import date

filename = sys.argv[1]

today = date.today()

print("========== EXPIRY REPORT ==========")

with open(filename, "r") as file:

    reader = csv.reader(file, delimiter="|")

    for row in reader:

        if len(row) != 7:
            continue

        donation_id = row[0]
        food = row[2]
        status = row[4]
        expiry_date = row[6]

        try:

            expiry = date.fromisoformat(expiry_date)

            if expiry < today and status == "Available":

                print(
                    donation_id,
                    food,
                    "EXPIRED"
                )

        except ValueError:

            print("Invalid date:", donation_id)