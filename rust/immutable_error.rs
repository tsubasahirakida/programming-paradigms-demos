// これはコンパイルエラーになるのが正しい
struct Account {
    balance: i64,
}

fn main() {
    let account = Account { balance: 1000 };
    account.balance += 500;
    println!("{}", account.balance);
}
