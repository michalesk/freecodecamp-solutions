def hanoi_solver(disks):
    a = [] # first rod
    b = [] # second rod
    c = [] # third rod
    moves = (2 ** disks) - 1 # number of moves

#create initial position
    for i in range(disks, 0, -1):
        a.append(i)

#start position    
    hanoi = f'{a} {b} {c}'

#make a legal move
    def move_disk(mfrom, mto):
        if not mfrom:
            mfrom.append(mto.pop())
        elif mto and mfrom[-1] > mto[-1]:
            mfrom.append(mto.pop())
        else:
            mto.append(mfrom.pop())


#Iterative Algorithm solution for The Tower of Hanoi: 

#For EVEN number of disks, interchange second and third rod.
#Move % 3 == 2: legal movement between first and second rod.
#Move % 3 == 1: legal movement between first and third rod.
#Move % 3 == 0: legal movement between second and third rod.

    for move in range(1, moves + 1):
        if move % 3 == 1:
            move_disk(a, c)
        elif move % 3 == 2:
            move_disk(a, b)
        else:
            move_disk(b, c)

        #change rods if the number of disks is even
        if disks % 2 != 0:
            hanoi += '\n' + f'{a} {b} {c}'
        else:
            hanoi += '\n' + f'{a} {c} {b}'

    return hanoi
 
#test
print(hanoi_solver(5))