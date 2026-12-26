// これはコンパイルエラーになるのが正しい
use std::sync::Mutex;

struct Account {
    balance: i64,
}

fn main() {
    let account = Mutex::new(Account { balance: 1000 });
    println!("{}", account.balance); // ロックを取らずに中身を読もうとする
}
