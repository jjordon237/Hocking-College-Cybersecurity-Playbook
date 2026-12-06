def is_year_leap(year):
    if year % 400 == 0:
        return True
    elif year % 100 == 0:
        return False
    elif year % 4 == 0:
        return True
    else:
        return False


def days_in_month(year, month):
    if year < 1 or month < 1 or month > 12:
        return None

    days = [31, 28, 31, 30, 31, 30,
            31, 31, 30, 31, 30, 31]

    if month == 2 and is_year_leap(year):
        return 29

    return days[month - 1]

def day_of_year(year, month, day):

    # Note the the year and month.
    month_days = days_in_month(year, month)

    if month_days is None:
        return None

    # Note the day.
    if day < 1 or day > month_days:
        return None

    # Initialize the accumulator.
    total_days = 0

    # Add the days from preceding months.
    for m in range(1, month):
        total_days += days_in_month(year, m)

    # Add the requested day.
    return total_days + day

test_years = [2000, 1900, 2026, 2000, 2026, 1900, 2026]
test_months = [3, 3, 12, 12, 1, 2, 13]
test_days = [15, 1, 31, 31, 1, 29, 1]
test_results = [75, 60, 365, 366, 1, None, None]

for i in range(len(test_years)):
    yr = test_years[i]
    mo = test_months[i]
    dy = test_days[i]

    result = day_of_year(yr, mo, dy)

    print(yr, mo, dy, "->", result, end=" | ")

    if result == test_results[i]:
        print("OK")
    else:
        print("Failed")