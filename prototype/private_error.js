// これはエラーになるのが正しい
class Account {
  #balance = 1000;
}

console.log("この行も実行されない");
const account = new Account();
account.#balance = -500;
