/* 題材A：銀行口座を、変数の代入だけで書く */
#include <stdio.h>

int balance = 1000;

int main(void)
{
    int amount;

    amount = 500;
    if (amount > 0) {
        balance = balance + amount;
        printf("deposit %d: 成功 残高 %d\n", amount, balance);
    } else {
        printf("deposit %d: 失敗 残高 %d\n", amount, balance);
    }

    amount = 2000;
    if (amount > 0 && amount <= balance) {
        balance = balance - amount;
        printf("withdraw %d: 成功 残高 %d\n", amount, balance);
    } else {
        printf("withdraw %d: 失敗 残高 %d\n", amount, balance);
    }

    amount = 300;
    if (amount > 0 && amount <= balance) {
        balance = balance - amount;
        printf("withdraw %d: 成功 残高 %d\n", amount, balance);
    } else {
        printf("withdraw %d: 失敗 残高 %d\n", amount, balance);
    }

    return 0;
}
