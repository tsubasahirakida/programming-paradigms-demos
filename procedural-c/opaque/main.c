#include <stdio.h>
#include "account.h"

int main(void)
{
    Account *a = account_new(1000);
    if (a == NULL) {
        return 1;
    }

    account_deposit(a, 500);
    account_withdraw(a, 2000);
    account_withdraw(a, 300);
    printf("最後の残高 %d\n", account_balance(a));

    account_free(a);
    return 0;
}
