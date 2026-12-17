def square_root_bisection(number, tolerance = 1, max_iterations = 200):
    if number < 0:
        raise ValueError('Square root of negative number is not defined in real numbers')
    elif number == 0 or number == 1:
        print(f'The square root of {number} is {number}')
        return number
    else:
        iterations = 0
        low = 0
        high = max(number, 1)
        
        for i in range(max_iterations):
            mid = (low + high) / 2
            mid_square = mid ** 2
            if abs(high - low) <= tolerance:
                break
            elif mid_square > number:
                high = mid
            else:
                low = mid
        if abs(high - low) <= tolerance:
            print(f'The square root of {number} is approximately {mid}')          
            return mid
        else:
            print(f'Failed to converge within {max_iterations} iterations')
            return None

#test
print(square_root_bisection(0.001, 1e-7, 50))