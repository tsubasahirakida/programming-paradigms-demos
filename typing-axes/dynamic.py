def withdraw(balance, amount):
    if amount > balance:
        return balance
    return balance - amount


def settle(balance, close_account):
    if close_account:
        # 間違い：金額に文字列を渡している
        return withdraw(balance, "100")
    return balance


print("開始")
print(settle(1000, False))
print(settle(1000, True))
