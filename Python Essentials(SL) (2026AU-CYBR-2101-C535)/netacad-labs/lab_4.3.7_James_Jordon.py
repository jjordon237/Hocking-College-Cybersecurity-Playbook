def is_prime(num):
    # Prime numbers must be greater than 1.
    if num <= 1:
        return False

    # Check for possible divisors.
    for i in range(2, int(num ** 0.5) + 1):
        if num % i == 0:
            return False

    # No divisors were found.
    return True


for i in range(1, 20):
    if is_prime(i + 1):
        print(i + 1, end=" ")
print()