def solve_n_queens(n):

    solutions = [] #list of ALL valid solutions
    stack = [] #possibilities to check

    if n == 1:
        solutions.append([0])
        return solutions

    for i in range(n - 1, -1, -1):
        stack.append([i])

    def check_node(path):
        visited = set() # visited for current Q position
        row_stack = []

    #visit all fields that Queen attacks at node position
        for node in path:
            column = node % n
            row = node // n

            for i in range(n):
                column_node = column + (n * i)
                row_node = (row * n) + i 
                visited.add(column_node)
                visited.add(row_node)

                for j in range(i*n, (i*n) + n):
                    if j == column_node - abs(row - i):
                        visited.add(j)
                    if j == column_node + abs(row - i):
                        visited.add(j)

    #possible positions in the next row
        for i in range((n * (row + 1)) + n - 1, n * (row + 1) - 1, -1):
            if i not in visited and i < n ** 2:
                row_stack.append(i)
        
    #add to stack paths for all possible positions in the next row
        if row_stack:
            for i in row_stack:
                stack.append(path + [i])

    #add path to solutions when valid
            if len(stack[-1]) == n:
                solutions.append(stack[-1])
                stack.pop()

    #loop to check all paths in the stack    
    while stack:
        a = stack.pop()
        check_node(a)

    #convert indexes
    for solution in range(len(solutions)):
        for node in range(n):
            solutions[solution][node] %= n

    return solutions

#test
print(solve_n_queens(5))