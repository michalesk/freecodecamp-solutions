def dfs(matrix, node_label):

    stack = [node_label]
    visited = []

    while stack:
        current_node = stack.pop()

        if current_node not in visited:
            visited.append(current_node)    

        for i in range(len(matrix) - 1, -1, -1):
            if matrix[current_node][i] == 1 and i not in visited:
                stack.append(i)            
    

    return visited

#test
print(dfs([[0, 1, 0, 0], [1, 0, 1, 0], [0, 1, 0, 1], [0, 0, 1, 0]], 1))