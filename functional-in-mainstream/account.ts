// 題材A：書き換えない口座と、操作の列の畳み込み
type Account = { readonly balance: number };

type Op =
  | { readonly kind: "deposit"; readonly amount: number }
  | { readonly kind: "withdraw"; readonly amount: number };

type Result = { ok: true; account: Account } | { ok: false; error: string };

function deposit(account: Account, amount: number): Result {
  if (amount <= 0) return { ok: false, error: "金額が 0 以下" };
  return { ok: true, account: { balance: account.balance + amount } };
}

function withdraw(account: Account, amount: number): Result {
  if (amount <= 0) return { ok: false, error: "金額が 0 以下" };
  if (amount > account.balance) return { ok: false, error: "残高が足りない" };
  return { ok: true, account: { balance: account.balance - amount } };
}

function run(account: Account, op: Op): Result {
  switch (op.kind) {
    case "deposit":
      return deposit(account, op.amount);
    case "withdraw":
      return withdraw(account, op.amount);
  }
}

// 「今の口座と操作」を受け取り、次の口座を返す
function apply(account: Account, op: Op): Account {
  const result = run(account, op);
  if (result.ok) {
    console.log(`成功 残高 ${result.account.balance}`);
    return result.account;
  }
  console.log(`失敗（${result.error}） 残高 ${account.balance}`);
  return account;
}

const ops: readonly Op[] = [
  { kind: "deposit", amount: 500 },
  { kind: "withdraw", amount: 2000 },
  { kind: "withdraw", amount: 300 },
];

const first: Account = { balance: 1000 };
const last = ops.reduce(apply, first);
console.log(`最後の残高 ${last.balance}（最初の口座は ${first.balance} のまま）`);

// filter と map：出金しようとした金額の一覧
const tried = ops.filter((op) => op.kind === "withdraw").map((op) => op.amount);
console.log(tried.join(", "));
