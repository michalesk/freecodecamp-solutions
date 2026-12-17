full_dot = '●'
empty_dot = '○'

def create_character(character_name, stat_str, stat_int, stat_cha):
    if not isinstance(character_name, str):
        return 'The character name should be a string'
    elif not len(character_name):
        return 'The character should have a name'
    elif len(character_name) > 10:
        return 'The character name is too long'
    elif ' ' in character_name:
        return 'The character name should not contain spaces'

    stats = (stat_str, stat_int, stat_cha)

    if not all(isinstance(stat, int) for stat in stats):
        return 'All stats should be integers'
    elif not all(stat > 0 for stat in stats):
        return 'All stats should be no less than 1'
    elif not all(stat <= 4 for stat in stats):
        return 'All stats should be no more than 4'
    elif not sum(stats) == 7:
        return 'The character should start with 7 points'

    str_string = '\nSTR ' + full_dot * (stat_str) + empty_dot * (10 - stat_str)
    int_string = '\nINT ' + full_dot * (stat_int) + empty_dot * (10 - stat_int)
    cha_string = '\nCHA ' + full_dot * (stat_cha) + empty_dot * (10 - stat_cha)

    return character_name + str_string + int_string + cha_string

#test
print(create_character('ren', 4, 2, 1))