/* 操作の列の処理を、goto とラベルだけで書く。ラベルの並びは、たどる順とわざとずらしている */
#include <stdio.h>

int main(void)
{
    char kinds[] = {'d', 'w', 'w'};
    int amounts[] = {500, 2000, 300};
    int balance = 1000;
    int i = 0;
    const char *result;

next:
    if (i >= 3) goto done;
    if (kinds[i] == 'w') goto withdraw;
    if (amounts[i] <= 0) goto fail;
    balance = balance + amounts[i];
    goto ok;

print:
    printf("%s %d: %s 残高 %d\n", kinds[i] == 'd' ? "deposit" : "withdraw",
           amounts[i], result, balance);
    i = i + 1;
    goto next;

withdraw:
    if (amounts[i] <= 0) goto fail;
    if (amounts[i] > balance) goto fail;
    balance = balance - amounts[i];
    goto ok;

fail:
    result = "失敗";
    goto print;

ok:
    result = "成功";
    goto print;

done:
    printf("最後の残高 %d\n", balance);
    return 0;
}
