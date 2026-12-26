/* 種類 SUB を足して、eval だけを直し、show は直し忘れた版。
 * -DWITH_DEFAULT を付けると、show の switch に default がある版になる */
#include <stdio.h>

enum Kind { NUM, ADD, MUL, SUB };

struct Expr {
    enum Kind kind;
    union {
        int value;
        struct {
            const struct Expr *left;
            const struct Expr *right;
        } pair;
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
    case SUB:
        return eval(e->as.pair.left) - eval(e->as.pair.right);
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
#ifdef WITH_DEFAULT
    default:
        printf("?");
        break;
#endif
    }
}

int main(void)
{
    struct Expr seven = {NUM, {.value = 7}};
    struct Expr two = {NUM, {.value = 2}};
    struct Expr sub = {SUB, {.pair = {&seven, &two}}};

    printf("eval: %d\n", eval(&sub));
    printf("show: ");
    show(&sub);
    printf("\n");
    return 0;
}
