/* account_goto.c と同じ処理を、順次・分岐・繰り返しだけで書く */
#include <stdio.h>

int main(void)
{
    char kinds[] = {'d', 'w', 'w'};
    int amounts[] = {500, 2000, 300};
    int balance = 1000;

    for (int i = 0; i < 3; i++) {
        int amount = amounts[i];
        const char *result = "失敗";

        if (kinds[i] == 'd') {
            if (amount > 0) {
                balance = balance + amount;
                result = "成功";
            }
        } else {
            if (amount > 0 && amount <= balance) {
                balance = balance - amount;
                result = "成功";
            }
        }

        printf("%s %d: %s 残高 %d\n", kinds[i] == 'd' ? "deposit" : "withdraw",
               amount, result, balance);
    }

    printf("最後の残高 %d\n", balance);
    return 0;
}
