/* 関数の場所を変数に入れると、呼ぶ先を差し替えられる */
#include <stdio.h>

int add(int a, int b)
{
    return a + b;
}

int mul(int a, int b)
{
    return a * b;
}

int main(void)
{
    int (*op)(int, int);

    op = add;
    printf("%d\n", op(2, 3));
    op = mul;
    printf("%d\n", op(2, 3));
    return 0;
}
