def verify_card_number(card_number):
    number = ''
    for n in card_number:
        if n.isdigit():
            number += n

    number = number[::-1]
    digit_sum = 0
    index = 1

    for digit in number:
        digit = int(digit)
        if index == 1:
           digit_sum += digit
           index += 1
        elif (index % 2) == 0:
            digit *= 2
            if digit == 19:
                digit = 1
                digit_sum += digit
                index += 1
            elif digit > 9:
                digit = int(str(digit)[0]) + int(str(digit)[1])
                digit_sum += digit
                index += 1
            else:
                digit_sum += digit
                index += 1
        else:
            digit_sum += digit 
            index += 1  

    print(digit_sum)
    if (digit_sum % 10) == 0:
        return 'VALID!'
    else:
        return 'INVALID!'