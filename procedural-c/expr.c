/* 題材B：式を、種類を表す値と共用体で持ち、switch で場合分けする */
#include <stdio.h>

enum Kind { NUM, ADD, MUL };

struct Expr {
    enum Kind kind;
    union {
        int value; /* kind が NUM のとき */
        struct {
            const struct Expr *left;
            const struct Expr *right;
        } pair; /* kind が ADD と MUL のとき */
    } as;
};

int eval(const struct Expr *e)
{
    switch (e->kind) {
    case NUM:
        return e->as.value;
    case ADD:
        return eval(e->as.pair.left) + eval(e->as.pair.right);
    case MUL:
        return eval(e->as.pair.left) * eval(e->as.pair.right);
    }
    return 0;
}

void show(const struct Expr *e)
{
    switch (e->kind) {
    case NUM:
        printf("%d", e->as.value);
        break;
    case ADD:
        printf("(");
        show(e->as.pair.left);
        printf(" + ");
        show(e->as.pair.right);
        printf(")");
        break;
    case MUL:
        printf("(");
        show(e->as.pair.left);
        printf(" * ");
        show(e->as.pair.right);
        printf(")");
        break;
    }
}

int main(void)
{
    struct Expr one = {NUM, {.value = 1}};
    struct Expr two = {NUM, {.value = 2}};
    struct Expr three = {NUM, {.value = 3}};
    struct Expr mul = {MUL, {.pair = {&two, &three}}};
    struct Expr add = {ADD, {.pair = {&one, &mul}}};

    printf("%d\n", eval(&add));
    show(&add);
    printf("\n");
    return 0;
}
