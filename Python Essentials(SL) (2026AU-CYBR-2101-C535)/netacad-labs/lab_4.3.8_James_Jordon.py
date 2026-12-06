def liters_100km_to_miles_gallon(liters):
    miles = 100000 / 1609.344
    gallons = liters / 3.785411784
    return miles / gallons


def miles_gallon_to_liters_100km(miles):
    kilometers = miles * 1.609344
    kilometers_per_liter = kilometers / 3.785411784
    return 100 / kilometers_per_liter


# Testing the first function.
print(liters_100km_to_miles_gallon(3.9))
print(liters_100km_to_miles_gallon(7.5))
print(liters_100km_to_miles_gallon(10.0))

# Testing the second function.
print(miles_gallon_to_liters_100km(60.3))
print(miles_gallon_to_liters_100km(31.4))
print(miles_gallon_to_liters_100km(23.5))