// これはコンパイルエラーになるのが正しい
struct Account {
    balance: i64,
}

// 口座を借りて、残高の場所を返そうとする
fn balance_after_fee(account: &Account) -> &i64 {
    let after = account.balance - 100; // この関数の中だけの値
    &after
}

fn main() {
    let account = Account { balance: 1000 };
    println!("{}", balance_after_fee(&account));
}
