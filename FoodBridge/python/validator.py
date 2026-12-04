import sys
import re
from datetime import datetime

food = sys.argv[1]
quantity = sys.argv[2]
expiry_date = sys.argv[3]
phone = sys.argv[4]

def validate():

    if not food.strip():
        return "Food name is required!"

    if "|" in food:
        return "Invalid character in food name!"

    if not re.fullmatch(r"[1-9][0-9]*", quantity):
        return "Quantity must be a positive number!"

    if not re.fullmatch(r"01[3-9][0-9]{8}", phone):
        return "Invalid Bangladesh phone number!"

    try:
        expiry = datetime.strptime(expiry_date, "%Y-%m-%d").date()

        if expiry < datetime.today().date():
            return "Food is already expired!"

    except ValueError:
        return "Invalid date format! Use YYYY-MM-DD."

    return "VALID"


result = validate()

print(result)

if result != "VALID":
    sys.exit(1)