// tsc の型検査はエラーになるのが正しい。node ではそのまま実行できる
function withdraw(balance: number, amount: number): number {
  if (amount > balance) {
    return balance;
  }
  return balance - amount;
}

function settle(balance: number, closeAccount: boolean): number {
  if (closeAccount) {
    // 間違い：金額に文字列を渡している
    return withdraw(balance, "100");
  }
  return balance;
}

console.log("開始");
console.log(settle(1000, false));
console.log(settle(1000, true));
