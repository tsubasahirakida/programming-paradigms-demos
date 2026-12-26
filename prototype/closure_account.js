// 残高を隠す2つの方法
// (1) クロージャ
function createAccount(initial) {
  let balance = initial;

  function deposit(amount) {
    if (amount <= 0) return false;
    balance += amount;
    return true;
  }

  function withdraw(amount) {
    if (amount <= 0 || amount > balance) return false;
    balance -= amount;
    return true;
  }

  function getBalance() {
    return balance;
  }

  return { deposit, withdraw, getBalance };
}

// (2) # を付けたフィールド
class Account {
  #balance;

  constructor(initial) {
    this.#balance = initial;
  }

  deposit(amount) {
    if (amount <= 0) return false;
    this.#balance += amount;
    return true;
  }

  withdraw(amount) {
    if (amount <= 0 || amount > this.#balance) return false;
    this.#balance -= amount;
    return true;
  }

  getBalance() {
    return this.#balance;
  }
}

const ops = [["deposit", 500], ["withdraw", 2000], ["withdraw", 300]];

for (const [label, account] of [
  ["クロージャ", createAccount(1000)],
  ["#balance", new Account(1000)],
]) {
  console.log(`--- ${label}`);
  for (const [name, amount] of ops) {
    account[name](amount);
  }
  console.log("残高", account.getBalance());

  // 外から balance に書いても、中の残高とは別のプロパティができるだけ
  account.balance = -500;
  console.log("account.balance:", account.balance, "getBalance():", account.getBalance());

  // メソッドを取り出して呼ぶ
  const w = account.withdraw;
  try {
    w(300);
    console.log("取り出して呼んだあと:", account.getBalance());
  } catch (e) {
    console.log(`${e.name}: ${e.message}`);
  }
}
