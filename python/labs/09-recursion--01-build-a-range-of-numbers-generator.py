def range_of_numbers(start_num, end_num):
    
    if start_num == end_num:
        return [start_num]
    else:
        return [start_num] + range_of_numbers(start_num + 1, end_num)

#test
print(range_of_numbers(1, 3))
print(range_of_numbers(6, 9))