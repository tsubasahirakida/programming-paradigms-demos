// this は、呼んだときの受け手で決まる
class Account {
  constructor(initial) {
    this.balance = initial;
  }

  withdraw(amount) {
    if (amount <= 0 || amount > this.balance) return false;
    this.balance -= amount;
    return true;
  }
}

const a = new Account(1000);

console.log("--- メソッドを取り出して呼ぶ");
const w = a.withdraw;
try {
  w(300);
} catch (e) {
  console.log(`${e.name}: ${e.message}`);
}

console.log("--- 別のオブジェクトのメソッドにする");
const other = { balance: 5000, withdraw: a.withdraw };
other.withdraw(300);
console.log(other.balance, a.balance);

console.log("--- bind で受け手を固定する");
const bound = a.withdraw.bind(a);
bound(300);
console.log(a.balance);

console.log("--- アロー関数で包む");
const wrapped = (amount) => a.withdraw(amount);
wrapped(300);
console.log(a.balance);

console.log("--- class を使わず、strict でもないコード");
const plain = {
  balance: 1000,
  withdraw(amount) {
    if (amount <= 0 || amount > this.balance) return false;
    this.balance -= amount;
    return true;
  },
};
const w2 = plain.withdraw;
console.log(w2(300), plain.balance, globalThis.balance);
