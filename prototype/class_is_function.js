// class で書いても、下はオブジェクトとリンク
class Account {
  constructor(initial) {
    this.balance = initial;
  }

  deposit(amount) {
    if (amount <= 0) return false;
    this.balance += amount;
    return true;
  }

  withdraw(amount) {
    if (amount <= 0 || amount > this.balance) return false;
    this.balance -= amount;
    return true;
  }
}

const a = new Account(1000);

console.log(typeof Account);
console.log(Object.getPrototypeOf(a) === Account.prototype);
console.log(Object.hasOwn(a, "withdraw"), Object.hasOwn(Account.prototype, "withdraw"));

console.log("--- 実行中にメソッドを差し替える");
console.log(a.withdraw(300), a.balance);
Account.prototype.withdraw = function () {
  return false;
};
console.log(a.withdraw(300), a.balance);
