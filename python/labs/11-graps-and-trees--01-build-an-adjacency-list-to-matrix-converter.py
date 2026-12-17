def adjacency_list_to_matrix(adjacency_list):
    matrix = []
    no_nodes = len(adjacency_list) #determine the number of nodes

    for i in range(no_nodes):
        matrix.append([0] * no_nodes)
        for j in adjacency_list[i]:
            matrix[i][j] = 1
        print(matrix[i])
    return matrix

#test
adjacency_list_to_matrix({0: [2], 1: [2, 3], 2: [0, 1, 3], 3: [1, 2]})