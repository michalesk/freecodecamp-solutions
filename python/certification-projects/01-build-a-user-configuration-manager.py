def add_setting(settings, new_setting):
    key, value = new_setting
    key = key.lower()
    value = value.lower()
    if key in settings:
        return f'Setting \'{key}\' already exists! Cannot add a new setting with this name.'
    else:
        settings[key] = value
        return f'Setting \'{key}\' added with value \'{value}\' successfully!'

def update_setting(settings, new_setting):
    key, value = new_setting
    key = key.lower()
    value = value.lower()
    if key in settings:
        settings[key] = value
        return f'Setting \'{key}\' updated to \'{value}\' successfully!'
    else:
        return f'Setting \'{key}\' does not exist! Cannot update a non-existing setting.'

def delete_setting(settings, key):
    key = key.lower()
    if key in settings:
        settings.pop(key)
        return f'Setting \'{key}\' deleted successfully!'
    else:
        return f'Setting not found!'

def view_settings(dictionary):
    if len(dictionary) == 0:
        return 'No settings available.'
    else:
        display_settings = 'Current User Settings:\n'
        for key, value in dictionary.items():
            key = key.title()
            #value = value.lower()     idk why this doesn't work
            setting = f'{key}: {value}\n'
            display_settings += setting
        return display_settings

test_settings = dict([('Theme', 'Dark'), ('Notifications', 'Enabled'), ('Volume', 'HIGH')])

#test
print(view_settings(test_settings))