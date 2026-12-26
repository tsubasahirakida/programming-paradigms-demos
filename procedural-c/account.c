/* 題材A：銀行口座を、struct と関数で書く */
#include <stdio.h>

struct Account {
    int balance;
};

/* 成功は 1、失敗は 0 を返す */
int deposit(struct Account *a, int amount)
{
    if (amount <= 0) {
        return 0;
    }
    a->balance += amount;
    return 1;
}

int withdraw(struct Account *a, int amount)
{
    if (amount <= 0 || amount > a->balance) {
        return 0;
    }
    a->balance -= amount;
    return 1;
}

void report(const char *op, int amount, int ok, const struct Account *a)
{
    printf("%s %d: %s 残高 %d\n", op, amount, ok ? "成功" : "失敗", a->balance);
}

int main(void)
{
    struct Account a = {1000};
    int ok;

    ok = deposit(&a, 500);
    report("deposit", 500, ok, &a);
    ok = withdraw(&a, 2000);
    report("withdraw", 2000, ok, &a);
    ok = withdraw(&a, 300);
    report("withdraw", 300, ok, &a);
    return 0;
}
