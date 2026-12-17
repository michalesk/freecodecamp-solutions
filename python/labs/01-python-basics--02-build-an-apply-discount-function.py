def apply_discount(price, discount):
    if not isinstance(price, int) and not isinstance(price, float):
        return 'The price should be a number'
    elif not isinstance(discount, int) and not isinstance(discount, float):
        return 'The discount should be a number'
    elif price <= 0:
        return 'The price should be greater than 0'
    elif discount < 0 or discount > 100:
        return 'The discount should be between 0 and 100'
    else:
        return price * ((100 - discount) / 100)