def validate_amount(amount):
    if amount <= 0:
        return False

    if round(amount, 2) != amount:
        return False

    return True


def process_payment(amount):
    if not validate_amount(amount):
        return "Payment rejected"

    return "Payment successful"