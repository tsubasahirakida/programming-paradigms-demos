/* 関数を通さずに残高を書き換える。コンパイルも実行も通る（通ってしまうのが、この章で見る点） */
#include <stdio.h>

struct Account {
    int balance;
};

int withdraw(struct Account *a, int amount)
{
    if (amount <= 0 || amount > a->balance) {
        return 0;
    }
    a->balance -= amount;
    return 1;
}

int main(void)
{
    struct Account a = {1000};

    int ok = withdraw(&a, 1500);
    printf("withdraw 1500: %s 残高 %d\n", ok ? "成功" : "失敗", a.balance);

    a.balance = -500;
    printf("直接書き換えた: 残高 %d\n", a.balance);
    return 0;
}
