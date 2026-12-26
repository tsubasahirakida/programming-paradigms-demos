// 外から来たデータは unknown として受け、実行時に自分で調べる
const data: unknown = JSON.parse('{"balance": "1000"}');

if (
  typeof data === "object" &&
  data !== null &&
  "balance" in data &&
  typeof data.balance === "number"
) {
  console.log(data.balance + 500);
} else {
  console.log("残高が数ではない");
}
