interface Account {
  balance: number;
  withdraw(amount: number): boolean;
}

// implements Account と書いていない
class Wallet {
  balance = 1000;

  withdraw(amount: number): boolean {
    if (amount <= 0 || amount > this.balance) {
      return false;
    }
    this.balance -= amount;
    return true;
  }
}

function pay(account: Account): void {
  account.withdraw(300);
  console.log(account.balance);
}

pay(new Wallet());

// 形が同じなら、意味が違っても渡せる
type Money = { amount: number };
type Points = { amount: number };

function deposit(balance: number, money: Money): number {
  return balance + money.amount;
}

const points: Points = { amount: 500 };
console.log(deposit(1000, points));
