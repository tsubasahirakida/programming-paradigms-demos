// これは型検査がエラーになるのが正しい（node では実行できてしまう）
type Account = { readonly balance: number };

const account: Account = { balance: 1000 };
account.balance = -500;
console.log(account.balance);
