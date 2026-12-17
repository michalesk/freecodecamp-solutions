distance_mi = 7
is_raining = True
has_bike = True
has_car = True
has_ride_share_app = True

if distance_mi == False:
    print('False')
elif distance_mi <= 1 and is_raining == False:
    print('True')
elif distance_mi <= 1 and is_raining == True:
    print('False')
elif distance_mi >= 1 and distance_mi <= 6 and has_bike == True and is_raining == False:
    print('True')
elif distance_mi >= 1 and distance_mi <= 6 and (has_bike == False or is_raining == True):
    print('False')
elif distance_mi > 6 and (has_car == True or has_ride_share_app == True):
    print('True')
else:
    print('False')