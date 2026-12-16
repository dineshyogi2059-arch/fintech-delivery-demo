from app.payments import validate_amount, process_payment


def test_valid_payment():
    assert validate_amount(12.34) == True


def test_zero_payment():
    assert validate_amount(0) == False


def test_negative_payment():
    assert validate_amount(-10) == False


def test_payment_with_too_many_decimals():
    assert validate_amount(12.345) == False


def test_process_payment_success():
    assert process_payment(12.34) == "Payment successful"


def test_process_payment_rejected():
    assert process_payment(-5) == "Payment rejected"