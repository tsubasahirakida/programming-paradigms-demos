// 題材A：銀行口座を3通りに書く。どれも残高 1200 で終わる
type Op = { kind: "deposit" | "withdraw"; amount: number };

const ops: Op[] = [
  { kind: "deposit", amount: 500 },
  { kind: "withdraw", amount: 2000 },
  { kind: "withdraw", amount: 300 },
];

// (1) 変数と関数だけ
function procedural(): void {
  let balance = 1000;

  function deposit(amount: number): boolean {
    if (amount <= 0) return false;
    balance = balance + amount;
    return true;
  }

  function withdraw(amount: number): boolean {
    if (amount <= 0 || amount > balance) return false;
    balance = balance - amount;
    return true;
  }

  for (const op of ops) {
    const ok = op.kind === "deposit" ? deposit(op.amount) : withdraw(op.amount);
    console.log(`${op.kind} ${op.amount}: ${ok ? "成功" : "失敗"} 残高 ${balance}`);
  }
}

// (2) クラス
class Account {
  #balance: number;

  constructor(initial: number) {
    this.#balance = initial;
  }

  get balance(): number {
    return this.#balance;
  }

  deposit(amount: number): boolean {
    if (amount <= 0) return false;
    this.#balance += amount;
    return true;
  }

  withdraw(amount: number): boolean {
    if (amount <= 0 || amount > this.#balance) return false;
    this.#balance -= amount;
    return true;
  }
}

function objectOriented(): void {
  const account = new Account(1000);
  for (const op of ops) {
    const ok = account[op.kind](op.amount);
    console.log(`${op.kind} ${op.amount}: ${ok ? "成功" : "失敗"} 残高 ${account.balance}`);
  }
}

// (3) 書き換えない
type AccountState = { readonly balance: number };
type Result = { ok: true; account: AccountState } | { ok: false };

function deposit(account: AccountState, amount: number): Result {
  if (amount <= 0) return { ok: false };
  return { ok: true, account: { balance: account.balance + amount } };
}

function withdraw(account: AccountState, amount: number): Result {
  if (amount <= 0 || amount > account.balance) return { ok: false };
  return { ok: true, account: { balance: account.balance - amount } };
}

function functional(): void {
  const last = ops.reduce<AccountState>(
    (account, op) => {
      const run = op.kind === "deposit" ? deposit : withdraw;
      const result = run(account, op.amount);
      const next = result.ok ? result.account : account;
      console.log(`${op.kind} ${op.amount}: ${result.ok ? "成功" : "失敗"} 残高 ${next.balance}`);
      return next;
    },
    { balance: 1000 },
  );
  console.log(`最後の残高 ${last.balance}`);
}

console.log("--- (1) 変数と関数 ---");
procedural();
console.log("--- (2) クラス ---");
objectOriented();
console.log("--- (3) 書き換えない ---");
functional();
