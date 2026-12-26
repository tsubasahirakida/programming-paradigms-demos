/* 配列の範囲の外に書く（未定義の動作。出力は環境によって変わる） */
#include <stdio.h>

struct Account {
    int history[3]; /* 直近の操作の金額 */
    int balance;
};

int main(void)
{
    struct Account a = {{0, 0, 0}, 1000};

    printf("前: 残高 %d\n", a.balance);
    /* i <= 3 は間違いで、正しくは i < 3 */
    for (int i = 0; i <= 3; i++) {
        a.history[i] = -500;
    }
    printf("後: 残高 %d\n", a.balance);
    return 0;
}
