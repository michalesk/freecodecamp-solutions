def quick_sort(integers):

    if len(integers) <= 1:
        return integers

    pivot_less = []
    pivot_equal = []
    pivot_more = []
    sorted_integers = []
    pivot_value = integers[0]

    for integer in integers:
        if integer > pivot_value:
            pivot_more.append(integer)
        elif integer == pivot_value:
            pivot_equal.append(integer)
        else:
            pivot_less.append(integer)

    pivot_less = quick_sort(pivot_less)
    pivot_more = quick_sort(pivot_more)

    sorted_integers.extend(pivot_less)
    sorted_integers.extend(pivot_equal)
    sorted_integers.extend(pivot_more)

    return sorted_integers