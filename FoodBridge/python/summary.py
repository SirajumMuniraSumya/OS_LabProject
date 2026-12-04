import sys
import csv

filename = sys.argv[1]

total_donations = 0
total_quantity = 0

food_summary = {}

with open(filename, "r") as file:

    reader = csv.reader(file, delimiter="|")

    for row in reader:

        if len(row) != 7:
            continue

        food = row[2]
        quantity = int(row[3])
        status = row[4]

        total_donations += 1

        if status == "Available":

            total_quantity += quantity

            food_summary[food] = (
                food_summary.get(food, 0) + quantity
            )


print("========== DONATION SUMMARY ==========")

print("Total Donations:", total_donations)

print("Available Food Quantity:", total_quantity)

print("\nFood Wise Summary:")

for food, quantity in food_summary.items():

    print(food, ":", quantity)