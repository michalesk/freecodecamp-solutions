def selection_sort(items):
    for i in range(len(items) - 1):
        min_value_index = i
        for j in range(i + 1, len(items)):
            if items[min_value_index] > items[j]:
                items[min_value_index], items[j] = items[j], items[min_value_index]
    return items