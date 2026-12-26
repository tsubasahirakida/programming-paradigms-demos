/* struct の中身は、このファイルだけが知っている */
#include <stdlib.h>
#include "account.h"

struct Account {
    int balance;
};

Account *account_new(int initial)
{
    Account *a = malloc(sizeof *a);
    if (a != NULL) {
        a->balance = initial;
    }
    return a;
}

void account_free(Account *a)
{
    free(a);
}

int account_balance(const Account *a)
{
    return a->balance;
}

int account_deposit(Account *a, int amount)
{
    if (amount <= 0) {
        return 0;
    }
    a->balance += amount;
    return 1;
}

int account_withdraw(Account *a, int amount)
{
    if (amount <= 0 || amount > a->balance) {
        return 0;
    }
    a->balance -= amount;
    return 1;
}
