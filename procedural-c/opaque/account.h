/* 型の名前と、関数の宣言だけを公開する */
typedef struct Account Account;

Account *account_new(int initial);
void account_free(Account *a);
int account_balance(const Account *a);
int account_deposit(Account *a, int amount);
int account_withdraw(Account *a, int amount);
