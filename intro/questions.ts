// 状態と順番：balance は変数。上の行から順に書き換える
let balance = 1000;
balance = balance + 500;
console.log(balance);

// 間違い：型が合わない代入。node は型を検査しないので、そのまま実行される
balance = "abc";
console.log(typeof balance);

// 同時：読んでから書くまでの間に await を挟み、1000 回同時に呼ぶ
balance = 1000;

async function depositOne(): Promise<void> {
  const current = balance;
  await null;
  balance = current + 1;
}

Promise.all(Array.from({ length: 1000 }, depositOne)).then(() => {
  console.log(balance);
});
