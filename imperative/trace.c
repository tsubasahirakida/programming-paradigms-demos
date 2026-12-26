/* 同じ代入を、順番を入れ替えて実行する */
#include <stdio.h>

int balance;
int fee;
int total;

int main(void)
{
    /* 順番1：引き出してから、手数料を計算する */
    balance = 1000;
    fee = 0;
    total = 0;
    balance = balance - 300;
    printf("1-1: balance=%d fee=%d total=%d\n", balance, fee, total);
    fee = balance / 100;
    printf("1-2: balance=%d fee=%d total=%d\n", balance, fee, total);
    balance = balance - fee;
    printf("1-3: balance=%d fee=%d total=%d\n", balance, fee, total);
    total = total + fee;
    printf("1-4: balance=%d fee=%d total=%d\n", balance, fee, total);

    /* 順番2：手数料を先に計算してから、引き出す */
    balance = 1000;
    fee = 0;
    total = 0;
    fee = balance / 100;
    printf("2-1: balance=%d fee=%d total=%d\n", balance, fee, total);
    balance = balance - 300;
    printf("2-2: balance=%d fee=%d total=%d\n", balance, fee, total);
    balance = balance - fee;
    printf("2-3: balance=%d fee=%d total=%d\n", balance, fee, total);
    total = total + fee;
    printf("2-4: balance=%d fee=%d total=%d\n", balance, fee, total);

    return 0;
}
