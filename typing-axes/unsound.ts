// tsc --strict の型検査は通るが、実行すると型と違う値になる

// 1. 外から来たデータ。JSON.parse の戻り値は any
type Account = { balance: number };

const account: Account = JSON.parse('{"balance": "1000"}');
console.log(account.balance + 500);

// 2. 配列。SavingsAccount の配列を、Account の配列として扱える
class BasicAccount {
  balance = 1000;
}

class SavingsAccount extends BasicAccount {
  rate = 0.01;
}

const savings: SavingsAccount[] = [new SavingsAccount()];
const accounts: BasicAccount[] = savings;
accounts.push(new BasicAccount());

console.log(savings[1].rate.toFixed(2));
