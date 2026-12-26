/* これはコンパイルエラーになるのが正しい */
#include "account.h"

int main(void)
{
    Account *a = account_new(1000);
    a->balance = -500;
    account_free(a);
    return 0;
}
