/* C ではコンパイルが通る。borrow_error.rs と同じ形 */
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *history = malloc(2 * sizeof(int));
    history[0] = 500;
    history[1] = -300;

    int *first = &history[0]; /* 要素の場所を覚えておく */

    history = realloc(history, 3 * sizeof(int)); /* 配列を伸ばす */
    history[2] = -100;

    printf("最初の操作: %d\n", *first);
    free(history);
    return 0;
}
