// これはコンパイルエラーになるのが正しい
struct Account {
    balance: i64,
}

fn main() {
    let account = Account { balance: 1000 };
    let other = account; // 持ち主が account から other に移る
    println!("{}", other.balance);
    println!("{}", account.balance);
}
