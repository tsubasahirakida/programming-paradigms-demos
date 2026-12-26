// クラスを使わずに、口座を作る
const accountProto = {
  deposit(amount) {
    if (amount <= 0) return false;
    this.balance += amount;
    return true;
  },
  withdraw(amount) {
    if (amount <= 0 || amount > this.balance) return false;
    this.balance -= amount;
    return true;
  },
};

function createAccount(initial) {
  const account = Object.create(accountProto);
  account.balance = initial;
  return account;
}

const a = createAccount(1000);
const b = createAccount(1000);

for (const [name, amount] of [["deposit", 500], ["withdraw", 2000], ["withdraw", 300]]) {
  const ok = a[name](amount);
  console.log(`${name} ${amount}: ${ok ? "成功" : "失敗"} 残高 ${a.balance}`);
}
console.log("a:", a.balance, "b:", b.balance);

console.log("--- リンクと、自分で持つもの");
console.log(Object.getPrototypeOf(a) === accountProto);
console.log(Object.hasOwn(a, "balance"), Object.hasOwn(a, "withdraw"));

console.log("--- 口座を元にして、別のオブジェクトを作る");
const c = Object.create(a);
console.log(Object.hasOwn(c, "balance"), c.balance);
c.deposit(100);
console.log(Object.hasOwn(c, "balance"), c.balance, a.balance);

console.log("--- リンクの先をたどる");
console.log(Object.getPrototypeOf(accountProto) === Object.prototype);
console.log(Object.getPrototypeOf(Object.prototype));

console.log("--- 直接の書き換えは止まらない");
b.balance = -500;
console.log(b.balance);
