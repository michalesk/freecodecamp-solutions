def fibonacci(n):
    sequence = [0, 1]

    if n <= 1:
        return n

    #FOR NUMBERS BIGGER THAN 1:
    #create an array for every result from 0 to n
    sequence += [0] * (n - 1)
    for i in range (2, n + 1):
        sequence[i] = sequence[i - 1] + sequence[i - 2]

    return sequence[-1]

#test
print(fibonacci(15))