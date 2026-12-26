/* ファイルから操作を読む。途中で失敗したら、後始末の場所へ goto で飛ぶ */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define LINE_SIZE 64

int main(int argc, char *argv[])
{
    int status = 1;
    int balance = 1000;
    int amount;
    char kind[16];
    FILE *file;
    char *line;

    if (argc != 2) {
        printf("使い方: cleanup_goto <操作のファイル>\n");
        return 1;
    }

    file = fopen(argv[1], "r");
    if (file == NULL) {
        printf("ファイルを開けない\n");
        return 1;
    }

    line = malloc(LINE_SIZE);
    if (line == NULL) {
        goto out_close;
    }

    while (fgets(line, LINE_SIZE, file) != NULL) {
        if (sscanf(line, "%15s %d", kind, &amount) != 2 || amount <= 0) {
            printf("読めない行: %s", line);
            goto out_free;
        }
        if (strcmp(kind, "deposit") == 0) {
            balance = balance + amount;
        } else if (strcmp(kind, "withdraw") == 0 && amount <= balance) {
            balance = balance - amount;
        }
        printf("残高 %d\n", balance);
    }
    status = 0;

out_free:
    free(line);
    printf("free した\n");
out_close:
    fclose(file);
    printf("fclose した\n");
    return status;
}
